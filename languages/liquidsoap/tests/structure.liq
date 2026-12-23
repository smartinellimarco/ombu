# a
^ @comment.around +1
^ @comment.inside +1
^ @fold +1
# b
def c(~d=1, e) =
^ @definition.function +2
^ @fold +2
^ @function.around +2
    ^ @name
      ^^^^ @parameter.inside
      ^^^^^ @parameter.around
            ^ @parameter.around
            ^ @parameter.inside
  f(d, e)
  ^^^^^^^ @function.inside
    ^ @parameter.inside
    ^^ @parameter.around
       ^ @parameter.around
       ^ @parameter.inside
end
g = [1, 2]
^ @name
^^^^^^^^^^ @definition.variable
     ^ @entry.inside
     ^^ @entry.around
        ^ @entry.around
        ^ @entry.inside
def h.i() =
^ @definition.function +2
^ @fold +2
^ @function.around +2
    ^^^ @name
  {j = 1, k = 2}
  ^^^^^^^^^^^^^^ @function.inside
   ^^^^^^ @entry.around
       ^ @entry.inside
          ^^^^^ @entry.around
              ^ @entry.inside
end
let l = {m()}
^^^^^^^^^^^^^ @definition.variable
    ^ @name
        ^^^^^ @function.around
         ^^^ @function.inside
n = fun (o) -> o
^ @name
^^^^^^^^^^^^^^^^ @definition.variable
    ^^^^^^^^^^^^ @function.around
         ^ @parameter.around
         ^ @parameter.inside
               ^ @function.inside
if g then
^ @fold +2
  p.q(1)
      ^ @parameter.around
      ^ @parameter.inside
end
def r =
^ @definition.variable +2
^ @fold +2
    ^ @name
  1
end
