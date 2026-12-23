# one
^ @comment.around +1
^ @fold +1
^^^^^ @comment.inside
# two
^^^^^ @comment.inside
hello() {
^ @definition.function +2
^ @fold +2
^ @function.around +2
^^^^^ @name
        ^ @function.inside +2
  echo one
       ^^^ @parameter.around
       ^^^ @parameter.inside
}
function bye {
^ @definition.function +2
^ @fold +2
^ @function.around +2
         ^^^ @name
             ^ @function.inside +2
  names=(a b)
         ^ @entry.around
         ^ @entry.inside
           ^ @entry.around
           ^ @entry.inside
}
if true; then
^ @fold +4
  echo two
       ^^^ @parameter.around
       ^^^ @parameter.inside
else
^ @fold +1
  echo three
       ^^^^^ @parameter.around
       ^^^^^ @parameter.inside
fi
