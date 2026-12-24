# TODO
^^^^^^ @comment
awk '{ print $1 }' f
^^^^^ @csh
     ^^^^^^^^^^^^ @awk
                 ^^^ @csh
awk -F ',' '{ print $2 }' f
^^^^^^^^^^^^ @csh
            ^^^^^^^^^^^^ @awk
                        ^^^ @csh
python3 -c 'import os'
^^^^^^^^^^^^ @csh
            ^^^^^^^^^ @python
                     ^ @csh
alias ll 'ls -l | sort'
^^^^^^^^^^^^^^^^^^^^^^^ @csh
alias gg "set x = $y"
^^^^^^^^^^^^^^^^^^^^^ @csh
eval 'set a = 1'
^^^^^^^^^^^^^^^^ @csh
printf '%-5s' a
^^^^^^^^ @csh
        ^^^^ @printf
            ^^^ @csh
psql << SQL
^^^^^^^^^^^ @csh
select $x
^^^^^^^ @sql
       ^^ @csh
SQL
^^^ @csh
