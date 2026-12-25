(defun a (b)
  "What it does.
More of it."
  (handler-case
      (c b)
    (error (e)
              ^ 11 eof
      (d e)))
  (multiple-value-bind (f g)
      (h)
    (i f g))
  (bt:with-lock-held (j)
    (k))
  (when-let (l (m))
    (n l))
  (unwind-protect
      (o)
    (p))
  (loop
    (q)
    (r))
  (loop for s in b
        do (t s)))

(defgeneric u (v)
  (:method (w)
    (x w)))
