/*
 * Thread symmetry: breaking must keep a bug of genuinely symmetric threads.
 *
 * The workers are symmetric. Two workers can read the same value of c, losing an update, so the assertion fails.
 * Breaking on coherence only fixes the order in which the workers write c, which still allows a lost update.
 */
#include <assert.h>
#include <pthread.h>
#include <stdatomic.h>

atomic_int c;

void *worker(void *arg)
{
    int r = atomic_load(&c);
    atomic_store(&c, r + 1);
    return NULL;
}

int main()
{
    pthread_t t[3];
    for (int i = 0; i < 3; i++) {
        pthread_create(&t[i], NULL, worker, NULL);
    }
    for (int i = 0; i < 3; i++) {
        pthread_join(t[i], NULL);
    }
    assert(c == 3); // expected FAIL
    return 0;
}
