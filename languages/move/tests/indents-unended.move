module a::b {
    fun f() {
        let a = b
            .c()
            .d();

        a = b.c()
            .d();

        b.c(1)
            .d();

        a = b == c
            && d;
    }
}
