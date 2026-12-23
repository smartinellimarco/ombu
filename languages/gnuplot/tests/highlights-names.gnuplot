# note
^^^^^^ @comment.line
set terminal pngcairo size 800,600 enhanced font "Verdana"
^^^ @keyword
    ^^^^^^^^ @variable.other.member
                           ^^^ @constant.numeric.integer
                                   ^^^^^^^^ @constant.builtin
                                            ^^^^ @variable.other.member
set output 'a.png'
           ^^^^^^^ @string
add(x) = sin(x) + 1.5
^^^ @function
    ^ @variable.parameter
       ^ @operator
         ^^^ @function.builtin
             ^ @variable.parameter
                  ^^^ @constant.numeric.float
array A[3] = [1,2,3]
^^^^^ @keyword.storage.type
      ^ @variable
$data << EOD
^^^^^ @variable
      ^^ @operator
         ^^^ @label
1 2
EOD
if (num > 1 && !x) {
^^ @keyword.control.conditional
    ^^^ @variable
        ^ @operator
            ^^ @operator
               ^ @operator
  print "a\n"
  ^^^^^ @keyword
} else {
  ^^^^ @keyword.control.conditional
  break
  ^^^^^ @keyword.control.repeat
}
do for [i=1:3] {
^^ @keyword.control.repeat
   ^^^ @keyword.control.repeat
  plot "d.txt" using 1:2 with lines lw 2 title "x"
  ^^^^ @keyword
               ^^^^^ @variable.other.member
                         ^^^^ @variable.other.member
                              ^^^^^ @constant.builtin
                                    ^^ @variable.other.member
                                         ^^^^^ @variable.other.member
}
while (1) { continue }
^^^^^ @keyword.control.repeat
            ^^^^^^^^ @keyword.control.repeat
set xrange [0:*]
    ^^^^^^ @variable.other.member
              ^ @constant.builtin
y = x > 1 ? 2 : pi
          ^ @operator
              ^ @operator
                ^^ @constant.builtin
load "a.gp"
^^^^ @keyword.control.import
     ^^^^^^ @string.special.path
