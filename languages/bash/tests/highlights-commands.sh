case $a in
^^^^ @keyword.control.conditional
      ^ @variable
        ^^ @keyword.control.conditional
  --b=*' '*) c ;;
  ^^^^^^^^^ @string
             ^ @function
  "d"*|e) f ;&
  ^^^^ @string
      ^ @operator
       ^ @string
          ^ @function
  (*) g
   ^ @string
      ^ @function
esac
^^^^ @keyword.control.conditional
for a do b; done
^^^ @keyword.control.repeat
    ^ @variable
      ^^ @keyword.control.repeat
         ^ @function
            ^^^^ @keyword.control.repeat
for a in b $c; { d; }
^^^ @keyword.control.repeat
    ^ @variable
      ^^ @keyword.control.repeat
         ^ @string
            ^ @variable
                 ^ @function
while read -r a; do echo done; done < b
^^^^^ @keyword.control.repeat
      ^^^^ @function.builtin
           ^^ @variable.parameter
              ^ @variable.parameter
                 ^^ @keyword.control.repeat
                    ^^^^ @function.builtin
                         ^^^^ @variable.parameter
                               ^^^^ @keyword.control.repeat
                                    ^ @operator
                                      ^ @string.special.path
for ((i = 0; i < 10; i++)); do a; done
^^^ @keyword.control.repeat
      ^ @variable
        ^ @operator
          ^ @constant.numeric.integer
             ^ @variable
               ^ @operator
                 ^^ @constant.numeric.integer
                     ^ @variable
                      ^^ @operator
                            ^^ @keyword.control.repeat
                               ^ @function
                                  ^^^^ @keyword.control.repeat
((a = b ? 0x1f : 10#$c, d <<= 2))
  ^ @variable
    ^ @operator
      ^ @variable
        ^ @operator
          ^^^^ @constant.numeric.integer
               ^ @operator
                 ^^^ @constant.numeric.integer
                     ^ @variable
                      ^ @operator
                        ^ @variable
                          ^^^ @operator
                              ^ @constant.numeric.integer
((a) | b) || ! c
  ^ @function
     ^ @operator
       ^ @function
          ^^ @operator
             ^ @operator
               ^ @function
time a | b &
^^^^ @function.builtin
     ^ @function
       ^ @operator
         ^ @function
a=$((0x$(b) + ${c}0)) d=$[e + 1] f=`g "$h"`
^ @variable
 ^ @operator
     ^^ @constant.numeric.integer
         ^ @function
            ^ @operator
                ^ @variable
                  ^ @constant.numeric.integer
                      ^ @variable
                       ^ @operator
                          ^ @variable
                            ^ @operator
                              ^ @constant.numeric.integer
                                 ^ @variable
                                  ^ @operator
                                    ^ @function
                                      ^ @string
                                        ^ @variable
                                         ^ @string
export A B=c -x "$d"
^^^^^^ @keyword.storage.modifier
       ^ @constant
         ^ @constant
          ^ @operator
           ^ @string
             ^^ @variable.parameter
                ^ @string
                  ^ @variable
                   ^ @string
unset A a[1]
^^^^^ @keyword
      ^ @constant
        ^^^^ @variable.parameter
function a-b { c; } 2> /dev/null
^^^^^^^^ @keyword.function
         ^^^ @function
               ^ @function
                    ^^ @operator
                       ^^^^^^^^^ @string.special.path
cat <<EOF | sed 's/a/b/' && c
^^^ @function
    ^^ @operator
      ^^^ @label
          ^ @operator
            ^^^ @function
                ^^^^^^^^ @string
                         ^^ @operator
                            ^ @function
a $b \$c ${d} $
^^ @string
   ^ @variable
     ^^^^ @string
           ^ @variable
              ^ @string
EOF
^^^ @label
cat <<-'E' > a
^^^ @function
    ^^^ @operator
       ^^^ @label
           ^ @operator
             ^ @string.special.path
	b $c
 ^^^^ @string
	E
 ^ @label
trap - EXIT; e "$" a$ $"b"
^^^^ @function.builtin
     ^ @variable.parameter
       ^^^^ @variable.parameter
             ^ @function
               ^^^ @string
                   ^^ @variable.parameter
                      ^^^^ @string
