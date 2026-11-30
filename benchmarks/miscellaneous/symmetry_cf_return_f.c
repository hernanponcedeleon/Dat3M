/*
 * Thread symmetry: symmetric threads must return the same constant.
 *
 * Each worker returns 1 or 0, and main asserts on the pair of return values in join order. Swapping t1 and t2 changes
 * which return value is checked first, so it is not a symmetry. If t1 returns 1 and t2 returns 0, the assertion fails.
 * If t1 and t2 were treated as symmetric, breaking on control flow could drop this execution in favour of its mirror
 * (t1 returns 0, t2 returns 1), which satisfies the assertion, and wrongly report PASS.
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
        return (void *) 1;
    } else {
        y = 1;
        return (void *) 0;
    }
}

int main()
{
    pthread_t t1, t2;
    void *r1, *r2;
    pthread_create(&t1, NULL, worker, NULL);
    pthread_create(&t2, NULL, worker, NULL);
    pthread_join(t1, &r1);
    pthread_join(t2, &r2);

    assert(!(r1 == (void *) 1 && r2 == (void *) 0)); // expected FAIL
    return 0;
}
