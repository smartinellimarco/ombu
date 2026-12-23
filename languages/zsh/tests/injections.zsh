# TODO: one
^^^^^^^^^^^ @comment
awk '{ print $1 }' a
^^^^^ @zsh
     ^^^^^^^^^^^^ @awk
                 ^^^ @zsh
alias ll='ls -l'
^^^^^^^^^^^^^^^^ @zsh
eval 'echo a'
^^^^^^^^^^^^^ @zsh
python3 -c 'print(1)'
^^^^^^^^^^^^ @zsh
            ^^^^^^^^ @python
                    ^ @zsh
cat <<SQL
^^^^^^^^^ @zsh
select 1
^^^^^^^^ @sql
SQL
^^^ @zsh
