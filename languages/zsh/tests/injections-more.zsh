alias a="b \$c"
^^^^^^^^^^^^^^^ @zsh
trap "a $b" EXIT
^^^^^^^^^^^^^^^^ @zsh
eval "a \"b\""
^^^^^^^^^^^^^^ @zsh
[[ $a =~ ^b+$ ]]
^^^^^^^^^ @zsh
         ^^^^ @regex
              ^^ @zsh
awk '{ print $1 }' <<< $b
^^^^^ @zsh
     ^^^^^^^^^^^^ @awk
                 ^^^^^^^^ @zsh
print -- $(perl -e 'print 1')
^^^^^^^^^^^^^^^^^^^^ @zsh
                    ^^^^^^^ @perl
                           ^^ @zsh
