struct Point {
    int x;
private:
    int y;
}

void main() {
    auto values = [
        1,
        2,
    ];
    foreach (v; values) {
        if (v > 1) {
            writeln(v);
        } else {
            writeln("small");
        }
    }
    if (x)
        go();
//                                      ^ 4
    else if (y)
        go();
    switch (x) {
    case 1:
        go();
        break;
    default:
        go();
//                                      ^ 8
    }
    auto total =
        other;
//                                      ^ 4
}
