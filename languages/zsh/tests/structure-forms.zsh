a() b
^ @name
^^^^^ @definition.function
^^^^^ @function.around
    ^ @function.inside
function c { d }
^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^ @function.around
         ^ @name
           ^^^^^ @function.inside
() { e }
^^^^^^^^ @function.around
   ^^^^^ @function.inside
foreach f (g h)
^ @fold +2
  i $f
    ^^ @parameter.around
    ^^ @parameter.inside
end
repeat 3 { j }
case $k {
^ @fold +2
  l) m ;;
}
n=(
  ^ @fold +2
  [o]=p
  ^^^^^ @entry.around
  ^^^^^ @entry.inside
)
