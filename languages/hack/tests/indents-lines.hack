<?hh

type A =
  shape();

final class B
             ^ 0 eof
  extends C
  implements
    D,
    E {
  attribute
    string f,
    int g;

  const string H =
    "h";
  private I $i =
    I::J;
}

function k(): void {
  $a = dict[
    "b" =>
      "c",
    "d" => dict[
      "e" => 1,
    ],
  ];
  $l = m(
    ($a["b"] ?? null)
                     ^ 4 eof
      as dict<_, _>,
    $n === o()
      ? p($n)
      : q(
          ^ 8 eof
          $n,
        ),
    "r".
    "s".
    "t",
    $u
      |> v($$)
      |> w($$),
    $x &&
    $y,
  );

  return $z.
    "z".
    "y";
}
