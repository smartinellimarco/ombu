class A {
  private b:
    | {
        c: D;
      }[]
    | null;
  e: F = {
    g: 1,
  };
}

type H = I &
  J;

type K = {
  l: ((
    m: N,
  ) => O) &
    ((p: Q) => R);
  s: T;
};

type U = V & (
  | W
  | X
);

const y = z as
  | A
     ^ 0 eof
  | B;

const c = d satisfies
  E;

type F = (g: H) =>
  | I
     ^ 0 eof
  | J;

type K =
  | L
     ^ 0 eof
  | Readonly<{
              ^ 4 eof
      m: N;
    }>
  | (
      | O
      | P
    );
