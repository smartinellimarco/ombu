# TODO
  ^^^^ @comment
awk '{ print $1 }' f
       ^^^^^ @awk
jq '.a' f.json
     ^ @jq
python3 -c 'import os'
                   ^^ @python
alias ll='ls -l'
             ^^ @bash
psql <<SQL
select 1
       ^ @sql
SQL
trap 'rm x' EXIT
      ^^ @bash
