$( a $)
^^^^^^^ @comment.around
^^^^^^^ @comment.inside
${
^ @class.around +2
^ @fold +2
  b $a |- c $.
  ^ @name
  ^^^^^^^^^^^^ @class.inside
  ^^^^^^^^^^^^ @definition.function
  ^^^^^^^^^^^^ @function.around
$}
d $p |- e $= f g $.
^ @name
^^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^^ @function.around
             ^^^ @function.inside
