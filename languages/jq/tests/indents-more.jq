def a(b; c):
  if b
  then c
  else
    d(
      1;
      2
    )
  end
;

reduce .[] as $e (
  {};
  . + {
    ($e):
      1
  }
)
| ( .f
  | .g
  )
| "h
i"
