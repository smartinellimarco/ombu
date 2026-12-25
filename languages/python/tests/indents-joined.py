def a():
    b = \
        c + \
        d
    b \
        .c() \
        .d()
    b + \
        c + \
        d
    while a and \
            b or \
            c:
        d
#                                       ^ 8
    with a as b, \
            c as d:
        pass
    match a:
        case b \
                | c:
            pass
#                                       ^ 8
    from a import b, \
        c, \
        d
    raise A, \
        "b"
    assert a, \
        "b %s" % \
        c
    b = a \
        + c(
            d
        ) \
        + e
    if len(a) == c(
        b
    ):
        d
#                                       ^ 8
    return \
        a
