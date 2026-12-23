10 REM a
^^^^^^^^ @entry.around
   ^^^^^ @comment.around
   ^^^^^ @comment.inside
   ^^^^^ @entry.inside
20 LET B = 1
^^^^^^^^^^^^ @entry.around
   ^^^^^^^^^ @entry.inside
30 DATA 1, 2
^^^^^^^^^^^^ @entry.around
   ^^^^^^^^^ @entry.inside
        ^ @parameter.inside
        ^^ @parameter.around
           ^ @parameter.around
           ^ @parameter.inside
