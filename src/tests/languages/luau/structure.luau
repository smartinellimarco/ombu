-- a
^^^^ @comment.around
^^^^ @comment.inside
type B = { c: number }
^^^^^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^^^^^ @definition.type
     ^ @name
         ^^^^^^^^^^^^^ @class.inside
local function d(e, f)
^ @definition.function +2
^ @fold +2
^ @function.around +2
               ^ @name
                 ^ @parameter.inside
                 ^^ @parameter.around
                    ^ @parameter.around
                    ^ @parameter.inside
  return g(e, { h = 1, 2 })
  ^^^^^^^^^^^^^^^^^^^^^^^^^ @function.inside
           ^ @parameter.inside
           ^^ @parameter.around
              ^^^^^^^^^^^^ @parameter.around
              ^^^^^^^^^^^^ @parameter.inside
                ^^^^^ @entry.around
                    ^ @entry.inside
                       ^ @entry.around
                       ^ @entry.inside
end
