set title "Plot\n"
^ @keyword
          ^^^^^ @string
               ^^ @constant.character.escape
add(x) = sin(x) + 1.5
^ @function
         ^^^ @function.builtin
                ^ @operator
                  ^^^ @constant.numeric.float
num = 10
^ @variable
      ^^ @constant.numeric.integer
if (num > 1) {
^ @keyword.control.conditional
        ^ @operator
  print "a", num
  ^^^^^ @keyword
}
do for [i=1:3] {
^ @keyword.control.repeat
   ^^^ @keyword.control.repeat
  plot "data.txt" using 1:2 with lines
  ^^^^ @keyword
       ^^^^^^^^^^ @string
                  ^^^^^ @variable.other.member
                            ^^^^ @variable.other.member
}
