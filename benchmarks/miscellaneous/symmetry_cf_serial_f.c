/*
 * Thread symmetry: a create may not be swapped with a join.
 *
 * t1 is created and joined before t2 is created, so t1 always runs before t2. Swapping them is not a symmetry. If t1
 * sets x and t2 then checks it, the assertion fails.
 * If t1 and t2 were treated as symmetric, breaking on control flow could drop this execution in favour of its mirror
 * (t2 sets x, t1 checks it), which cannot happen since t1 runs first, and wrongly report PASS.
 */
#include <assert.h>
#include <pthread.h>
#include <stdatomic.h>

extern int __VERIFIER_nondet_int(void);

atomic_int x;

void *worker(void *arg)
{
    if (__VERIFIER_nondet_int()) {
        x = 1;
    } else {
        assert(x == 0); // expected FAIL
    }
    return NULL;
}

int main()
{
    pthread_t t1, t2;
    pthread_create(&t1, NULL, worker, NULL);
    pthread_join(t1, NULL);
    pthread_create(&t2, NULL, worker, NULL);
    pthread_join(t2, NULL);
    return 0;
}
