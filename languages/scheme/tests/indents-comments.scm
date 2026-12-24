(define-syntax a
  ; below
  (syntax-rules () ; after
    ((_ b)
     ; below
     (c b))))

(define (d e) ; after
  (cond ((f e)
         ; below
         (g e))
        (else ; after
         (h e)))
  (i
   ; below
   e
   1))
