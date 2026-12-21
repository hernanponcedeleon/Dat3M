package com.dat3m.ui.witness;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntLiteral;
import com.dat3m.dartagnan.expression.memory.ToMemoryCast;
import com.dat3m.dartagnan.model.Execution;
import com.dat3m.dartagnan.model.MemoryLayout;
import com.dat3m.dartagnan.model.ThreadExecution;
import com.dat3m.dartagnan.program.IRHelper;
import com.dat3m.dartagnan.program.Thread;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.core.*;
import com.dat3m.dartagnan.program.memory.MemoryObject;
import com.dat3m.dartagnan.wmm.Relation;
import com.dat3m.dartagnan.wmm.axiom.Axiom;
import com.dat3m.dartagnan.wmm.utils.graph.EventGraph;

import java.math.BigInteger;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.TreeMap;
import java.util.function.UnaryOperator;
import java.util.stream.Collectors;
import java.util.stream.Stream;

import static com.dat3m.dartagnan.program.analysis.SyntacticContextAnalysis.getSourceLocationString;
import static com.dat3m.dartagnan.wmm.RelationNameRepository.CO;
import static com.dat3m.dartagnan.wmm.RelationNameRepository.PO;
import static com.dat3m.dartagnan.wmm.RelationNameRepository.RF;

/*
    The graph of a witness execution, prepared for being drawn.
    Nodes are arranged in columns (one for the initial writes and one per thread) and rows (program order).
 */
