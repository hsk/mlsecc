int printf();
void* calloc();

int main() {
    long* a = calloc(10, sizeof(long));
    long i = 0;
    for (i = 0; i < 10; i = i + 1) {
        a[i] = i;
    }
    for (i = 0; i < 10; i = i + 1) {
        printf("%d %d\n", *(a + i), a[i]);
    }
    return 0;
}
