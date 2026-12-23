(define (b c)
  (match c
    [1 2]
    [3
     4])
  (for/list ([d c])
    d))
