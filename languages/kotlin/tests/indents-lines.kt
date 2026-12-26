class A(
    val a: Int
) : B(),
    C {
    @D(
        e = [
            1,
            2,
        ]
    )
    constructor(a: B) : this(a) {
        b()
    }

    companion object : C by a,
                              ^ 4 eof
        D {
        val a = 1
    }

    fun a(
        b: (
            c: D,
            e: F
        ) -> Unit
    ): Map<A, B> =
        // Why
        c()

    fun a() = b {
        c()
    }

    fun <T> b(): T
                  ^ 4 eof
        where T : A,
        T : B {
        c
    }

    fun c()
    {
        when {
            a -> b
            is C ->
                d()
            e &&
                f -> {
                      ^ 20 eof
                g
            }
        }
    }
}

class B :
    C(),
    D
{
    val a = 1
}

typealias C = (a: B) ->
    D

fun d(a: B) {
    if (a)
        b()
    else
        c

    val x =
        // Why
        if (a)
            b()
        else if (c)
            d()
        else {
            e
        }

    x +=
        if (a) b
                ^ 4 eof
        else c

    if (a) b {
        c
    } else if (d) {
        e
    } else {
        f
    }

    if (
        a ||
        b ||
        c
    ) {
        d
    }

    if (a ||
        b ||
        c
    ) {
        d
    }

    while (a)
        b

    for (a in b)
        c

    do
        a()
    while (b)

    do {
        a
    } while (b)

    try {
        a
    }
    catch (e: E) {
        b
    } catch (e: F) {
        c
    } finally {
        d
    }

    return a ||
        b ||
        c
}

fun e() {
    val a = object : F,
        G {
        val a = 1
    }

    val a =
        "a" +
            "b" +
            "c"

    a
        .b()
        .c().d { e ->
            f()
            g()
        }.h {
            i
        }

    a.b
        ?.c
        .d[e]
        .f {
            g
        }

    a {
        b
    }
        .c()
        .d {
            e
        }

    a(b,
        c)
        .d()

    a(
        b
    ).c {
        d
    }

    a {
        b
    }.c {
        d
    }
    val f = g
        ?: h
        ?: return
}
