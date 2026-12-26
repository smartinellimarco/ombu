" a
^^^ @comment.around
^^^ @comment.inside
function Foo(a, b)
^ @definition.function +5
^ @fold +5
^ @function.around +5
         ^^^ @name
             ^ @parameter.inside
             ^^ @parameter.around
                ^ @parameter.around
                ^ @parameter.inside
  let b = [1, 2]
  ^ @function.inside +3
           ^ @entry.inside
           ^^ @entry.around
              ^ @entry.around
              ^ @entry.inside
  if a
  ^ @fold +2
    return 1
  endif
endfunction
command Foo call Foo(1, 2)
^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.macro
        ^^^ @name
