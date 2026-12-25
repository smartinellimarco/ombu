(each [k [a b] (pairs t)] (f a))
(each [(i n) (ipairs y)] (g))
(let [[a & c &as t] u] v)
`(let ,a ,b)
`(fn ,n [x] y)
 ^^^^^^^^^^^^^ @definition.function
 ^^^^^^^^^^^^^ @function.around
     ^^ @name
         ^ @parameter.around
         ^ @parameter.inside
            ^ @function.inside
`(fn ,a ,...)
 ^^^^^^^^^^^^ @definition.function
     ^^ @name
(match x (where (= y.z) w) 1 (t ? t.n) 2)
         ^^^^^^^^^^^^^^^^^^^ @entry.around
                           ^ @entry.inside
                             ^^^^^^^^^^^ @entry.around
                                       ^ @entry.inside
(import-macros a :b {:c d} :e)
(fn [{1 q}] [q 1])
^^^^^^^^^^^^^^^^^^ @function.around
     ^^^^^ @parameter.around
     ^^^^^ @parameter.inside
            ^^^^^ @function.inside
             ^ @entry.around
             ^ @entry.inside
               ^ @entry.around
               ^ @entry.inside
(for [i 1 3 &until x] y)
