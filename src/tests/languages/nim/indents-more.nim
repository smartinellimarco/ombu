type
  Color = enum
    red
    green
#                                       ^ 4
  Pair[T] = object
    x: int
    case kind: Color
    of red:
      y: int
    else:
      z: int

const
  a = 1
  b = 2

let c = @[
  1,
  2
]

proc go(a: int): int =
  let d = foo(
    1,
    2
  )
  if a > 1:
    return a
  elif a == 2:
    try:
      go()
    except ValueError:
      stop()
  else:
    b.map do (x: int):
      go(x)

suite "a":
  test "b":
    check true
#                                       ^ 4
