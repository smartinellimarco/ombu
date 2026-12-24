(define-trait a
  (
    (b (uint) (response bool uint))
    (c
      (
        uint
        principal
      )
      (response bool uint)
    )
  )
)

(define-public (d)
  (let
    (
      (e u1)
      (f u2)
    )
    (print e)
    (ok
      f
    )
  )
)
