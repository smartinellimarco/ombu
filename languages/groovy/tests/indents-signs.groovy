class A {
    @B(
        value = c,
        reason = "d"
    )
    def e(f) {
        println f,
            g
        assertOrdered f,
            'g',
            'h'
        switch (f) {
            case 1:
                return g
            default:
                h()
        }
        for (i in f)
            h(i)
        def j = f ||
            g ||
            h
        k(
            f,
            g
        )
    }
}
