(reify A
  (b [c]
    d)
  (#?(:clj e :cljs f) [g]
    h))
(letfn [(i [j]
          k)]
  (mt/with-temp! l
    ^:m {:n o
         :p q})
  ^:r [s
       t])
