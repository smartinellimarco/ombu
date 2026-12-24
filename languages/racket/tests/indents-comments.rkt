(define (b c)
  ; below
  (match c ; after
    [1 2]
    [3
     ; below
     4])
  (for/list ([d c]) ; after
    d))
