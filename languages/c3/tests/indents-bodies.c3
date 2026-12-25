fn void a()
{
    if (a)
        b();

    for (int i = 0;
        i < n;
        i++)
        c();

    foreach (a : b)
        c();

    while (a)
        b();
    d();
}
