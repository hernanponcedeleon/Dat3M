package com.dat3m.dartagnan.solver;

import com.dat3m.dartagnan.GlobalSettings;
import com.dat3m.dartagnan.task.Task;
import com.dat3m.dartagnan.utils.EnvironmentInfo;
import com.dat3m.dartagnan.smt.ProverWithTracker;

import com.google.common.base.Preconditions;
import org.slf4j.Logger;
import org.sosy_lab.common.ShutdownManager;
import org.sosy_lab.common.configuration.*;
import org.sosy_lab.java_smt.SolverContextFactory;
import org.sosy_lab.java_smt.api.ProverEnvironment;
import org.sosy_lab.java_smt.api.SolverContext;

import java.nio.file.Path;

import static com.dat3m.dartagnan.configuration.OptionNames.*;
import static com.dat3m.dartagnan.smt.SMTHelper.createSolverContext;
import static com.dat3m.dartagnan.utils.EnvironmentInfo.Architecture.X86_64;
import static com.dat3m.dartagnan.utils.OperatingSystem.LINUX;

// Base class for SMT-based model checkers
public abstract class SMTModelChecker<TTask extends Task> implements AutoCloseable {

    @Options
    public static class SMTConfig {
        @Option(
                name = SOLVER,
                description = "Uses the specified SMT solver as a backend.",
                toUppercase = true)
        private SolverContextFactory.Solvers solver = getDefaultSolver();

        private static SolverContextFactory.Solvers getDefaultSolver() {
            return EnvironmentInfo.getOperatingSystem() == LINUX
                    && EnvironmentInfo.getArchitecture() == X86_64
                    ? SolverContextFactory.Solvers.YICES2
                    : SolverContextFactory.Solvers.Z3;
        }

        public SolverContextFactory.Solvers getSolver() {
            return solver;
        }

        @Option(
                name = SMTLIB2,
                description = "Dump encoding to an SMTLIB2 file.")
        private boolean smtlib = false;

        public boolean getDumpSmtLib() {
            return smtlib;
        }
    }

    protected final TTask task;
    protected final SMTConfig smtConfig;
    private ShutdownManager shutdownManager = ShutdownManager.create();

    protected SolverContext solverContext;
    protected ProverWithTracker prover;

    protected SMTModelChecker(TTask task) throws InvalidConfigurationException {
        this.task = Preconditions.checkNotNull(task);
        this.smtConfig = new SMTConfig();

        task.getConfig().inject(smtConfig);
    }

    public void setShutdownManager(ShutdownManager shutdownManager) {
        Preconditions.checkNotNull(shutdownManager);
        this.shutdownManager = shutdownManager;
    }

    protected void checkForInterrupts() throws InterruptedException {
        // Sometimes the shutdown can be requested without triggering an exception
        // if we are not in native code at the time of request
        // This can lead to strange behaviors, so also do explicit checks
        shutdownManager.getNotifier().shutdownIfNecessary();
    }

    // ====================================== Logging utility ================================================

    protected static void logProverStatistics(Logger logger, ProverEnvironment prover) {
        if (!logger.isDebugEnabled()) {
            return;
        }

        StringBuilder smtStatistics = new StringBuilder("\n ===== SMT Statistics ===== \n");
        for (String key : prover.getStatistics().keySet()) {
            smtStatistics.append(String.format("\t%s -> %s\n", key, prover.getStatistics().get(key)));
        }
        logger.debug(smtStatistics.toString());
    }

    // ====================================== Solver utility ==================================================

    protected void initSMTSolver(Configuration config) throws InvalidConfigurationException {
        Preconditions.checkState(solverContext == null, "SolverContext already initialized");

        final Path smtDumpPath = smtConfig.getDumpSmtLib()
                ? GlobalSettings.getOutputDirectory().resolve(String.format("%s.smt2", task.getProgram().getName()))
                : null;

        solverContext = createSolverContext(config, shutdownManager.getNotifier(), smtConfig.getSolver());
        prover = new ProverWithTracker(solverContext, smtDumpPath, SolverContext.ProverOptions.GENERATE_MODELS);
    }

    @Override
    public void close() {
        if (prover != null) {
            prover.close();
            prover = null;
        }
        if (solverContext != null) {
            solverContext.close();
            solverContext = null;
        }
    }

}
