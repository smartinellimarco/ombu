load(":a.bzl", b = "c")
^^^^ @keyword.control.import
     ^^^^^^^^ @string
               ^ @variable.parameter
def f(x):
    ^ @function
      ^ @variable.parameter
    y = struct(a = 1)
    ^ @variable
        ^^^^^^ @function.builtin
               ^ @variable.other.member
                   ^ @constant.numeric.integer
    fail("a")
    ^^^^ @function.builtin
    go(y, srcs = glob(["*"]))
    ^^ @function
                 ^^^^ @function
