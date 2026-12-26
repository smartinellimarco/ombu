public class A {
    void f() {
        Integer a = b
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

public class A
              ^ 0 eof
    extends B
    implements C,
        D {
    Integer e;
}
