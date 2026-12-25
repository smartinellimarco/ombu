schema A:
    b: int
    c?: str

    check:
        b >= 1
        b <= 2 if b not in [None, Undefined]
        len(c) >= 1 if c
