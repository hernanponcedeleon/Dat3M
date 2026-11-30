/*
 * Thread symmetry: breaking must keep a bug of genuinely symmetric threads.
 *
 * The workers are symmetric. Two workers can both read flag == 0 and enter, so the assertion fails.
 * Breaking on coherence only fixes the order in which the workers write flag, which still allows two to enter.
 */
#include <assert.h>
#include <pthread.h>
#include <stdatomic.h>

atomic_int flag, in;

void *worker(void *arg)
{
    if (atomic_load(&flag) == 0) {
        atomic_store(&flag, 1);
        atomic_fetch_add(&in, 1);
    }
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
    assert(in <= 1); // expected FAIL
    return 0;
}
