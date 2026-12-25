void f()
{
    if (a != 0
            && !b)
    {
        return a
            ? b
            : c;
    }
    else static if (x ||
//                                      ^ 8 eof
            y)
        z = 1;
    else
        z = 2;
    scope (exit)
        a = b;
    auto s = "x" ~
        "y";
    static assert(is(T ==
        U));
    enforce(a, "b" ~
        c);
    throw new E("a" ~
        "b");
    static foreach (x; y)
        z();
    final switch (a)
    {
    case 1:
        b();
        break;
    case 2: .. case 4:
        c();
//                                      ^ 8
    default:
        assert(0);
//                                      ^ 8
    }
    with (a)
        b();
    try
        a();
    catch (E e)
        b();
    finally
        c();
    synchronized
        d();
    do
        e();
    while (g);
}

void g(T)(T a)
if (is(T) &&
    is(U))
{
    int x = a +
        b;
    alias A =
        B!(c);
    x = y
        .map!(a => b)
        .array;
    foo(a,
        b);
}

pragma(inline, true)
int h() {}

version (X)
//                                      ^ 4 eof
@safe unittest
{
}
