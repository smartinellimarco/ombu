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
                 ^ 0 eof
    with G
          ^ 0 eof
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
          ^ 2 eof
      u == null &&
                  ^ 2 eof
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
           ^ 10 eof
      kk;
  if (ll &&
           ^ 4 eof
      (mm ||
            ^ 6 eof
          nn)) {
    oo();
  }
  if (pp?.qq(
             ^ 4 eof
        rr,
      ) ??
          ^ 12 eof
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
              ^ 8 eof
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
