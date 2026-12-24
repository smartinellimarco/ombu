local a = import 'b';
local c(d) = {
  // below
  e: d,
};
{ // after
  f: [
    // below
    1,
    2,
  ],
  g: a.h( // after
    i,
  ),
  j:
    // below
    if k then l
               ^ 2 eof
    else m,
  n: ||| // after
    o
  |||,
}
