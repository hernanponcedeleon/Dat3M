/*
 * Thread symmetry: symmetric threads must be created under the same conditions.
 *
 * Exactly one of the workers is created, and only the branch that creates t2 checks x.
 * If t1 and t2 were treated as symmetric, breaking on control flow could keep only executions
 * where t1 runs, in which x is never checked, and wrongly report PASS.
 */
#include <assert.h>
#include <pthread.h>
#include <stdatomic.h>

extern int __VERIFIER_nondet_int(void);

atomic_int x, y;

void *worker(void *arg)
{
    if (__VERIFIER_nondet_int()) {
        x = 1;
    } else {
        y = 1;
    }
    return NULL;
}

int main()
{
    pthread_t t1, t2;
    if (__VERIFIER_nondet_int()) {
        pthread_create(&t1, NULL, worker, NULL);
    } else {
        pthread_create(&t2, NULL, worker, NULL);
        assert(x == 0); // expected FAIL
    }
    return 0;
}
