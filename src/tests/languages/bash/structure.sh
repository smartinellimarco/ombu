# one
^ @comment.around +1
^ @fold +1
^^^^^ @comment.inside
# two
^^^^^ @comment.inside
build() {
^ @definition.function +9
^ @fold +9
^ @function.around +9
^^^^^ @name
        ^ @function.inside +9
  if [ -f a ]; then
  ^ @fold +7
    ls a b
       ^ @parameter.around
       ^ @parameter.inside
         ^ @parameter.around
         ^ @parameter.inside
  else
  ^ @fold +5
    list=(
         ^ @fold +3
      a
      ^ @entry.around
      ^ @entry.inside
      b
      ^ @entry.around
      ^ @entry.inside
    )
  fi
}
cat <<EOF
    ^ @fold +2
text
EOF
