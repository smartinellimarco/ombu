local record A
^ @class.around +2
^ @definition.struct +2
^ @fold +2
             ^ @name
  b: number
  ^ @class.inside +1
end
local function c(d: A, e: number)
^ @definition.function +2
^ @fold +2
^ @function.around +2
               ^ @name
                 ^^^^ @parameter.inside
                 ^^^^^ @parameter.around
                       ^^^^^^^^^ @parameter.around
                       ^^^^^^^^^ @parameter.inside
  return {f = 1, 2}
  ^ @function.inside +1
          ^^^^^ @entry.around
              ^ @entry.inside
                 ^ @entry.around
                 ^ @entry.inside
end
