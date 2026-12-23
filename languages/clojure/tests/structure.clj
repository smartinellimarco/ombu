; a
^^^ @comment.around
^^^ @comment.inside
(defn b [c d]
^ @definition.function +1
^ @fold +1
^ @function.around +1
 ^^^^ @entry.around
 ^^^^ @entry.inside
      ^ @entry.around
      ^ @entry.inside
      ^ @name
        ^ @function.inside +1
        ^^^^^ @entry.around
        ^^^^^ @entry.inside
        ^^^^^ @parameter.around
         ^ @entry.around
         ^ @entry.inside
         ^^^ @parameter.inside
           ^ @entry.around
           ^ @entry.inside
  (e c [1 2]))
  ^^^^^^^^^^^ @entry.around
  ^^^^^^^^^^^ @entry.inside
   ^ @entry.around
   ^ @entry.inside
     ^ @entry.around
     ^ @entry.inside
       ^^^^^ @entry.around
       ^^^^^ @entry.inside
       ^^^^^ @parameter.around
        ^ @entry.around
        ^ @entry.inside
        ^^^ @parameter.inside
          ^ @entry.around
          ^ @entry.inside

(defrecord F [g])
^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^ @definition.struct
 ^^^^^^^^^ @entry.around
 ^^^^^^^^^ @entry.inside
           ^ @entry.around
           ^ @entry.inside
           ^ @name
             ^^^ @class.inside
             ^^^ @entry.around
             ^^^ @entry.inside
             ^^^ @parameter.around
              ^ @entry.around
              ^ @entry.inside
              ^ @parameter.inside

(deftest h
^ @fold +1
^ @test.around +1
 ^^^^^^^ @entry.around
 ^^^^^^^ @entry.inside
         ^ @entry.around
         ^ @entry.inside
  (is (= 1 {:a 1})))
  ^^^^^^^^^^^^^^^^^ @entry.around
  ^^^^^^^^^^^^^^^^^ @entry.inside
  ^^^^^^^^^^^^^^^^^ @test.inside
   ^^ @entry.around
   ^^ @entry.inside
      ^^^^^^^^^^^^ @entry.around
      ^^^^^^^^^^^^ @entry.inside
       ^ @entry.around
       ^ @entry.inside
         ^ @entry.around
         ^ @entry.inside
           ^^^^^^ @entry.around
           ^^^^^^ @entry.inside
            ^^ @entry.around
            ^^ @entry.inside
               ^ @entry.around
               ^ @entry.inside
