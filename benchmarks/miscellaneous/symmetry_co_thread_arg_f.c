/*
 * Thread symmetry: symmetric threads must receive the same arguments.
 *
 * Only the worker whose argument is 1 writes y. Swapping the workers is not a symmetry. If k == 1, the assertion fails.
 * If the workers were treated as symmetric, breaking on coherence would require that the second worker writes y only
 * if the first does, excluding k == 1, and wrongly report PASS.
 */
#include <assert.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdint.h>

extern int __VERIFIER_nondet_int(void);
extern void __VERIFIER_assume(int);

atomic_int y;

void *worker(void *arg)
{
    if ((intptr_t) arg) {
        atomic_store(&y, 1);
    }
    return NULL;
}

int main()
{
    pthread_t t[2];
    int k = __VERIFIER_nondet_int();
    __VERIFIER_assume(k == 0 || k == 1);
    for (int i = 0; i < 2; i++) {
        pthread_create(&t[i], NULL, worker, (void *) (intptr_t) (i == k));
    }
    for (int i = 0; i < 2; i++) {
        pthread_join(t[i], NULL);
    }
    assert(k == 0); // expected FAIL
    return 0;
}
