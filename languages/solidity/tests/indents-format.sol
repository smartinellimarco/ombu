abstract contract A is
    B,
    C(1)
{
    bytes32 private constant X =
        0x0;

    function a() public {
        value = // swap
            (a | b) |
            (c);
        return
            a &&
            b
                ? c
                : d;
    }

    function b(
        uint a
    )
//                                                  ^ 4 eof
        internal
        pure
        returns (uint)
    {
        assembly {
            switch a
            case 1 {
                b := 1
            }
            default {
                b := 2
            }
        }
        if (a)
            // why
            b();
        else if (c)
            d();
        else
            e();
        for (uint i = 0; i < 2; i++)
            f();
        do
            g();
        while (h);
        try a.b() returns (uint c) {
            d();
        } catch Error(string memory e) {
            f();
        }
        emit A(
            b
        );
        revert B(
            c
        );
        uint d = a
            ? b
            : c
                ? d
                : e;
        bool f = a &&
            b;
        g(
            a ||
//                                                  ^ 12 eof
                b
        )
            .c();
    }
}
