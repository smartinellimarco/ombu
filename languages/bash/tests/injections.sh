# TODO
^^^^^^ @comment
awk '{ print $1 }' f
^^^^^ @bash
     ^^^^^^^^^^^^ @awk
                 ^^^ @bash
jq '.a' f.json
^^^^ @bash
    ^^ @jq
      ^^^^^^^^ @bash
python3 -c 'import os'
^^^^^^^^^^^^ @bash
            ^^^^^^^^^ @python
                     ^ @bash
alias ll='ls -l'
^^^^^^^^^^^^^^^^ @bash
psql <<SQL
^^^^^^^^^^ @bash
select 1
^^^^^^^^ @sql
SQL
^^^ @bash
trap 'rm x' EXIT
^^^^^^^^^^^^^^^^ @bash
printf '%-5s' a
^^^^^^^^ @bash
        ^^^^ @printf
            ^^^ @bash
printf -v b "%d" 1
^^^^^^^^^^^^^ @bash
             ^^ @printf
               ^^^ @bash
