;; a
^^^^ @comment.around
^^^^ @comment.inside
(module
^ @class.around +5
^ @fold +5
  (func $b (param $c i32)
  ^ @class.inside +3
  ^ @definition.function +3
  ^ @fold +3
  ^ @function.around +3
        ^^ @name
           ^^^^^^^^^^^^^^ @parameter.around
           ^^^^^^^^^^^^^^ @parameter.inside
    local.get $c
    ^ @function.inside +1
    drop
  )
)
