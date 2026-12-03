package com.dat3m.dartagnan.task;

import com.dat3m.dartagnan.configuration.Property;
import com.dat3m.dartagnan.encoding.ActiveSetAnalysis;
import com.dat3m.dartagnan.encoding.EdgeEquivalenceAnalysis;
import com.dat3m.dartagnan.program.Program;
import com.dat3m.dartagnan.program.Thread;
import com.dat3m.dartagnan.program.analysis.*;
import com.dat3m.dartagnan.program.analysis.alias.AliasAnalysis;
import com.dat3m.dartagnan.program.analysis.interval.IntervalAnalysis;
import com.dat3m.dartagnan.program.analysis.symmetry.ThreadSymmetry;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.processing.ProcessingManager;
import com.dat3m.dartagnan.task.verification.VerificationTask;
import com.dat3m.dartagnan.wmm.Wmm;
import com.dat3m.dartagnan.wmm.analysis.RelationAnalysis;
import com.dat3m.dartagnan.wmm.analysis.RelationEventDomains;
import com.dat3m.dartagnan.wmm.analysis.WmmAnalysis;
import com.dat3m.dartagnan.wmm.axiom.Axiom;
import com.dat3m.dartagnan.wmm.processing.WmmProcessingManager;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.sosy_lab.common.configuration.Configuration;
import org.sosy_lab.common.configuration.InvalidConfigurationException;

import java.util.List;

// This class holds the typical processing and analysis steps that we do to solve tasks
// It is currently a set of static utility, but we might make this a proper class
// in the future that could subsume/combine the pipelines for Program and Wmm processing.
public class TaskProcessor {

    private static final Logger logger = LoggerFactory.getLogger(TaskProcessor.class);

    private TaskProcessor() {
    }

    public static void preprocessTask(Task task) throws InvalidConfigurationException {
        preprocessTask(task, task.getConfig());
    }

    public static void preprocessTask(Task task, Configuration config) throws InvalidConfigurationException {
        preprocessProgram(task, config);
        preprocessMemoryModel(task);
    }

    public static Context performStaticAnalyses(Task task, Context analysisContext) throws InvalidConfigurationException {
        return performStaticAnalyses(task, analysisContext, task.getConfig());
    }

    public static Context performStaticAnalyses(Task task, Context analysisContext, Configuration config) throws InvalidConfigurationException {
        performStaticProgramAnalyses(task, analysisContext, config);
        performStaticWmmAnalyses(task, analysisContext, config);
        performIntervalAnalysis(task, analysisContext, config);
        return analysisContext;
    }

    // ------------------------------------------------------------------------------------------

    private static void preprocessProgram(Task task, Configuration config) throws InvalidConfigurationException {
        Program program = task.getProgram();
        ProcessingManager.fromConfig(config).run(program);
    }

    private static void preprocessMemoryModel(Task task) {
        final Wmm memoryModel = task.getMemoryModel();

        // We remove flagged axioms if we do not check for them.
        if (task instanceof VerificationTask veriTask && !veriTask.getProperties().contains(Property.CAT_SPEC)) {
            List.copyOf(task.getMemoryModel().getAxioms()).stream()
                    .filter(Axiom::isFlagged)
                    .forEach(task.getMemoryModel()::removeConstraint);
        }
        WmmProcessingManager.newInstance().run(memoryModel);
    }

    private static void performStaticProgramAnalyses(Task task, Context analysisContext, Configuration config) throws InvalidConfigurationException {
        final Program program = task.getProgram();
        analysisContext.register(EventDomainRepository.class, EventDomainRepository.forProgram(program));
        analysisContext.register(BranchEquivalence.class, BranchEquivalence.fromConfig(program, config));
        analysisContext.register(ExecutionAnalysis.class, ExecutionAnalysis.fromConfig(program, task.getProgressModel(),
                analysisContext, config));
        analysisContext.register(ReachingDefinitionsAnalysis.class, ReachingDefinitionsAnalysis.fromConfig(program,
                analysisContext, config));
        final AliasAnalysis alias = AliasAnalysis.fromConfig(program, analysisContext, config, logger.isWarnEnabled());
        analysisContext.register(AliasAnalysis.class, alias);
        analysisContext.register(ThreadSymmetry.class, ThreadSymmetry.of(program, task.getProgressModel(), alias));

        for(Thread thread : program.getThreads()) {
            for(Event e : thread.getEvents()) {
                // Some events perform static analyses by themselves (e.g. Svcomp's EndAtomic)
                // which may rely on previous "global" analyses
                e.runLocalAnalysis(program, analysisContext);
            }
        }
    }

    private static void performStaticWmmAnalyses(Task task, Context analysisContext, Configuration config) throws InvalidConfigurationException {
        analysisContext.register(WmmAnalysis.class, WmmAnalysis.fromConfig(task.getMemoryModel(), task.getProgram().getArch(), config));
        analysisContext.register(RelationEventDomains.class, RelationEventDomains.newInstance(task.getMemoryModel(), analysisContext));
        analysisContext.register(RelationAnalysis.class, RelationAnalysis.fromConfig(task, analysisContext, config));
        analysisContext.register(ActiveSetAnalysis.class, ActiveSetAnalysis.newInstance(task.getMemoryModel(), analysisContext, config));
        analysisContext.register(EdgeEquivalenceAnalysis.class, EdgeEquivalenceAnalysis.fromConfig(task.getMemoryModel(), analysisContext, config));
    }

    private static void performIntervalAnalysis(Task task, Context analysisContext, Configuration config) throws InvalidConfigurationException {
        analysisContext.registerOptional(IntervalAnalysis.class, IntervalAnalysis.fromConfig(task.getProgram(), analysisContext, task.getMemoryModel(), config));
    }
}
