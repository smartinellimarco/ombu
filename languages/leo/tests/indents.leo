import a.aleo;

program b.aleo {
    record C {
        owner: address,
        d: u64,
    }

    fn main(
        a: u8,
        b: u8,
    ) -> u8 {
        let c = d(
            a,
            [
                b,
            ],
        );
        let e: u8 =
            a + b;
        if a == b {
            return a;
        } else {
            for i in 0u8..b {
                c += i;
            }
        }
        /* one
           two */
        return C {
            owner: a,
            d: b,
        };
    }
}
