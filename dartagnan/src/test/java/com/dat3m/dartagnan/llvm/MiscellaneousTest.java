package com.dat3m.dartagnan.llvm;

import com.dat3m.dartagnan.configuration.Arch;
import com.dat3m.dartagnan.configuration.OptionNames;
import com.dat3m.dartagnan.task.verification.VerificationStatus;
import com.dat3m.dartagnan.task.Task;
import org.junit.runner.RunWith;
import org.junit.runners.Parameterized;
import org.sosy_lab.java_smt.SolverContextFactory.Solvers;

import java.util.Arrays;

import static com.dat3m.dartagnan.configuration.Arch.*;
import static com.dat3m.dartagnan.task.verification.VerificationStatus.*;

@RunWith(Parameterized.class)
public class MiscellaneousTest extends AbstractLlvmTest {

    private final int bound;

    public MiscellaneousTest(String name, Arch target, VerificationStatus expected, int bound) {
        super(name, target, expected);
        this.bound = bound;
    }

    @Override
    protected String getProgramPathString() { return "miscellaneous/%s.ll"; }

    @Override
    protected int getBound() { return bound; }

    @Override
    protected long getTimeoutSeconds() { return 180; }

    @Override
    protected Solvers getSolver() { return Solvers.Z3; }

    @Override
    protected Task.TaskBuilder getTaskBuilder() {
        Task.TaskBuilder task = super.getTaskBuilder();
        if (name.equals("recursion")) {
            task = task.withOption(OptionNames.RECURSION_BOUND, String.valueOf(bound));
        }
        if (name.equals("memcpy_s")) {
            task = task.withOption(OptionNames.MIXED_SIZE, "true");
        }
        if (name.startsWith("symmetry_cf_")) {
            task = task.withOption(OptionNames.BREAK_SYMMETRY_ON, "cf");
        }
        if (name.startsWith("symmetry_co_")) {
            task = task.withOption(OptionNames.BREAK_SYMMETRY_ON, "co");
        }
        if (name.equals("symmetry_co_alloc_flags_f")) {
            // Only calloc'ed memory reads zero, so the workers differ.
            task = task.withOption(OptionNames.MEMORY_IS_ZEROED, "false");
        }
        if (name.startsWith("calloc_nondet_size") || name.startsWith("calloc_huge_size")) {
            // Uninitialized memory is nondeterministic, so only calloc'ed memory reads zero.
            task = task.withOption(OptionNames.MEMORY_IS_ZEROED, "false");
        }
        return task;
    }

