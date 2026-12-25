awk -F '|' '{ print $1 }' a
^^^^^^^^^^^^ @bash
            ^^^^^^^^^^^^ @awk
                        ^^^ @bash
jq -e '.a' "$b/c.json"
^^^^^^^ @bash
       ^^ @jq
         ^^^^^^^^^^^^^ @bash
jq --arg a "$b" '.c == $a' "d e"
^^^^^^^^^^^^^^^^^ @bash
                 ^^^^^^^^ @jq
                         ^^^^^^^ @bash
jq ".a[$b]"
^^^^^^^^^^^ @bash
[[ $a =~ ^b+$ ]]
^^^^^^^^^ @bash
         ^^^^ @regex
              ^^ @bash
c=${a#*/}
^^^^^^^^^ @bash
printf -v a "%q" b
^^^^^^^^^^^^^ @bash
             ^^ @printf
               ^^^ @bash
cat <<SQL
^^^^^^^^^ @bash
select 1
^^^^^^^^ @sql
SQL
^^^ @bash
alias a="awk '\$4==\"Z\"' b"
^^^^^^^^^^^^^^ @bash
               ^^^^ @awk
                    ^^ @awk
                       ^ @awk
                        ^^^^ @bash