public record WitnessGraph(List<String> columns, List<Node> nodes, List<Edge> edges,
                           Map<String, List<Edge>> modelRelations,
                           List<AxiomInfo> axioms, List<MemoryValue> finalMemory,
                           List<AllocatedObject> allocatedObjects) {

    public static final String FR = "fr";
    // The relations that every witness shows in a condensed form.
    private static final List<String> STANDARD_RELATIONS = List.of(PO, RF, CO, FR);
    private static final String INIT_COLUMN = "Init";
    private static final String UNKNOWN_LOCATION = "@unknown";

    public enum Kind {
        READ("Reads"), WRITE("Writes"), LOCAL("Local computations"), ASSERTION("Assertions"), OTHER("Other events");

        private final String description;

        Kind(String description) {
            this.description = description;
        }

        @Override
        public String toString() {
            return description;
        }
    }

    // The address is null for events that do not access memory.
    public record Node(int id, int column, int row, String label, String sublabel, boolean isInit,
                       Kind kind, String address, Map<String, String> details) {
    }

    public record Edge(String relation, int from, int to) {
    }

    public record AxiomInfo(String term, String status, boolean isViolated) {
    }

    public record MemoryValue(String address, String value) {
    }

    // The size is in bytes. The allocation site is "static" for objects that exist from the start.
    public record AllocatedObject(String name, BigInteger address, BigInteger size, String allocationSite) {
    }

    // Applies the function to all texts that may mention the source file, e.g., to replace the name of the file.
    public WitnessGraph mapSourceTexts(UnaryOperator<String> function) {
        final List<Node> mappedNodes = nodes.stream().map(node -> {
            final Map<String, String> details = new LinkedHashMap<>();
            node.details().forEach((key, value) -> details.put(key, function.apply(value)));
            return new Node(node.id(), node.column(), node.row(), node.label(), function.apply(node.sublabel()),
                    node.isInit(), node.kind(), node.address(), Collections.unmodifiableMap(details));
        }).toList();
        final List<AllocatedObject> mappedObjects = allocatedObjects.stream()
                .map(object -> new AllocatedObject(object.name(), object.address(), object.size(), function.apply(object.allocationSite())))
                .toList();
        return new WitnessGraph(columns, mappedNodes, edges, modelRelations, axioms, finalMemory, mappedObjects);
    }

    // The memory locations that are accessed by the events of the graph.
    public List<String> addresses() {
        return nodes.stream().map(Node::address).filter(Objects::nonNull).distinct().sorted().toList();
    }

    public List<String> relations() {
        return edges.stream().map(Edge::relation).distinct().toList();
    }

    public static WitnessGraph from(Execution execution) {
        return new Builder(execution).build();
    }

    private static final class Builder {

        private record RawEdge(String relation, Event from, Event to) {
        }

        private final Execution execution;

        private Builder(Execution execution) {
            this.execution = execution;
        }

        private WitnessGraph build() {
            // ----- Events of the program threads -----
            final Map<Thread, List<Event>> shownEvents = new LinkedHashMap<>();
            for (ThreadExecution thread : execution.getThreads()) {
                if (IRHelper.isInitThread(thread.getThread())) {
                    continue;
                }
                final List<Event> events = thread.getTrace().stream().filter(Builder::isShown).toList();
                if (!events.isEmpty()) {
                    shownEvents.put(thread.getThread(), events);
                }
            }
            final Set<Event> shown = shownEvents.values().stream().flatMap(List::stream).collect(Collectors.toSet());

            // ----- Edges -----
            final List<RawEdge> rawEdges = new ArrayList<>();
            for (List<Event> events : shownEvents.values()) {
                for (int i = 1; i < events.size(); i++) {
                    rawEdges.add(new RawEdge(PO, events.get(i - 1), events.get(i)));
                }
            }
            final EventGraph rf = getRelation(RF);
            final EventGraph co = getRelation(CO);
            final EventGraph fr = getRelation(FR);
            rf.apply((from, to) -> rawEdges.add(new RawEdge(RF, from, to)));
            // Like in the graphical witnesses, coherence edges within a thread are omitted because they follow from po.
            co.apply((from, to) -> {
                if (from.getThread() != to.getThread() && isImmediateCoherence(co, from, to)) {
                    rawEdges.add(new RawEdge(CO, from, to));
                }
            });
            // Only the co-earliest writes that overwrite the value of a read.
            fr.apply((read, write) -> {
                if (fr.getRange(read).stream().noneMatch(earlier -> co.contains(earlier, write))) {
                    rawEdges.add(new RawEdge(FR, read, write));
                }
            });
            rawEdges.removeIf(edge -> !(shown.contains(edge.from()) || edge.from() instanceof Init)
                    || !(shown.contains(edge.to()) || edge.to() instanceof Init));

            // ----- Nodes -----
            final List<Init> initWrites = rawEdges.stream()
                    .flatMap(edge -> Stream.of(edge.from(), edge.to()))
                    .filter(Init.class::isInstance)
                    .map(Init.class::cast)
                    .distinct()
                    .sorted(Comparator.comparing(execution::addressValue))
                    .toList();

            final List<String> columns = new ArrayList<>();
            final List<Node> nodes = new ArrayList<>();
            final Map<Event, Integer> ids = new HashMap<>();
            if (!initWrites.isEmpty()) {
                columns.add(INIT_COLUMN);
                for (Init write : initWrites) {
                    ids.put(write, nodes.size());
                    nodes.add(toNode(nodes.size(), 0, nodes.size(), write, INIT_COLUMN));
                }
            }
            shownEvents.forEach((thread, events) -> {
                final String threadName = getThreadString(thread);
                final int column = columns.size();
                columns.add(threadName);
                int row = 0;
                for (Event event : events) {
                    ids.put(event, nodes.size());
                    nodes.add(toNode(nodes.size(), column, row++, event, threadName));
                }
            });

            // The graph keeps co and fr completely. Their immediate edges only determined which initial writes to show.
            final Set<Edge> edges = new LinkedHashSet<>();
            rawEdges.stream()
                    .filter(edge -> edge.relation().equals(PO) || edge.relation().equals(RF))
                    .forEach(edge -> edges.add(new Edge(edge.relation(), ids.get(edge.from()), ids.get(edge.to()))));
            edges.addAll(toEdges(CO, co, ids));
            edges.addAll(toEdges(FR, fr, ids));

            return new WitnessGraph(List.copyOf(columns), List.copyOf(nodes), List.copyOf(edges),
                    getModelRelations(ids), getAxioms(), getFinalMemory(), getAllocatedObjects());
        }

        // The other named relations of the memory model, sorted by name, restricted to the events of the graph.
        private Map<String, List<Edge>> getModelRelations(Map<Event, Integer> ids) {
            final Map<String, List<Edge>> relations = new TreeMap<>();
            for (Relation relation : execution.getMemoryModel().getRelations()) {
                final boolean isStandard = STANDARD_RELATIONS.stream().anyMatch(relation::hasName);
                if (relation.isSet() || relation.getName().isEmpty() || isStandard) {
                    continue;
                }
                final String name = relation.getName().orElseThrow();
                final List<Edge> edges = toEdges(name, execution.getRelation(relation), ids);
                if (!edges.isEmpty()) {
                    relations.put(name, edges);
                }
            }
            return Collections.unmodifiableMap(relations);
        }

        private static List<Edge> toEdges(String name, EventGraph graph, Map<Event, Integer> ids) {
            final List<Edge> edges = new ArrayList<>();
            graph.apply((from, to) -> {
                if (from != to && ids.containsKey(from) && ids.containsKey(to)) {
                    edges.add(new Edge(name, ids.get(from), ids.get(to)));
                }
            });
            edges.sort(Comparator.comparingInt(Edge::from).thenComparingInt(Edge::to));
            return List.copyOf(edges);
        }

        private static boolean isShown(Event event) {
            return switch (event) {
                case MemoryCoreEvent _, GenericVisibleEvent _, Local _, Assert _ -> true;
                default -> false;
            };
        }

        // The memory model may lack a relation, in which case it is treated as empty.
        private EventGraph getRelation(String name) {
            return execution.getRelation(name).orElseGet(EventGraph::empty);
        }

        // Whether the co-edge is not implied by transitivity.
        private static boolean isImmediateCoherence(EventGraph co, Event first, Event second) {
            return co.getRange(first).stream().noneMatch(middle -> co.contains(middle, second));
        }

        private Node toNode(int id, int column, int row, Event event, String threadName) {
            final Map<String, String> details = new LinkedHashMap<>();
            details.put("Thread", threadName);
            details.put("Event", "E" + event.getGlobalId());
            final String address = event instanceof MemoryCoreEvent access ? getAddressString(execution.addressValue(access)) : null;
            final String label;
            final Kind kind;
            switch (event) {
                case Load load -> {
                    final String value = getValueString(execution.value(load));
                    label = "R(%s, %s)".formatted(address, value);
                    kind = Kind.READ;
                    details.put("Kind", "Read");
                    details.put("Address", address);
                    details.put("Value read", value);
                }
                case Store store -> {
                    final String value = getValueString(execution.value(store));
                    label = "W(%s, %s)".formatted(address, value);
                    kind = Kind.WRITE;
                    details.put("Kind", "Write");
                    details.put("Address", address);
                    details.put("Value written", value);
                }
                case MemoryCoreEvent access -> {
                    label = "%s(%s)".formatted(access.getClass().getSimpleName(), address);
                    kind = Kind.OTHER;
                    details.put("Address", address);
                }
                case Local local -> {
                    final String value = getValueString(execution.result(local));
                    label = "%s <- %s".formatted(local.getResultRegister(), value);
                    kind = Kind.LOCAL;
                    details.put("Kind", "Local computation");
                    details.put("Value", value);
                }
                case Assert assertion -> {
                    final boolean holds = !execution.assertionViolated(assertion);
                    label = "Assertion(%s)".formatted(holds);
                    kind = Kind.ASSERTION;
                    details.put("Kind", "Assertion");
                    details.put("Holds", String.valueOf(holds));
                }
                default -> {
                    label = event.toString();
                    kind = Kind.OTHER;
                }
            }
            final String location = getSourceLocationString(event);
            final String sourceLocation = location.equals(UNKNOWN_LOCATION) ? "" : location;
            if (!sourceLocation.isBlank()) {
                details.put("Source", sourceLocation);
            }
            details.put("Instruction", event.toString());
            final boolean isInit = event instanceof Init;
            final String sublabel = isInit ? "initial value"
                    : !sourceLocation.isBlank() ? sourceLocation
                    : event.toString();
            return new Node(id, column, row, label, sublabel, isInit, kind, address,
                    Collections.unmodifiableMap(details));
        }

        private String getAddressString(BigInteger address) {
            final MemoryLayout.AllocatedObject object = execution.getMemoryLayout().floor(address).orElse(null);
            if (object == null) {
                return address + " [OOB]";
            }
            final BigInteger offset = address.subtract(object.address());
            return object.object()
                    + (offset.signum() != 0 ? " + " + offset : "")
                    + (object.contains(address) ? "" : " [OOB]");
        }

        // Prints constants without their type, e.g., "1" instead of "bv64(1)".
        private static String getValueString(Expression value) {
            return switch (value) {
                case IntLiteral literal -> literal.getValue().toString();
                case ToMemoryCast cast when cast.getOperand() instanceof IntLiteral literal -> literal.getValue().toString();
                default -> value.toString();
            };
        }

        private List<AxiomInfo> getAxioms() {
            final List<AxiomInfo> axioms = new ArrayList<>();
            for (Axiom axiom : execution.getMemoryModel().getAxioms()) {
                // A flagged axiom describes undesired behaviour: it raises its flag if it is satisfied.
                final boolean isSatisfied = execution.isSatisfied(axiom);
                final String status = axiom.isFlagged() ? (isSatisfied ? "flag raised" : "no flag")
                        : (isSatisfied ? "holds" : "violated");
                axioms.add(new AxiomInfo(axiom.toString(), status, axiom.isFlagged() == isSatisfied));
            }
            return List.copyOf(axioms);
        }

        private List<AllocatedObject> getAllocatedObjects() {
            return execution.getMemoryLayout().getAllocatedObjects().stream()
                    .sorted(Comparator.comparing(MemoryLayout.AllocatedObject::address))
                    .map(object -> new AllocatedObject(object.object().toString(), object.address(), object.size(),
                            getAllocationSiteString(object.object())))
                    .toList();
        }

        // Threads can have the same name, so the id is needed to tell them apart.
        private static String getThreadString(Thread thread) {
            return "%s (T%d)".formatted(thread.getName(), thread.getId());
        }

        private static String getAllocationSiteString(MemoryObject object) {
            if (object.isStaticallyAllocated()) {
                return "static";
            }
            final Alloc site = object.getAllocationSite();
            final String location = getSourceLocationString(site);
            return "%sin %s, %s".formatted(location.equals(UNKNOWN_LOCATION) ? "" : location + " ",
                    getThreadString(site.getThread()), object.isHeapAllocated() ? "heap" : "stack");
        }

        private List<MemoryValue> getFinalMemory() {
            return execution.getAccessedAddresses().stream()
                    // Memory that is only initialized is omitted to keep the list short.
                    .filter(address -> execution.getAccesses(address).stream()
                            .anyMatch(access -> access instanceof Store && !(access instanceof Init)))
                    .sorted()
                    .flatMap(address -> execution.getFinalStore(address).stream()
                            .map(store -> new MemoryValue(getAddressString(address), getValueString(execution.value(store)))))
                    .toList();
        }
    }
}
