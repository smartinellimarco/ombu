(* a *)
^^^^^^^ @comment.block
structure M :> SIG = struct
^^^^^^^^^ @keyword.storage.type
          ^ @namespace
               ^^^ @namespace
                     ^^^^^^ @keyword
  datatype 'a t = Foo of int | Bar
  ^^^^^^^^ @keyword.storage.type
           ^^ @type.parameter
              ^ @type
                  ^^^ @type.enum.variant
                      ^^ @keyword
                         ^^^ @type.builtin
                             ^ @operator
  fun run x (y, z) = go x + 1
  ^^^ @keyword.function
      ^^^ @function
          ^ @variable.parameter
             ^ @variable
                     ^^ @function
                        ^ @variable.parameter
                          ^ @operator
                            ^ @constant.numeric.integer
    | run _ _ = #name y
          ^ @variable.builtin
                ^ @operator
                 ^^^^ @variable.other.member
  val h = fn q => q andalso true
  ^^^ @keyword.storage.type
          ^^ @keyword.function
             ^ @variable
               ^^ @operator
                  ^ @variable
                    ^^^^^^^ @keyword.operator
                            ^^^^ @constant.builtin.boolean
  val v = if a then "a" else #"c"
          ^^ @keyword.control.conditional
               ^^^^ @keyword.control.conditional
                    ^^^ @string
                        ^^^^ @keyword.control.conditional
                             ^^^^ @constant.character
  val w = case v of Foo n => M.f n | _ => nil
          ^^^^ @keyword.control.conditional
                 ^^ @keyword.control.conditional
                    ^^^ @type.enum.variant
                        ^ @variable
                             ^ @namespace
                               ^ @function
                                          ^^^ @constant.builtin
  exception Bad
  ^^^^^^^^^ @keyword.storage.type
            ^^^ @type.enum.variant
  val z = (raise Bad) handle Bad => 2.5
           ^^^^^ @keyword.control.exception
                      ^^^^^^ @keyword.control.exception
                                    ^^^ @constant.numeric.float
end
^^^ @keyword
