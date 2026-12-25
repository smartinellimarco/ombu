const a =
  b === null ||
  c === null
    ? d
    : e;

const f = g
  ? h &&
    i
  : j === "k" ||
                ^ 4 eof
      j === "l"
    ? m
    : n +
      o;

function p() {
  return q &&
    r
    ? s +
         ^ 6 eof
        t
    : u ||
          ^ 6 eof
        v;
}

w(
  x ||
      ^ 2 eof
    y
    ? z +
         ^ 6 eof
        a
    : b,
);

const c = d
  ? // e
    f
  : // g
    // h
    i(
      j,
    );

const k = l ?
  m :
     ^ 4 eof
  n;

const o = p
  ? await q(
      r,
    )
  : s(
      t,
    ) || u;

const v = w
  ? ({
      x: y,
    }[z] ?? a)
  : /** @type {B} */ (
                      ^ 4 eof
      c
    ).d;

const e = f
  ? g
      .h()
      .i({
        j: k,
      })
  : (l ??
    m);

const n = {
  ...(o &&
          ^ 4 eof
  p
    ? { q }
    : {}),
  ...(r
    ? s
    : t),
};
