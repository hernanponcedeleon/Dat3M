/*
 * Thread symmetry: other threads must not order symmetric threads indirectly.
 *
 * Between creating t1 and t2, main waits for relay (through flag and ack), which writes x. So t2 always reads x == 1
 * while t1 may still read x == 0.
 * Swapping t1 and t2 is not a symmetry. If t1 sets y and t2 then checks it, the assertion fails.
 * If t1 and t2 were treated as symmetric, breaking on control flow could drop this execution in favour of its mirror
 * (t2 sets y, t1 checks it), which cannot happen since t2 always reads x == 1, and wrongly report PASS.
 */
#include <assert.h>
#include <pthread.h>
#include <stdatomic.h>

extern void __VERIFIER_assume(int);

atomic_int x, y, flag, ack;

void *worker(void *arg)
{
    if (atomic_load(&x) == 0) {
        atomic_store(&y, 1);
    } else {
        assert(atomic_load(&y) == 0); // expected FAIL
    }
    return NULL;
}

void *relay(void *arg)
{
    __VERIFIER_assume(atomic_load(&flag));
    atomic_store(&x, 1);
    atomic_store(&ack, 1);
    return NULL;
}

int main()
{
    pthread_t t1, t2, t3;
    pthread_create(&t3, NULL, relay, NULL);
    pthread_create(&t1, NULL, worker, NULL);
    atomic_store(&flag, 1);
    __VERIFIER_assume(atomic_load(&ack));
    pthread_create(&t2, NULL, worker, NULL);
    return 0;
}
