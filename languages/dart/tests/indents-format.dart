import 'a.dart'
    if (dart.library.io) 'b.dart';
export 'c.dart'
    show
        ^ 4 eof
        A,
        B;

typedef C =
    D Function(
      E e, {
            ^ 8 eof
      required F f,
    });

mixin G
       ^ 0 eof
    on
      ^ 4 eof
        H,
        I {
  void a() {}
}

class J extends K
    with G
    implements L, M {
  J(this.b)
    : c = b,
            ^ 4 eof
      super(
        d,
      );

  J.e({
    required this.f,
    this.g,
  }) : c = h(
             ^ 4 eof
         f,
       ),
       super(i);

  J.k(L l)
    : this(
           ^ 6 eof
        l,
      );

  int get m =>
      n.o;
}

void p(
  int q, {
          ^ 4 eof
  int? r,
}) {
  final s =
      t ??
      u == null &&
          v;
  final w =
      x
      ? y
      : z;
  final aa = bb
      ? cc(
           ^ 8 eof
          dd,
        )
      : ee
      ? ff
      : gg;
  hh = ii &&
      jj &&
      kk;
  if (ll &&
      (mm ||
          nn)) {
    oo();
  }
  if (pp?.qq(
             ^ 6 eof
        rr,
      ) ??
          ^ 8 eof
      false) {
    ss();
  }
  tt
      .uu()
      .vv((ww) {
        return ww;
      })
      .xx(
        yy,
      );
  zz(
    ab,
  ).ac();
  ad
    ..ae()
    ..af = ag;
  final ah = ai()
                 ^ 4
                 ^ 6 eof
    ..aj();
  ak(
    al:
        am,
    an: ao
        .ap(),
    aq: (ar) =>
        as.at,
  );
  av = aw(
    ax,
  ) as ay;
  while (az &&
      ba)
    bb();
  return switch (bc) {
    bd =>
         ^ 8 eof
      be
          ? bf
          : bg,
    _ => bh,
  };
}
