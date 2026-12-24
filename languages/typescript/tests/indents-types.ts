type A =
  | B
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
    | number;
  b: null | {
    c: string;
  };
}
