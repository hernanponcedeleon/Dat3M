This test suite checks that redundant storage class semantics do not affect synchronization guarantees under the new model.

The `base` test is a variation of an atomic load buffer test with the two variables in different storage classes: `a` in `sc1`, `b` in `sc2`.
The atomics have no semantics of the other variable, but both carry the semantics of a third storage class `sc0`, which is not used by any access.
In this case, the new model provides no ordering guarantees for the atomics.

The other tests add non-atomic accesses in `sc0` and check that the atomics are ordered only if reordering them would create a cycle in location order, meaning that none of the `semsc0` flags is redundant.
This is the case in `cross-thread-{rw,wr,ww}-inscope`, where the atomics synchronize same-variable accesses with sufficient scope.
In the remaining tests the `sc0` accesses cannot form a cycle:
- in `single-*`, there is no second access to order against,
- in `diff-loc-*`, the accesses are to different locations,
- in `same-thread-*`, the accesses are ordered by program order, regardless of the atomics,
- in `cross-thread-rr-*`, neither access is a write,
- in the other `cross-thread-*`, the accesses lack sufficient scope.

The `cross-thread-{rw,wr}-nonpriv` variants give the same ordering results and differ only in the data race checks, where `filter (P1:r0 == 1)` determines which access comes first.

The `alias-*` tests repeat the `diff-loc-*` cases with the two variables mapped to the same location.
The atomics are not ordered in these tests either, as program order only orders accesses to the same variable.
A conflicting aliased pair is racy unless it is ordered as a read before a write, and that ordering only applies across threads.
This makes `alias-cross-thread-rw` not racy, while `alias-same-thread-rw` is.
