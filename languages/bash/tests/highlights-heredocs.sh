cat<<EOF > a
^^^ @function
   ^^ @operator
     ^^^ @label
         ^ @operator
           ^ @string.special.path
b
^ @string
EOF
^^^ @label
cat 2<<EOF
^^^ @function
    ^^^ @operator
       ^^^ @label
$b
 ^ @variable
EOF
^^^ @label
cat <<\EOF
^^^ @function
    ^^ @operator
      ^^^^ @label
$b
^^ @string
EOF
^^^ @label
cat a<<-EOF | c
^^^ @function
    ^ @variable.parameter
     ^^^ @operator
        ^^^ @label
            ^ @operator
              ^ @function
	b
 ^ @string
	EOF
 ^^^ @label
a "b\$c \"d\" \x \\"
^ @function
  ^^ @string
    ^^ @constant.character.escape
      ^^ @string
        ^^ @constant.character.escape
          ^ @string
           ^^ @constant.character.escape
              ^^^ @string
                 ^^ @constant.character.escape
                   ^ @string
