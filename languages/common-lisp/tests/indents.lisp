(defun b (c d)
  "doc"
  (let ((e 1)
        (f 2))
    (when e
      f))
  (h c
     d))

(defclass a ()
  ((b :initarg :b
      :accessor c)))
