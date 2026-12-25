(defun a (b)
  "What it does.
More of it."
  (if (c b)
      ;; why
      (let ((d 1))
        (e d))
    (f)
    (g))
  (cond
   ((h) i)
   (t j))
  (if-let ((k (l)))
      (m k)
    (n))
  (condition-case err
      (o)
    (error
     (p err)))
  (unwind-protect
      (q)
    (r))
  (my-with-buffer s
    (t))
  (magit-define-prefix u ()
    "V."
    (w))
  (pcase-dolist (`(,x . ,y) z)
    (x y)))
