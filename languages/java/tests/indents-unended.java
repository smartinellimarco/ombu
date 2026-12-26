class A {
    void f() {
        var a = b
            .c()
            .d();

        a = b.c()
            .d();

        b.c(1)
            .d();

        return b
            .c();

        return b == c
            && d;

        a = b
            ? c
            : d;
    }
}

class Q
    extends R
    implements S,
        T {
    int u;
}

interface V
    extends W {
}
