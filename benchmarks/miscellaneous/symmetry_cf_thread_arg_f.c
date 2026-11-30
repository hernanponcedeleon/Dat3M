/*
 * Thread symmetry: symmetric threads must receive the same arguments.
 *
 * The workers run the same code, but only the one whose argument is 1 writes x. Swapping two workers is not a
 * symmetry. Worker k sets x = 1, so the assertion fails.
 * If the workers were treated as symmetric, breaking on control flow could keep only executions where a worker with
 * argument 0 takes the branch, which is infeasible, and wrongly report PASS.
 */
#include <assert.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdint.h>

extern int __VERIFIER_nondet_int(void);
extern void __VERIFIER_assume(int);

atomic_int x = 0;

void *worker(void *arg)
{
    if ((intptr_t) arg) {
        x = 1;
    }
    return NULL;
}

int main()
{
    pthread_t t[3];
    int k = __VERIFIER_nondet_int();
    __VERIFIER_assume(k == 0 || k == 1);
    for (int i = 0; i < 3; i++) {
        pthread_create(&t[i], NULL, worker, (void *) (intptr_t) (i == k));
    }
    for (int i = 0; i < 3; i++) {
        pthread_join(t[i], NULL);
    }

    assert(x == 0); // expected FAIL
    return 0;
}
