This test suite checks which accesses are ordered by the storage class semantics of release-acquire operations.
Each test implements a message passing (`mp-*`) or load buffer (`lb-*`) pattern over two variables: `a` in `sc1`, `b` in `sc2`.
The `-atomic-` tests use release-acquire atomics; the `-fences-` tests are the same programs with every atomic access lowered to a relaxed atomic access plus a fence.
The `-partial-a-` and `-partial-b-` tests lower only the accesses to `a` and to `b`, respectively.

Under the new model, only accesses to the corresponding storage class are ordered.
The original model additionally orders atomic accesses that share a common storage class semantics bit, even when that bit orders no access.
That is incompatible with the standard transformation of lowering release-acquire atomics to fences.
Under the original model, the lowering enables a previously forbidden reordering in `mp-[atomic|fences|partial-a]-unordered`, `mp-[atomic|fences|partial-a]-unordered-3sc`, `lb-[atomic|fences]-unordered-3sc`, and `lb-[atomic|fences]-unordered-3sc-extra-fence`.
Under the new model every test gives the same result before and after the lowering.
