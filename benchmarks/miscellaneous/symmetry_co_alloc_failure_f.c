/*
 * Thread symmetry: symmetric threads must not depend on the memory layout.
 *
 * Heap objects are placed one after another, so only the second huge allocation does not fit into the address space
 * and returns NULL: t2 sets x, t1 does not, and the assertion fails.
 * If t1 and t2 were treated as symmetric, breaking on coherence would require that t2 writes x only if t1 does,
 * dropping this execution in favour of its mirror (t1 sets x), which cannot happen since t1's allocation succeeds,
 * and wrongly report PASS.
 */
#include <assert.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdlib.h>

atomic_int x;

void *worker(void *arg)
{
    void *p = malloc(1UL << 63);
    if (p == NULL) {
        x = 1;
    }
    return NULL;
}

int main()
{
    pthread_t t1, t2;
    pthread_create(&t1, NULL, worker, NULL);
    pthread_create(&t2, NULL, worker, NULL);
    pthread_join(t1, NULL);
    pthread_join(t2, NULL);

    assert(x == 0); // expected FAIL
    return 0;
}
