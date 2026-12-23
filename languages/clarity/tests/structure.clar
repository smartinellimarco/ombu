;; a
^^^^ @comment.around
^^^^ @comment.inside
(define-constant b { c: 1, d: 2 })
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.constant
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @entry.around
                 ^ @name
                   ^^^^^^^^^^^^^^ @entry.inside
(define-private (e (f uint) (g uint))
^ @definition.function +1
^ @fold +1
^ @function.around +1
                 ^ @name
                   ^^^^^^^^ @parameter.around
                   ^^^^^^^^ @parameter.inside
                            ^^^^^^^^ @parameter.around
                            ^^^^^^^^ @parameter.inside
  (h f g))
  ^^^^^^^ @function.inside
