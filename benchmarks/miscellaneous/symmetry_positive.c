/*
 * Thread symmetry: positive case.
 *
 * Both workers run the same code without arguments, are created and joined back to back and return the same
 * constant: swapping them is a symmetry, so they must form one class.
 * Checked by AnalysisTest#threadSymmetry. Every execution has a feasible mirror (t1 and t2 exchanged), so lex-leader
 * symmetry breaking (encoding.symmetry.breakOn=cf or co) may keep just one of the two.
 */
#include <pthread.h>
#include <stdatomic.h>

extern int __VERIFIER_nondet_int(void);

atomic_int x, y;

void *worker(void *arg)
{
    if (__VERIFIER_nondet_int()) {
        x = 1;
    } else {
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
    pthread_join(t2, NULL);
    return 0;
}
