(require
  a
  b)
(provide c
         d)
(define (e f)
  (for/fold ([a b]
             [c d])
            ([e f]
             [g h])
    i)
  (cond [a
         b]
        [c d])
  (syntax-parse a
    #:literals (b)
    [c d])
  (with-output-to-string
    f)
  (f
   a
   b))
