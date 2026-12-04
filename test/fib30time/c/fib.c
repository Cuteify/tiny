#include <stdio.h>
#include <time.h>

long long fib(int n)
{
    if (n <= 1)
        return n;
    return fib(n - 1) + fib(n - 2);
}

int main()
{
    struct timespec s, e;
    clock_gettime(CLOCK_MONOTONIC, &s);
    long long r = fib(30);
    clock_gettime(CLOCK_MONOTONIC, &e);
    long long ns = (e.tv_sec - s.tv_sec) * 1000000000LL + (e.tv_nsec - s.tv_nsec);
    printf("fib(30)=%lld, time=%lld ns\n", r, ns);
    return 0;
}
