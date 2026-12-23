:: a
^^^^ @comment.around
^^^^ @comment.inside
set B=c
^^^^^^^ @definition.constant
^^^^^^^ @entry.around
    ^ @name
      ^ @entry.inside
:d
^^ @definition.function
^^ @name
if "%B%"=="c" (
              ^ @fold +2
  echo e f
       ^ @parameter.around
       ^ @parameter.inside
         ^ @parameter.around
         ^ @parameter.inside
)
