(define (a)
  (do ((i 0 (+ i 1)))
      ((= i 3) i)
    (b i))
  (receive (c d)
      (e)
    (f c d))
  (call-with-values
      (g)
    h)
  (match i
    ((j) k))
  "a
b"
  (l))
