export void add(uniform float a[], uniform int count) {
    foreach (i = 0 ... count) {
        a[i] = 1;
    }
    foreach_unique (value in b) {
        run(value);
    }
    unmasked {
        run(1);
    }
    foreach (i = 0 ... count)
        a[i] = 1;
    cif (count > 0) {
        run(2);
    }
}
