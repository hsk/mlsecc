int printf();
#define A _foo_a
#define B _foo_b
int main() {
    int _foo_a;
    int _foo_b;
    _foo_a = 1;
    _foo_b = 2;
    printf("%d,%d\n", A, B);
    return 0;
}
