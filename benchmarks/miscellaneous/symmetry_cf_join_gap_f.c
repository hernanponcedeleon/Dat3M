/*
 * Thread symmetry: nothing observable may happen between joining two symmetric threads.
 *
 * main reads x, z and y after joining t1 but before joining t2, so it observes t1 completely and t2 only partially.
 * Swapping them is not a symmetry. If t1 sets x and t2 has set z but not yet y, the assertion fails.
 * If t1 and t2 were treated as symmetric, breaking on control flow could drop this execution in favour of its mirror
 * (t2 sets x, t1 sets z and y), which satisfies the assertion since main has already seen y == 1, and wrongly report
 * PASS.
 */
#include <assert.h>
#include <pthread.h>
#include <stdatomic.h>

extern int __VERIFIER_nondet_int(void);

atomic_int x = 0, y = 0, z = 0;

void *worker(void *arg)
{
    if (__VERIFIER_nondet_int()) {
        x = 1;
    } else {
        z = 1;
        y = 1;
    }
    return NULL;
}

int main()
{
    pthread_t t1, t2;
    pthread_create(&t1, NULL, worker, NULL);
    pthread_create(&t2, NULL, worker, NULL);
    pthread_join(t1, NULL);
    int a = x, c = z, b = y;
    pthread_join(t2, NULL);

    assert(!(a == 1 && c == 1 && b == 0)); // expected FAIL
    return 0;
}
