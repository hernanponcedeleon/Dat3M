/*
 * Thread symmetry: nothing observable may happen between creating two symmetric threads.
 *
 * main writes x between creating t1 and t2, so t1 may see x == 0 while t2 cannot. Swapping them is not a symmetry. If
 * t1 reads x == 0, the assertion fails.
 * If t1 and t2 were treated as symmetric, breaking on coherence would require that t2 writes y only if t1 does, keeping
 * only executions where t1 reads x == 1, and wrongly report PASS.
 */
#include <assert.h>
#include <pthread.h>
#include <stdatomic.h>

atomic_int x, y;

void *worker(void *arg)
{
    if (atomic_load(&x) == 1) {
        atomic_store(&y, 1);
    } else {
        assert(0); // expected FAIL
    }
    return NULL;
}

int main()
{
    pthread_t t1, t2;
    pthread_create(&t1, NULL, worker, NULL);
    atomic_store(&x, 1);
    pthread_create(&t2, NULL, worker, NULL);
    return 0;
}
