[Fact]
public class A : B<C>,
    D
     ^ 0 eof
    where E : F
{
    public A(int b)
        : base(b)
    {
        if (b
            && c)
        {
            d();
        }
        else
        {
            e();
        }
    }

    public int F
        => this.g;

    int G(int h) => new(i =>
    {
        i.J<int>();
        return new
        {
            K = 1,
                  ^ 16 eof
            L = new[]
            {
                2,
            },
        };
    });

    void M()
    {
        N(
            () =>
            {
                o();
            });

        int[] p =
                 ^ 12 eof
        [
            1,
            2,
        ];

        var q = r.Select(s => s.t)
            .Where(u => new V
            {
                W = 1,
            });

        x =
            y
            || z;

        return
              ^ 8 eof
            a
            ?? b;

    end:
        c = d with
        {
            E = 1,
        };

        var f = from g in h
                where g.i
                select g;

        switch (j)
        {
            case 1:
            {
                k();
                break;
            }
            default:
                l();
                break;
        }

        {
            m();
        }

        #region n
        o();
        #endregion
#if P
        q();
#else
        r();
#endif
    }
}
