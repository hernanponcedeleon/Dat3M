/*
 * Thread symmetry: the analysis must handle alignments that do not fit into an int.
 */
#include <assert.h>
#include <stdint.h>
#include <stdlib.h>

int main()
{
    const unsigned long alignment = 1UL << 32;
    void *p = aligned_alloc(alignment, alignment);
    assert(p == NULL || (uintptr_t) p % alignment == 0);
    return 0;
}
