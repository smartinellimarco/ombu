module a::b {
    fun c(d: u8): u8 {
        let e =
            f(d);
        let g = d +
            1;
        match (d) {
            0 =>
                1,
            _ => 2,
        };
        e
    }
}
