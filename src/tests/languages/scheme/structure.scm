; a
^^^ @comment.around
^^^ @comment.inside
(define (b c d)
^ @definition.function +1
^ @fold +1
^ @function.around +1
 ^^^^^^ @entry.around
 ^^^^^^ @entry.inside
        ^^^^^^^ @entry.around
        ^^^^^^^ @entry.inside
         ^ @entry.around
         ^ @entry.inside
         ^ @name
           ^ @entry.around
           ^ @entry.inside
           ^ @parameter.around
           ^ @parameter.inside
             ^ @entry.around
             ^ @entry.inside
             ^ @parameter.around
             ^ @parameter.inside
  (e c d))
  ^^^^^^^ @entry.around
  ^^^^^^^ @entry.inside
  ^^^^^^^ @function.inside
   ^ @entry.around
   ^ @entry.inside
     ^ @entry.around
     ^ @entry.inside
       ^ @entry.around
       ^ @entry.inside

(define f 1)
^^^^^^^^^^^^ @definition.constant
 ^^^^^^ @entry.around
 ^^^^^^ @entry.inside
        ^ @entry.around
        ^ @entry.inside
        ^ @name
          ^ @entry.around
          ^ @entry.inside
