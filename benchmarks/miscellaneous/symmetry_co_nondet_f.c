/*
 * Thread symmetry: symmetric threads must make the same nondeterministic choices.
 *
 * Both workers make two choices, but only t1 uses both: t1 can write 0, 2, 3, or 5, while t2 writes 2 or 3. If t1
 * writes last, x can be 0 or 5 and the assertion fails.
 * If t1 and t2 were treated as symmetric, breaking on coherence would require that t2 writes last, dropping this
 * execution in favour of its mirror, which cannot happen since t2 never writes 0 or 5, and wrongly report PASS.
 */
#include <assert.h>
#include <pthread.h>
#include <stdatomic.h>

extern int __VERIFIER_nondet_int(void);
extern unsigned int __VERIFIER_nondet_uint(void);

atomic_int x;

void *independent(void *arg)
{
    int a = !!__VERIFIER_nondet_int();
    int b = !!__VERIFIER_nondet_uint();
    x = a * 2 + !b * 3;
    return NULL;
}

void *correlated(void *arg)
{
    int a = !!__VERIFIER_nondet_int();
    (void) __VERIFIER_nondet_uint();
    x = a * 2 + !a * 3;
    return NULL;
}

int main()
{
    pthread_t t1, t2;
    pthread_create(&t1, NULL, independent, NULL);
    pthread_create(&t2, NULL, correlated, NULL);
    pthread_join(t1, NULL);
    pthread_join(t2, NULL);

    int r = x;
    assert(r == 2 || r == 3); // expected FAIL
    return 0;
}
