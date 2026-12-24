const a = b
  ? {
      c: 1,
    }
  : [
      1,
    ];

const d = e
  ? f(
      1,
    )
  : () => {
      g();
    };

if (
  a === 1 &&
  b ===
    2 &&
  c
) {
  d();
}
