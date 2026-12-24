(def a (b c)
  ; below
  (let ((d 1) ; after
        (e 2))
    (f d
       ; below
       e)
    (if b ; after
      (
       ; below
       g))))
