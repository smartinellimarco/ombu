type A =
  | B
     ^ 0 eof
  | {
      a: string;
    }
  | C;

type D<
  T,
  U,
> = Pick<
  T,
  U
>;

type E<T> = T extends F
  ? {
      a: T;
    }
  : [
      T,
    ];

interface G {
  a:
    | string
            ^ 2 eof
    | number;
  b: null | {
    c: string;
  };
}
