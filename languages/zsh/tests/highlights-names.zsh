#!/usr/bin/env zsh
^^^^^^^^^^^^^^^^^^ @keyword.directive
emulate -L zsh
^^^^^^^ @function.builtin
        ^^ @variable.parameter
           ^^^ @variable.parameter
setopt extended_glob
^^^^^^ @function.builtin
       ^^^^^^^^^^^^^ @variable.parameter
autoload -Uz compinit && compinit
^^^^^^^^ @function.builtin
         ^^^ @variable.parameter
             ^^^^^^^^ @variable.parameter
                      ^^ @operator
                         ^^^^^^^^ @function.builtin
typeset -A colors
^^^^^^^ @keyword.storage.type
        ^^ @variable.parameter
           ^^^^^^ @variable.parameter
local -a names=(one two)
^^^^^ @keyword.storage.type
      ^^ @variable.parameter
         ^^^^^ @variable
              ^ @operator
                ^^^ @string
                    ^^^ @string
integer count=0
^^^^^^^ @keyword.storage.type
        ^^^^^ @variable
             ^ @operator
              ^ @constant.numeric.integer
export PATH=$HOME/bin:$PATH
^^^^^^ @keyword.storage.modifier
       ^^^^ @variable.builtin
           ^ @operator
             ^^^^ @variable.builtin
                 ^^^^^ @string
                       ^^^^ @variable.builtin
path+=(/opt/bin)
^^^^ @variable.builtin
    ^^ @operator
       ^^^^^^^^ @string
bindkey '^R' history
^^^^^^^ @function.builtin
        ^^^^ @string
             ^^^^^^^ @variable.parameter
zstyle ':completion:*' menu select
^^^^^^ @function.builtin
       ^^^^^^^^^^^^^^^ @string
                       ^^^^ @variable.parameter
                            ^^^^^^ @variable.parameter
for name in $names; do
^^^ @keyword.control.repeat
    ^^^^ @variable
         ^^ @keyword.control.repeat
             ^^^^^ @variable
                    ^^ @keyword.control.repeat
  print -r -- "${name:t} ${(U)name} ${#names} ${names[1]}"
  ^^^^^ @function.builtin
        ^^ @variable.parameter
           ^^ @variable.parameter
              ^ @string
                 ^^^^ @variable
                     ^^ @attribute
                           ^^^ @attribute
                              ^^^^ @variable
                                      ^ @attribute
                                       ^^^^^ @variable
                                                ^^^^^ @variable
                                                      ^ @constant.numeric.integer
                                                         ^ @string
done
^^^^ @keyword.control.repeat
foreach x (a b) echo $x; end
^^^^^^^ @keyword.control.repeat
        ^ @variable
                ^^^^ @function.builtin
                      ^ @variable
                         ^^^ @keyword.control.repeat
repeat 3 { echo hi }
^^^^^^ @keyword.control.repeat
       ^ @constant.numeric.integer
           ^^^^ @function.builtin
                ^^ @variable.parameter
{
  run
  ^^^ @function
} always {
  ^^^^^^ @keyword.control.exception
  rm -f $file(.N)
  ^^ @function
     ^^ @variable.parameter
         ^^^^ @variable
              ^^ @string.regexp
}
if [[ $name == (#i)a* && -f ~/.zshrc ]]; then
^^ @keyword.control.conditional
       ^^^^ @variable
            ^^ @operator
               ^^^^^^ @string.regexp
                      ^^ @operator
                         ^^ @operator
                            ^^^^^^^^ @string
                                         ^^^^ @keyword.control.conditional
  return 1
  ^^^^^^ @keyword.control.return
         ^ @constant.numeric.integer
elif (( count > 2 )); then
^^^^ @keyword.control.conditional
        ^^^^^ @variable
              ^ @operator
                ^ @constant.numeric.integer
                      ^^^^ @keyword.control.conditional
  count=$(( count + 1 ))
  ^^^^^ @variable
       ^ @operator
            ^^^^^ @variable
                  ^ @operator
                    ^ @constant.numeric.integer
fi
^^ @keyword.control.conditional
function hello() {
^^^^^^^^ @keyword.function
         ^^^^^ @function
  echo ${1:-you} $'a\n' | cat > out.txt &!
  ^^^^ @function.builtin
         ^ @variable.builtin
                 ^^^^^^ @string
                        ^ @operator
                          ^^^ @function
                              ^ @operator
                                ^^^^^^^ @string.special.path
}
case $x in
^^^^ @keyword.control.conditional
      ^ @variable
        ^^ @keyword.control.conditional
  a|b) echo ${x//a/b} ;;
  ^ @string.regexp
   ^ @operator
    ^ @string.regexp
       ^^^^ @function.builtin
              ^ @variable
                 ^ @string.regexp
                   ^ @string.regexp
  *) echo `date` ;|
  ^ @string.regexp
     ^^^^ @function.builtin
           ^^^^ @function
esac
^^^^ @keyword.control.conditional
while read -r line; do continue; done < <(ls)
^^^^^ @keyword.control.repeat
      ^^^^ @function.builtin
           ^^ @variable.parameter
              ^^^^ @variable.parameter
                    ^^ @keyword.control.repeat
                       ^^^^^^^^ @keyword.control.repeat
                                 ^^^^ @keyword.control.repeat
                                      ^ @operator
                                          ^^ @function
