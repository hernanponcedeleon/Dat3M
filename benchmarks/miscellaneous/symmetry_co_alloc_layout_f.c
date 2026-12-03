/*
 * Thread symmetry: symmetric threads must not affect whether other allocations fail.
 *
 * Each worker allocates a stack array of 8 or 16 bytes. Objects are placed one after another, so the sizes chosen
 * by t1 and t2 shift the start of the heap differently, and main's huge malloc succeeds only for some of the
 * choices. If t1 takes the lock with b == 0 while t2 has b == 1, and main's allocation succeeds, the assertion fails.
 * If t1 and t2 were treated as symmetric, breaking on coherence could drop this execution in favour of its mirror,
 * in which main's allocation fails, and wrongly report PASS.
 */
#include <assert.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdlib.h>

extern int __VERIFIER_nondet_int(void);

atomic_int x, sum, lock;
_Atomic(volatile char *) published;

void *worker(void *arg)
{
    int b = !!__VERIFIER_nondet_int();
    _Alignas(16) volatile char local[8 + 8 * b];
    local[0] = 1;
    published = local;
    if (!atomic_exchange_explicit(&lock, 1, memory_order_acquire)) {
        sum += b;
        x = b;
        atomic_store_explicit(&lock, 0, memory_order_release);
    }
    return NULL;
}

int main()
{
    pthread_t t1, t2;
    pthread_create(&t1, NULL, worker, NULL);
    pthread_create(&t2, NULL, worker, NULL);
    void *p = malloc((size_t) -108);
    pthread_join(t1, NULL);
    pthread_join(t2, NULL);

    assert(!(sum == 1 && p != NULL && x == 0)); // expected FAIL
    return 0;
}
