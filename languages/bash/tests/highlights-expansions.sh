cat <<EOS
^^^ @function
    ^^ @operator
      ^^^ @label
a ${B:+
^^ @string
    ^ @constant
  c "${D}" e} f $(cat <<X
  ^^^ @string
       ^ @constant
         ^^^ @string
              ^^ @string
                  ^^^ @function
                      ^^ @operator
                        ^ @label
in ${y}
^^^ @string
     ^ @variable
X
^ @label
)
EOS
^^^ @label
cat <<A <<B
^^^ @function
    ^^ @operator
      ^ @label
        ^^ @operator
          ^ @label
${C:-
  ^ @constant
d}
^ @string
A
^ @label
b
^ @string
B
^ @label
