extern void *malloc(unsigned long sz);
extern void free(void *p);
extern void abort(void);

void *_Znwm(unsigned long sz) {
    return malloc(sz ? sz : 1);
}

void _ZdlPv(void *p) {
    free(p);
}

void __cxa_pure_virtual(void) {
    abort();
}

int __cxa_guard_acquire(long long *g) {
    return !__atomic_load_n((char *)g, __ATOMIC_ACQUIRE);
}

void __cxa_guard_release(long long *g) {
    __atomic_store_n((char *)g, 1, __ATOMIC_RELEASE);
}

void __cxa_guard_abort(long long *g) {
    (void)g;
}
