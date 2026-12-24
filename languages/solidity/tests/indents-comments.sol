import {
    // below
    A,
    B
} from "a";

contract C is D { // after
    struct E {
        // below
        uint a;
    }

    enum F { // after
        G,
        H
    }

    event I(
        // below
        uint a,
        uint b
    );

    modifier j() { // after
        _;
    }

    function k(
        // below
        uint a,
        uint b
    ) public returns (uint) { // after
        if (a > b) {
            // below
            return a;
        } else { // after
            b = 1;
        }

        for (uint i = 0; i < 2; i++) {
            // below
            l({ // after
                a: 1,
                b: 2
            });
        }

        m(
            // below
            a,
            b
        );
        assembly { // after
            let x := add(1, 2)
            if x {
                // below
                leave
            }
        }
        return n(a, b);
    }
}
