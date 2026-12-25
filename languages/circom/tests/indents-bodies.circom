function z() {
    if (a &&
        b)
        c();
    else if (d)
        e();
    else
        f();

    if (a) {
        b();
    } else
        c();

    while (a)
        b();

    for (var i = 0; i < n; i++)
        if (a)
            b();
        else
            c();
}
