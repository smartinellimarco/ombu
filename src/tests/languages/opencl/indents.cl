kernel void a(global int *b, int c) {
    if (c) {
        d();
    } else {
        e();
    }
    if (c)
        d();
    for (int i = 0; i < c; i++) {
        b[i] = 1;
    }
    switch (c) {
    case 1:
        break;
    }
}
