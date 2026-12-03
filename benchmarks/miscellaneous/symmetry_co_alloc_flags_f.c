/*
 * Thread symmetry: the workers must run the same code.
 *
 * The first worker (t1) has pthread_self() == 1 and allocates with calloc (zeroed memory); the second (t2) allocates
 * with malloc (uninitialised memory). Both allocations lower to the same events and differ only in the Alloc flags,
 * so the workers are not symmetric.
 * Run with uninitialised memory: t2 can read a non-zero value and set y, so the assertion fails.
 * If t1 and t2 were treated as symmetric, breaking on coherence would require that t2 writes y only if t1 does,
 * dropping this execution in favour of its mirror (t1 sets y), which cannot happen since t1's memory is zeroed, and
 * wrongly report PASS.
 */
#include <assert.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdint.h>
#include <stdlib.h>

atomic_int y;

void *worker(void *arg)
{
    int *p;
    if ((uintptr_t) pthread_self() == 1) {
        p = calloc(1, sizeof(int));
    } else {
        p = malloc(sizeof(int));
    }
    if (*p != 0) {
        y = 1;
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

    assert(y == 0); // expected FAIL
    return 0;
}
