/*
 * Thread symmetry: symmetric threads must make choices of the same type.
 *
 * t1 writes any 32-bit value, t2 only values up to 255. If t1 writes last, x can exceed 255 and the assertion fails.
 * If t1 and t2 were treated as symmetric, breaking on coherence would require that t2 writes last, dropping this
 * execution in favour of its mirror, which cannot happen since t2 never writes more than 255, and wrongly report
 * PASS.
 */
#include <assert.h>
#include <pthread.h>
#include <stdatomic.h>

extern unsigned int __VERIFIER_nondet_uint(void);
extern unsigned char __VERIFIER_nondet_uchar(void);

atomic_uint x;

void *wide(void *arg)
{
    x = __VERIFIER_nondet_uint();
    return NULL;
}

void *narrow(void *arg)
{
    x = __VERIFIER_nondet_uchar();
    return NULL;
}

int main()
{
    pthread_t t1, t2;
    pthread_create(&t1, NULL, wide, NULL);
    pthread_create(&t2, NULL, narrow, NULL);
    pthread_join(t1, NULL);
    pthread_join(t2, NULL);

    assert(x <= 255); // expected FAIL
    return 0;
}
