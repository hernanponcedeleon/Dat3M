/*
 * Thread symmetry: nothing observable may happen between creating two symmetric threads.
 *
 * main writes y between creating t1 and t2, so t1 may see y == 0 while t2 and t3 cannot. Only t2 and t3 are
 * symmetric. If t1 reads y == 0 and sets x = 1, the assertion fails.
 * If t1 were treated as symmetric to t2, breaking on control flow could drop this execution in favour of its mirror (t2
 * sets x), which cannot happen since t2 always sees y == 1, and wrongly report PASS.
 */
#include <assert.h>
#include <pthread.h>
#include <stdatomic.h>

atomic_int x = 0, y = 0;

void *worker(void *arg)
{
    if (y == 0) {
        x = 1;
    }
    return NULL;
}

int main()
{
    pthread_t t1, t2, t3;
    pthread_create(&t1, NULL, worker, NULL);
    y = 1;
    pthread_create(&t2, NULL, worker, NULL);
    pthread_create(&t3, NULL, worker, NULL);
    pthread_join(t1, NULL);
    pthread_join(t2, NULL);
    pthread_join(t3, NULL);

    assert(x == 0); // expected FAIL
    return 0;
}
