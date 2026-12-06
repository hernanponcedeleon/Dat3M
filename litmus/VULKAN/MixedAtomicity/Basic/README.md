This suite contains basic tests for mixed atomic and non-atomic accesses to the same memory location.
Each test has two threads communicating via a pair of atomics with sufficient scope, either an atomic store and an atomic load or two atomic stores: release-acquire in the `acqrel-*` tests and relaxed in the `relaxed-*` tests.
Either of the threads additionally contains a third access to the same location, possibly non-atomic and/or with insufficient scope.
Under the new model, relaxed atomics are sufficient to provide ordering for non-private accesses, while the original model requires release-acquire semantics.
Two atomic stores are mutually ordered by coherence but never synchronise, so in the `rw-w`, `w-wr` and `ww-w` tests the original model provides no ordering at all, and a condition on the final state pins the coherence order.

Tests where the third access is po-after the atomic load (`w-rr` and `w-rw`) can be mapped to a conditional branch in a real program.
Other tests cannot be mapped to a real program, as the third access has no po-earlier load to be guarded by.
They are included for completeness of testing theoretical model executions.
Only the data race check is meaningful in the tests where the third access is a write (`w-rw`, `wr-w`, `ww-r` and `ww-w`), and in `rw-w` and `w-wr`, where the condition on the final state already determines the value read.
