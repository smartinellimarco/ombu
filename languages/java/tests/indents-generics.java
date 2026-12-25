class A<
    B,
    C
> {
    D<
        E,
        F
    > g = new D<
        E,
        F
    >(
        h
    );

    <
        I
    > void j() {
        A.<
            I
        >k();
    }
}
