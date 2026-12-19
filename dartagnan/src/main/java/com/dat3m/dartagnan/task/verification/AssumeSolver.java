package com.dat3m.dartagnan.task.verification;

import com.dat3m.dartagnan.configuration.Property;
import com.dat3m.dartagnan.encoding.*;
import com.dat3m.dartagnan.smt.ProverWithTracker;
import com.dat3m.dartagnan.solver.SMTModelChecker;
import com.dat3m.dartagnan.task.*;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.sosy_lab.common.configuration.InvalidConfigurationException;
import org.sosy_lab.java_smt.api.BooleanFormula;
import org.sosy_lab.java_smt.api.BooleanFormulaManager;
import org.sosy_lab.java_smt.api.Model;
import org.sosy_lab.java_smt.api.SolverContext;
import org.sosy_lab.java_smt.api.SolverException;

import java.util.List;

import static com.dat3m.dartagnan.task.verification.VerificationStatus.*;

public class AssumeSolver extends SMTModelChecker<VerificationTask> implements Verifier {

    private static final Logger logger = LoggerFactory.getLogger(AssumeSolver.class);

    private AssumeSolver(VerificationTask task) throws InvalidConfigurationException {
        super(task);
    }

    public static AssumeSolver create(VerificationTask task) throws InvalidConfigurationException {
        return new AssumeSolver(task);
    }

    protected Context preprocessAndAnalyze(Task task) throws InvalidConfigurationException {
        TaskProcessor.preprocessTask(task);
        return TaskProcessor.performStaticAnalyses(task, Context.create());
    }

    @Override
    public VerificationResult verify() throws InterruptedException, SolverException, InvalidConfigurationException {
        final Context analysisContext = preprocessAndAnalyze(task);

        initSMTSolver(task.getConfig());
        final SolverContext solverContext = this.solverContext;
        final ProverWithTracker prover = this.prover;

        EncodingContext context = EncodingContext.of(task, analysisContext, solverContext.getFormulaManager());
        ProgramEncoder programEncoder = ProgramEncoder.withContext(context);
        WmmEncoder wmmEncoder = WmmEncoder.withContext(context);
        SymmetryEncoder symmetryEncoder = SymmetryEncoder.withContext(context);
        BooleanFormulaManager bmgr = context.getBooleanFormulaManager();

        logger.info("Starting encoding using {}", solverContext.getVersion());
        prover.writeComment("Program encoding");
        prover.addConstraint(programEncoder.encodeFullProgram());
        prover.writeComment("Memory model encoding");
        prover.addConstraint(wmmEncoder.encodeFullMemoryModel());
        prover.writeComment("Symmetry breaking encoding");
        prover.addConstraint(symmetryEncoder.encodeFullSymmetryBreaking());

        // Adding bounds
        prover.writeComment("Bounds over variables");
        prover.addConstraint(programEncoder.encodeBounds());

        final BooleanFormula assumedEncoding;
        if (task instanceof WitnessValidationTask) {
            assumedEncoding = SvcompWitnessEncoder.withContext(context).encode();
            prover.writeComment("Witness encoding");
        } else {
            assumedEncoding = PropertyEncoder.withContext(context, wmmEncoder).encodeProperties(task.getProperties());
            prover.writeComment("Property encoding");
        }

        // Combined query "property violated or bound event executed", with the bounds check guarded by a literal.
        final BooleanFormula boundAssumption = bmgr.makeVariable("DAT3M_bound_assumption");
        prover.writeComment("Bound encoding");
        prover.addConstraint(bmgr.implication(boundAssumption, programEncoder.encodeBoundEventExec()));
        prover.addConstraint(bmgr.or(boundAssumption, assumedEncoding));

        // For Safety specs, we have SAT=FAIL, but for reachability specs, we have SAT=PASS
        final VerificationStatus satStatus =
                Property.getCombinedType(task.getProperties(), task) == Property.Type.SAFETY ? FAIL : PASS;

        checkForInterrupts();
        logger.info("Starting combined (property or bound) solver.check()");
        final VerificationResult result;
        if (prover.isUnsat()) {
            result = VerificationResult.withoutExecution(task, satStatus.invert());
        } else if (modelSatisfies(assumedEncoding)) {
            result = resultFromModel(context, satStatus);
        } else {
            // The model executes a bound event but does not violate the property.
            final VerificationResult unknownResult = resultFromModel(context, UNKNOWN);
            checkForInterrupts();
            logger.info("Starting property-only solver.check()");
            result = prover.isUnsatWithAssumptions(List.of(bmgr.not(boundAssumption)))
                    ? unknownResult
                    : resultFromModel(context, satStatus);
        }

        logProverStatistics(logger, prover);
        logger.info("Verification finished with result {}", result.getStatus());
        return result;
    }

    private boolean modelSatisfies(BooleanFormula literal) throws SolverException {
        try (Model model = prover.getModel()) {
            return Boolean.TRUE.equals(model.evaluate(literal));
        }
    }

    private VerificationResult resultFromModel(EncodingContext context, VerificationStatus status)
            throws SolverException {
        try (IREvaluator model = context.newEvaluator(prover)) {
            return VerificationResult.fromModel(task, status, model);
        }
    }

}
