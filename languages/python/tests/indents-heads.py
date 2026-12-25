if a:
    b
elif (
    c
    and d
):
    e
elif f(
    g
):
    h
else:
    i

with (
    j() as k,
    l() as m,
):
    # n
    o

for p in q(
    r
):
    # s

    t
else:
    u

while (
    v
):
    w


def x(
    y,
):
    # z
    """a"""
    match b:
        case c(
            d=1,
        ):
            e
#            ^ 12
        case {
            "f": g,
        }:
            h


class i[
    T,
](
    j,
):
    # k
    l = 1

    try:
        m
    except (
        n,
    ):
        o
    finally:
        p
