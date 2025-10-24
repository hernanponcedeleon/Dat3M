package com.dat3m.dartagnan.spirv.vulkan;

import com.dat3m.dartagnan.task.verification.VerificationStatus;
import org.junit.runner.RunWith;
import org.junit.runners.Parameterized;

import java.util.Arrays;

import static com.dat3m.dartagnan.task.verification.VerificationStatus.FAIL;
import static com.dat3m.dartagnan.task.verification.VerificationStatus.PASS;

@RunWith(Parameterized.class)
public class TanglesAssertionsTest extends AbstractSpirvVulkanTest {

    public TanglesAssertionsTest(String file, int bound, VerificationStatus expected) {
        super("spirv/vulkan/tangles/" + file, bound, expected);
    }

    @Parameterized.Parameters(name = "{index}: {0}, {1}, {2}")
    public static Iterable<Object[]> data() {
        return Arrays.asList(new Object[][]{
                {"basic-NonUniformArithmetic.spvasm", 1, PASS},
                {"basic-NonUniformBallot.spvasm", 1, PASS},
                {"basic-NonUniformShuffle.spvasm", 1, PASS},
                {"simt-step-fig4.spvasm", 4, FAIL},
                {"simt-step-fig10-dep.spvasm", 1, FAIL},
                {"simt-step-fig10-iadd-barrier.spvasm", 1, PASS},
                {"simt-step-fig10-iadd-trans.spvasm", 1, FAIL},
                {"simt-step-fig10-iadd.spvasm", 1, FAIL},
                {"simt-step-fig10-inc-barrier.spvasm", 1, PASS},
                {"simt-step-fig10.spvasm", 1, FAIL},
                {"simt-step-fig11.spvasm", 1, FAIL},
                {"basic-groupAll-all.spvasm", 1, PASS},
                {"basic-groupAll-none.spvasm", 1, PASS},
                {"basic-groupAll-some.spvasm", 1, PASS},
                {"basic-groupAny-all.spvasm", 1, PASS},
                {"basic-groupAny-none.spvasm", 1, PASS},
                {"basic-groupAny-some.spvasm", 1, PASS},
                {"basic-group-ids.spvasm", 1, PASS},
                {"basic-group-subgroups.spvasm", 1, PASS},
                {"branch-1.spvasm", 1, PASS},
                {"branch-2.spvasm", 1, PASS},
                {"branch-3.spvasm", 1, PASS},
                {"chain-1.spvasm", 1, PASS},
                {"chain-2.spvasm", 1, FAIL}, // Should be PASS unless dep prevents reordering
                {"chain-3.spvasm", 1, FAIL}, // Should be PASS unless dep prevents reordering
                {"loop-1.spvasm", 1, FAIL},
                {"loop-2.spvasm", 1, PASS},
                {"loop-3.spvasm", 1, FAIL}, // Should be PASS unless dep prevents reordering
                {"loop-4.spvasm", 1, FAIL},
                {"oota.spvasm", 1, PASS}, // I think we should allow OOTA
                {"propagation.spvasm", 1, PASS}, // Should be FAIL unless dep prevents reordering
                {"reordering-rw-dep.spvasm", 1, PASS}, // Should be FAIL unless dep prevents reordering
                {"reordering-rw-no-dep.spvasm", 1, PASS},
                {"reordering-wr-dep.spvasm", 1, PASS}, // Should be FAIL unless dep prevents reordering
                {"reordering-wr-no-dep.spvasm", 1, PASS},
                {"reordering-ww-dep.spvasm", 1, PASS}, // Should be FAIL unless dep prevents reordering
                {"reordering-ww-no-dep.spvasm", 1, PASS},
        });
    }
}
