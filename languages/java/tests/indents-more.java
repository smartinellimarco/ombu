class A {
    int[] a = {
        1,
        2
    };

    void b(
        int c,
        int d
    ) {
        if (c)
            d();
        else
            e();
        for (int i : a) {
            f();
        }
        items.stream()
            .map(x -> {
                return x;
            })
            .collect(
                1
            );
        switch (x) {
            case 1:
                g();
                    ^ 16
            default:
                h();
        }
        int e =
            1;
    }
}
