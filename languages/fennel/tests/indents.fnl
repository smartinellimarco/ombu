(fn b [c d]
  "doc"
  (let [e 1
        f 2]
    (when e
      f))
  (if c
      d
      e)
  (h c
     d)
  (each [_ i (ipairs c)]
    (print i))
  {:a 1
   :b 2})
(for [i 1
      (length a)]
  (do
    (b i))
  (do (c)
      (d i)))
