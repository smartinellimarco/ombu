class a(
  String $b,
) {
  file { 'c':
    d => [
      1,
    ],
  }
  if $e {
    f(
      1
    )
  } else {
    g { 'h': }
  }
}
