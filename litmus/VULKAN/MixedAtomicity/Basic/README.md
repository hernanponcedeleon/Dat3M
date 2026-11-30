This suite contains basic tests for mixed atomic and non-atomic accesses to the same memory location.
Each test has two threads communicating via a pair of an atomic store and an atomic load, both having sufficient scope: release-acquire in the `acqrel-*` tests and relaxed in the `relaxed-*` tests.
Either of the threads additionally contains a third access to the same location, possibly non-atomic and/or with insufficient scope.
Under the new model, relaxed atomics are sufficient to provide ordering for non-private accesses, while the original model requires release-acquire semantics.

Tests with an additional instruction in the second thread (`w-rr` and `w-rw`) can be mapped to a conditional branch in a real program.
Other tests cannot be mapped to a real program, as they would require a conditional branch on a po-later guard.
They are included for completeness of testing theoretical model executions.
In the `w-rw`, `wr-w` and `ww-r` tests the third access is a write, so only the data race check is meaningful.
