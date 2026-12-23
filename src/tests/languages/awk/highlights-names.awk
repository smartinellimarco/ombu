@include "a.awk"
^^^^^^^^ @keyword.control.import
         ^^^^^^^ @string.special.path
BEGIN { FS = ","; n[1] = 2.5 }
^^^^^ @keyword
        ^^ @variable.builtin
           ^ @operator
                  ^ @variable
                         ^^^ @constant.numeric.float
/^a+$/ && $1 > 0 { print $NF > "out"; next }
  ^ @string.regexp
          ^ @variable.builtin
           ^ @variable.builtin
                   ^^^^^ @function.builtin
                         ^ @operator
                          ^^ @variable.builtin
                             ^ @operator
                                      ^^^^ @keyword.control.return
function f(a, b) {
^^^^^^^^ @keyword.function
         ^ @function
           ^ @variable.parameter
  if (a in n) { return a ? b : -1 }
  ^^ @keyword.control.conditional
        ^^ @keyword.operator
                ^^^^^^ @keyword.control.return
                         ^ @operator
                             ^ @operator
                                ^ @constant.numeric.integer
  else { delete n[a] }
  ^^^^ @keyword.control.conditional
         ^^^^^^ @keyword
  for (k in n) { continue }
  ^^^ @keyword.control.repeat
         ^^ @keyword.control.repeat
                 ^^^^^^^^ @keyword.control.repeat
  while (("ls" | getline l) > 0) gsub(/x/, "y\n", a)
               ^ @operator
                 ^^^^^^^ @function.builtin
                                 ^^^^ @function.builtin
  switch (a) {
  ^^^^^^ @keyword.control.conditional
  case 1:
  ^^^^ @keyword.control.conditional
        ^ @punctuation.delimiter
    exit 1
    ^^^^ @keyword.control.return
  }
  return ns::g(a) !~ b
         ^^ @namespace
           ^^ @punctuation.delimiter
             ^ @function
                  ^^ @operator
}
