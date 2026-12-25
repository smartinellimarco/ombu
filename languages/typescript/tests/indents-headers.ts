class A<T>
          ^ 0 eof
  extends B<T>
  implements C
{
  d: E;
}

export class F
              ^ 0 eof
  extends G {
  @a()
  h: I =
    /* b */ c({
      d: 1,
    });
}

export abstract class J
                       ^ 0 eof
  implements
    K,
    L
{
  m() {}
}

class N extends O<
  P
> {
  q: R;
}

interface S
           ^ 0 eof
  extends Omit<T, "u">,
                       ^ 2 eof
    V {
  w: X;
}

export const y = <
  Z = unknown,
>(
  a: Z,
) =>
  class extends a {
    b() {}
  };

const c: D = (e as any)[
  f
];
