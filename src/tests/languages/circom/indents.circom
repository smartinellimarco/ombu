template A(b) {
    signal input c;
    for (var i = 0; i < 2; i++) {
        d <== e(
            c
        );
    }
}
