import pf.Stdout
^ @fold +1
import pf.File
## a
^ @comment.around +1
^ @fold +1
^^^^ @comment.inside
  ^ @fold +1
## b
^^^^ @comment.inside
A := [B, C].{
^ @name
^ @class.around +2
^ @definition.type +2
           ^ @fold +2
	d = |e| e
 ^ @name
 ^^^^^^^^^ @class.inside
 ^^^^^^^^^ @definition.method
 ^^^^^^^^^ @function.around
     ^^^^^ @function.around
      ^ @parameter.around
      ^ @parameter.inside
         ^ @function.inside
}
F : { g : Str, h : U8 }
^ @name
^^^^^^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^^^^^^ @definition.type
    ^^^^^^^^^^^^^^^^^^^ @class.inside
      ^^^^^^^^ @entry.around
          ^^^ @entry.inside
               ^^^^^^ @entry.around
                   ^^ @entry.inside
I :: Str
^ @name
^^^^^^^^ @class.around
^^^^^^^^ @definition.type
     ^^^ @class.inside
j : Str, U8 -> U8
    ^^^ @parameter.around
    ^^^ @parameter.inside
         ^^ @parameter.around
         ^^ @parameter.inside
# k
^^^ @comment.around
^^^ @comment.inside
j = |l, m| {
^ @name
^ @definition.function +3
^ @function.around +3
    ^ @function.around +3
     ^ @parameter.inside
     ^^ @parameter.around
        ^ @parameter.around
        ^ @parameter.inside
           ^ @fold +3
           ^ @function.inside +3
	n = [1, 2]
      ^ @entry.inside
      ^^ @entry.around
         ^ @entry.around
         ^ @entry.inside
	o({ p: 1, q: 2 }, |r| r)
   ^^^^^^^^^^^^^^ @parameter.inside
   ^^^^^^^^^^^^^^^ @parameter.around
     ^^^^^ @entry.around
        ^ @entry.inside
           ^^^^ @entry.around
              ^ @entry.inside
                   ^^^^^ @function.around
                   ^^^^^ @parameter.around
                   ^^^^^ @parameter.inside
                    ^ @parameter.around
                    ^ @parameter.inside
                       ^ @function.inside
}
s = 3
^ @name
^^^^^ @definition.constant
expect s == 3
^^^^^^^^^^^^^ @test.around
       ^^^^^^ @test.inside
