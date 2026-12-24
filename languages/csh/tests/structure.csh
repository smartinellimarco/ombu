# one
^^^^^ @comment.around
^^^^^ @comment.inside
# two
^^^^^ @comment.around
^^^^^ @comment.inside
alias ll ls
^^^^^^^^^^^ @definition.function
      ^^ @name
if ($x) then
^ @fold +7
  set l = (a \
          ^ @fold +1
           ^ @entry.around
           ^ @entry.inside
    b)
    ^ @entry.around
    ^ @entry.inside
else if (y) then
^ @fold +1
  ls a b
     ^ @parameter.around
     ^ @parameter.inside
       ^ @parameter.around
       ^ @parameter.inside
else
^ @fold +1
  (cd x; ls)
      ^ @parameter.around
      ^ @parameter.inside
endif
while (1)
^ @fold +7
  foreach i ($l[1])
  ^ @fold +5
             ^^^^^ @entry.around
             ^^^^^ @entry.inside
    switch ($i)
    ^ @fold +3
      case a:
      ^ @fold +1
        break
    endsw
  end
end
usage:
^^^^^ @name
^^^^^^ @definition.function
cat << EOF
text
^ @fold +1
EOF
