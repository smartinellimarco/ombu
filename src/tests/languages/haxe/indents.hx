class A {
    var b = [
        1,
    ];

    function c() {
        d(
            1
        );
        while (e) {
            f = {
                g: 1,
            };
        }
        switch (h) {
            case I:
                j();
//                                       ^ 16
            default:
                k();
//                                       ^ 16
        }
    }
}
