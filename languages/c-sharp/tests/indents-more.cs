class A
{
	int B
	{
		get
		{
			return 1;
		}
	}

	void C(
		int a,
		int b
	)
	{
		D(
			1,
			2
		);
		var x = a
			.B()
			.C();
		if (a)
			b();
		else
			c();
		var y = z switch
		{
			1 => 2,
			_ => 3,
		};
#if DEBUG
		d();
#endif
	}
}
class H
{
    int A(int value) => value switch
    {
        0 => C,
        _ => value,
    };

    /// <summary>
    /// Gets
    /// <list>
    /// d
    /// </list>
    /// </summary>
    int d;
}
