(fn b [c d]
  ; below
  "doc"
  (let [e 1 ; after
        f 2]
    (when e
      ; below
      f))
  (if c ; after
      d
      e)
  (h c
     ; below
     d)
  (each [_ i (ipairs c)] ; after
    (print i))
  {:a 1
   ; below
   :b 2})
