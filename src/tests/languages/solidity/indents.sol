import {
    A,
    B
} from "a";

contract C is D {
    struct E {
        uint a;
    }

    enum F {
        G,
        H
    }

    event I(
        uint a,
        uint b
    );

    modifier j() {
        _;
    }

    function k(
        uint a,
        uint b
    ) public returns (uint) {
        if (a > b) {
            return a;
        } else {
            b = 1;
        }

        for (uint i = 0; i < 2; i++) {
            l({
                a: 1,
                b: 2
            });
        }

        m(
            a,
            b
        );
        assembly {
            let x := add(1, 2)
            if x {
                leave
            }
        }
        return n(a, b);
    }
}
