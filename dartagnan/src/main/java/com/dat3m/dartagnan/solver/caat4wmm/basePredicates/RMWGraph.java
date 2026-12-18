package com.dat3m.dartagnan.solver.caat4wmm.basePredicates;

import com.dat3m.dartagnan.program.event.core.RMWStore;
import com.dat3m.dartagnan.solver.caat.predicates.relationGraphs.Edge;
import com.dat3m.dartagnan.solver.caat4wmm.EventData;

import java.util.List;

public class RMWGraph extends MaterializedWMMGraph {

    public RMWGraph() { }

    /* Right now there are three cases where the RMW-Relation is established:
     (1) LOCK : Load -> CondJump -> Store
     (2) RMW : RMWLoad -> RMWStore (completely static)
     (3) ExclAccess : ExclLoad -> ExclStore (dependent on control flow)

     We need to keep this in line with the implementation of RelRMW!
    */
    @Override
    public void repopulate() {
        for (List<EventData> events : model.getThreadEventsMap().values()) {
            EventData lastExclLoad = null;
            for (EventData e : events) {
                if (e.isRead()) {
                    if (e.isExclusive()) {  // LoadExcl
                        lastExclLoad = e;
                    }
                } else if (e.isWrite()) {
                    if (e.isExclusive()) { // StoreExcl
                        if (lastExclLoad == null) {
                            throw new IllegalStateException("Exclusive store was executed without preceding exclusive load.");
                        }
                        simpleGraph.add(new Edge(lastExclLoad.getId(), e.getId()));
                        lastExclLoad = null;
                    } else if (e.getEvent() instanceof RMWStore rmwStore) { // RMWStore
                        EventData load = model.getData(rmwStore.getLoadEvent()).get();
                        simpleGraph.add(new Edge(load.getId(), e.getId()));
                    }
                }
            }
        }
    }
}
