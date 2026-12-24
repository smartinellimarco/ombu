type
  # below
  Color = enum # after
    red
    green
         ^ 4
  Pair[T] = object
    # below
    x: int
    case kind: Color
    of red: # after
      y: int
    else:
      # below
      z: int

const # after
  a = 1
  b = 2

let c = @[
  # below
  1,
  2
]

proc go(a: int): int = # after
  let d = foo(
    # below
    1,
    2
  )
  if a > 1: # after
    return a
  elif a == 2:
    # below
    try: # after
      go()
    except ValueError:
      # below
      stop()
  else: # after
    b.map do (x: int):
      # below
      go(x)

suite "a": # after
  test "b":
    # below
    check true
