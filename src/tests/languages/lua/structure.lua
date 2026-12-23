-- one
^ @comment.around +1
^^^^^^ @comment.inside
-- two
^^^^^^ @comment.inside
local M = { a = 1, 2 }
            ^^^^^ @entry.around
                ^ @entry.inside
                   ^ @entry.around
                   ^ @entry.inside

function M.add(a, b)
^ @definition.function +4
^ @fold +4
^ @function.around +4
           ^^^ @name
               ^ @parameter.inside
               ^^ @parameter.around
                  ^ @parameter.around
                  ^ @parameter.inside
  if a then
  ^ @fold +2
  ^ @function.inside +2
    return a + b
  end
end

local function f() end
^^^^^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^^^^^ @function.around
               ^ @name
local g = function(...) return { ... } end
      ^ @name
      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
                   ^^^ @parameter.around
                   ^^^ @parameter.inside
                        ^^^^^^^^^^^^^^ @function.inside
                                 ^^^ @entry.around
                                 ^^^ @entry.inside

function M:method()
^ @definition.function +4
^ @fold +4
^ @function.around +4
           ^^^^^^ @name
  for i = 1, 2 do
  ^ @fold +2
  ^ @function.inside +2
    f(i, { x = 1 })
      ^ @parameter.inside
      ^^ @parameter.around
         ^^^^^^^^^ @parameter.around
         ^^^^^^^^^ @parameter.inside
           ^^^^^ @entry.around
               ^ @entry.inside
  end
end
