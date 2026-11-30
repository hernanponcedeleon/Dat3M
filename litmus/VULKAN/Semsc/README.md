This test suite checks which memory accesses are ordered by storage class semantics bits of release-acquire operations.
It checks that under the new model only accesses to the corresponding storage class are ordered.

Additionally, it demonstrates a problem in the old model's of atomic instructions sharing a common storage class semantics bit.
It shows that this guarantee prevents the standard transformation of lowering release-acquire atomics to fences.
Under the old model, the fence lowering transformation enables the earlier forbidden reordering in the following tests:
- from `mp-atomic-unordered` to `mp-fences-unordered`,
- from `mp-atomic-unordered-3sc` to `mp-fences-unordered-3sc`,
- from `lb-atomic-unordered-3sc` to `lb-fences-unordered-3sc`,
- from `lb-atomic-unordered-3sc-extra-fence` to `lb-fences-unordered-3sc-extra-fence`.
