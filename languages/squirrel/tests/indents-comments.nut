function g() {
    // below
    switch (a) { // after
        case 1:
            // below
            b();
            c();
            break;
        case 2: // after
            d();
            return;
        default:
            // below
            e();
            f();
    }
}
