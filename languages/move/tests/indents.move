module a::b {
    use c::q::{
        d,
        e
    };

    public struct F has key {
        g: u8,
    }

    public enum H {
        I,
        J { k: u8 },
    }

    fun l(
        m: u8,
        n: u8,
    ): u8 {
        let o = F {
            g: 1,
        };
        if (m == n) {
            p(
                1,
            )
        } else {
            match (o) {
                H::I => 1,
                _ => {
                    2
                },
            }
        }
    }
}
