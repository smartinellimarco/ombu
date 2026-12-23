(define-syntax a
  (syntax-rules ()
    ((_ b)
     (c b))))

(define (d e)
  (cond ((f e)
         (g e))
        (else
         (h e)))
  (i
   e
   1))