    @Parameterized.Parameters(name = "{index}: {0}, target={1}")
    public static Iterable<Object[]> data() {
        return Arrays.asList(new Object[][]{
                {"idd_dynamic", ARM8, FAIL, 1},
                {"idd_dynamic_2", ARM8, FAIL, 1},
                {"propagatableSideEffects", ARM8, FAIL, 1},
                {"SB-RMW", TSO, PASS, 1},
                {"SB-RMW", IMM, PASS, 1},
                {"SB-asm-mfences", TSO, PASS, 1},
                {"SB-asm-lwsync+sync", POWER, FAIL, 1},
                {"SB-asm-syncs", POWER, PASS, 1},
                {"MP_atomic_bool", IMM, PASS, 1},
                {"MP_atomic_bool_weak", IMM, FAIL, 1},
                {"memtoreg_merging_pointers", IMM, PASS, 1},
                {"nondet_loop", IMM, FAIL, 1},
                {"pthread_linux", IMM, PASS, 1},
                {"pthread_macos", IMM, PASS, 1},
                {"pthread_windows", IMM, PASS, 1},
                {"pthread_barrier_linux", IMM, PASS, 1},
                {"pthread_barrier_windows", IMM, PASS, 1},
                {"pthread_barrier_excess", IMM, PASS, 1},
                {"pthread_barrier_blocked", IMM, PASS, 1},
                {"pthread_barrier_f", IMM, FAIL, 1},
                {"pthread_mutex_recursive", IMM, PASS, 1},
                {"pthread_mutex_recursive_hold", IMM, PASS, 1},
                {"pthread_mutex_recursive_f", IMM, FAIL, 1},
                {"pthread_mutex_recursive_static_f", IMM, FAIL, 1},
                {"pthread_mutex_recursive_unlock_owner_f", IMM, FAIL, 1},
                {"pthread_mutex_recursive_double_unlock_f", IMM, FAIL, 1},
                {"pthread_mutex_recursive_cond_owner_f", IMM, FAIL, 1},
                {"pthread_mutex_errorcheck", IMM, PASS, 1},
                {"pthread_mutex_errorcheck_macos", IMM, PASS, 1},
                {"pthread_mutex_errorcheck_f", IMM, FAIL, 1},
                {"pthread_mutex_errorcheck_macos_f", IMM, FAIL, 1},
                {"pthread_mutex_recursive_cond", IMM, PASS, 1},
                {"pthread_mutex_recursive_macos", IMM, PASS, 1},
                {"pthread_mutex_recursive_static_macos_f", IMM, FAIL, 1},
                {"symmetry_cf_thread_arg_f", IMM, FAIL, 1},
                {"symmetry_cf_create_gap_f", IMM, FAIL, 1},
                {"symmetry_cf_join_gap_f", IMM, FAIL, 1},
                {"symmetry_cf_serial_f", IMM, FAIL, 1},
                {"symmetry_cf_return_f", IMM, FAIL, 1},
                {"symmetry_cf_conditional_f", IMM, FAIL, 1},
                {"symmetry_cf_relay_f", IMM, FAIL, 1},
                {"symmetry_co_alloc_flags_f", IMM, FAIL, 1},
                {"symmetry_co_alloc_failure_f", IMM, FAIL, 1},
                {"symmetry_co_alloc_layout_f", IMM, FAIL, 1},
                {"symmetry_co_nondet_f", IMM, FAIL, 1},
                {"symmetry_co_nondet_type_f", IMM, FAIL, 1},
                {"symmetry_large_alignment", IMM, PASS, 1},
                {"symmetry_co_create_gap_f", IMM, FAIL, 1},
                {"symmetry_co_thread_arg_f", IMM, FAIL, 1},
                {"symmetry_co_lost_update_f", IMM, FAIL, 1},
                {"symmetry_co_mutex_f", IMM, FAIL, 1},
                {"recursion", IMM, UNKNOWN, 1},
                {"recursion", IMM, PASS, 2},
                {"thread_chaining", IMM, PASS, 1},
                {"thread_inlining", IMM, PASS, 1},
                {"thread_inlining_complex", IMM, PASS, 1},
                {"thread_inlining_complex_2", IMM, PASS, 1},
                {"thread_local", IMM, PASS, 1},
                {"thread_loop", IMM, FAIL, 1},
                {"thread_id", IMM, PASS, 1},
                {"thread_return_val", IMM, PASS, 1},
                {"thread_invalid_join_self", IMM, FAIL, 1},
                {"thread_invalid_join_uninit", IMM, FAIL, 1},
                {"thread_create_tid_store", IMM, PASS, 1},
                {"funcPtrInStaticMemory", IMM, PASS, 1},
                {"verifierAssert", ARM8, FAIL, 1},
                {"uninitRead", IMM, FAIL, 1},
                {"multipleBackJumps", IMM, UNKNOWN, 1},
                {"memcpy_s", IMM, PASS, 1},
                {"staticLoops", IMM, PASS, 1},
                {"offsetof", IMM, PASS, 1},
                {"ctlz", IMM, PASS, 1},
                {"cttz", IMM, PASS, 1},
                {"jumpIntoLoop", IMM, PASS, 11},
                {"nondet_alloc", IMM, FAIL, 1},
                {"nondet_alloc_2", IMM, PASS, 1},
                {"nondet_aligned_alloc", IMM, PASS, 1},
                {"alignment", IMM, PASS, 1},
                {"unknown_function", IMM, FAIL, 1},
                {"ffs", IMM, PASS, 1},
                {"floats_1", IMM, PASS, 1},
                {"floats_2", IMM, PASS, 1},
                {"floats_3", IMM, PASS, 1},
                {"floats_4", IMM, PASS, 1},
                {"floats_5", IMM, PASS, 1},
                {"floats_5_f", IMM, FAIL, 1},
                {"floats_6", IMM, PASS, 1},
                {"floats_6_f", IMM, FAIL, 1},
                {"floats_7", IMM, PASS, 1},
                {"floats_8", IMM, PASS, 1},
                {"floats_9", IMM, PASS, 1},
                {"floats_10", IMM, PASS, 1},
                {"floats_11", IMM, PASS, 1},
                {"floats_12", IMM, PASS, 1},
                {"floats_13", IMM, PASS, 1},
                {"floats_14", IMM, PASS, 1},
                {"floats_15", IMM, PASS, 1},
                {"floats_15_f", IMM, FAIL, 1},
                {"floats_16", IMM, PASS, 1},
                {"floats_16_f", IMM, FAIL, 1},
                {"floats_17", IMM, PASS, 1},
                {"alias-shrinkToBounds", IMM, FAIL, 1},
                {"zext", IMM, PASS, 1},
                {"fallThroughCondJump", IMM, PASS, 1},
                {"fallThroughCondJump_f", IMM, FAIL, 1},
                {"phi_parallel", IMM, PASS, 3},
                {"phi_parallel_f", IMM, FAIL, 3},
                {"ilp32-long-cas", IMM, PASS, 1},
                {"ilp32-ubsan-struct", IMM, PASS, 1},
                {"deadNullCheckUnreachable", IMM, PASS, 1},
                {"calloc_nondet_size", IMM, PASS, 1},
                {"calloc_huge_size", IMM, PASS, 1},
                {"calloc_huge_size_f", IMM, FAIL, 1},
                {"calloc_nondet_size_f", IMM, FAIL, 1},
                {"main-args", IMM, PASS, 1},
                {"main-args_f", IMM, FAIL, 1},
                {"main-args-zero_f", IMM, FAIL, 1},
        });
    }
}
