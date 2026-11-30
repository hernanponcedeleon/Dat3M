This suite contains basic tests for mixing atomic and non-atomic accesses to the same memory location.
Each test has two threads communicating via a pair an atomic store and an atomic load, both having sufficient scope.
Either of the threads additionally contains the third access to the same location, potentially non-atomic and/or with insufficient scope.
The suite checks that under the current model non-private accesses remain ordered by same-location atomics with sufficient scope.

Tests with an additional instruction in the second thread (`w-rr` and `w-rw`) can be mapped to a conditional branch in a real program.
Other tests (`rr-w`, `rw-r`, `ww-r`) cannot be mapped to a real program, as they would require a conditional branch on a po-later guard.
They are included for completeness of testing theoretical model executions.
