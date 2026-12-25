class A<T>
          ^ 0 eof
    extends B
    implements C, D {
    static E f(
        G g)
            ^ 4 eof
        throws H {
        if (i
            && j) {
            k();
        }

        l(
            "m" +
            "n",
            o);

        return
              ^ 8 eof
            p
            || q;
    }

    int r = s
        ? t
        : u;

    void v() {
        switch (w) {
            case 1 ->
                x();
            default -> {
                y();
            }
        }
    }
}
