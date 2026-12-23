version (Windows)
{
    int a;
}
else version (Posix)
{
    int b;
    version (OSX)
    {
        int c;
    }
}
else version (Other)
    int d;
else
{
    int e;
}

enum Color
{
    red,
    green,
}

template Tp(T)
{
    T v;
}

class A
{
    void go()
    {
        if (x)
        {
            y();
        }
        else
        {
            z();
        }
    }
}
