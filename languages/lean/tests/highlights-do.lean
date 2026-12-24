def main (args : List String) : IO UInt32 := do
^^^ @keyword.function
    ^^^^ @function
          ^^^^ @variable.parameter
                 ^^^^ @type.builtin
                      ^^^^^^ @type.builtin
                                ^^ @type.builtin
                                   ^^^^^^ @type.builtin
                                          ^^ @operator
                                             ^^ @keyword
  let mut n := 0
  ^^^ @keyword.storage.type
      ^^^ @keyword.storage.modifier
          ^ @variable
            ^^ @operator
               ^ @constant.numeric.integer
  let some a := args.head? | return 1
  ^^^ @keyword.storage.type
      ^^^^ @type.enum.variant
           ^ @variable
             ^^ @operator
                ^^^^^^^^^^ @variable
                             ^^^^^^ @keyword.control.return
                                    ^ @constant.numeric.integer
  for arg in args, i in [0:10] do
  ^^^ @keyword.control.repeat
      ^^^ @variable
          ^^ @keyword.control.repeat
             ^^^^ @variable.parameter
                   ^ @variable
                     ^^ @keyword.control.repeat
                         ^ @constant.numeric.integer
                           ^^ @constant.numeric.integer
                               ^^ @keyword.control.repeat
    if arg.isEmpty then continue
    ^^ @keyword.control.conditional
       ^^^^^^^^^^^ @variable
                   ^^^^ @keyword.control.conditional
                        ^^^^^^^^ @keyword.control.repeat
    n := n + arg.length
    ^ @variable
      ^^ @operator
         ^ @variable
           ^ @operator
             ^^^^^^^^^^ @variable
  while n > 0 do
  ^^^^^ @keyword.control.repeat
        ^ @variable
          ^ @operator
            ^ @constant.numeric.integer
              ^^ @keyword.control.repeat
    n := n - 1
    ^ @variable
      ^^ @operator
         ^ @variable
           ^ @operator
             ^ @constant.numeric.integer
  repeat
  ^^^^^^ @keyword.control.repeat
    break
    ^^^^^ @keyword.control.repeat
  unless n == 0 do throw <| IO.userError s!"left {n + 1}\n"
  ^^^^^^ @keyword.control.conditional
         ^ @variable
           ^^ @operator
              ^ @constant.numeric.integer
                ^^ @keyword.control.conditional
                   ^^^^^ @keyword.control.exception
                         ^^ @operator
                            ^^^^^^^^^^^^ @function
                                         ^^^^^^^^ @string
                                                  ^ @variable
                                                    ^ @operator
                                                      ^ @constant.numeric.integer
                                                        ^^ @constant.character.escape
                                                          ^ @string
  let go (x : Nat) := x + n
  ^^^ @keyword.storage.type
      ^^ @function
          ^ @variable.parameter
              ^^^ @type.builtin
                   ^^ @operator
                      ^ @variable.parameter
                        ^ @operator
                          ^ @variable
  let line ← (← IO.getStdin).getLine
  ^^^ @keyword.storage.type
      ^^^^ @variable
           ^ @operator
              ^ @operator
                ^^^^^^^^^^^ @variable
                             ^^^^^^^ @variable.other.member
  try
  ^^^ @keyword.control.exception
    IO.println (go 1)
    ^^^^^^^^^^ @function
                ^^ @function
                   ^ @constant.numeric.integer
  catch e =>
  ^^^^^ @keyword.control.exception
        ^ @variable
          ^^ @operator
    throwError "it failed: {e}"
    ^^^^^^^^^^ @keyword.control.exception
               ^^^^^^^^^^^^ @string
                            ^ @variable
                              ^ @string
  finally
  ^^^^^^^ @keyword.control.exception
    pure ()
    ^^^^ @function.builtin
  let xs := args.map (·.length) |>.filter fun x => x > 1
  ^^^ @keyword.storage.type
      ^^ @variable
         ^^ @operator
            ^^^^^^^^ @function
                      ^ @variable.builtin
                        ^^^^^^ @variable.other.member
                                ^^ @operator
                                  ^^^^^^^ @function.method
                                          ^^^ @keyword.function
                                              ^ @variable.parameter
                                                ^^ @operator
                                                   ^ @variable.parameter
                                                     ^ @operator
                                                       ^ @constant.numeric.integer
  match xs[0]?, n with
  ^^^^^ @keyword.control.conditional
        ^^ @variable
           ^ @constant.numeric.integer
                ^ @variable
                  ^^^^ @keyword.control.conditional
  | some v, _ => return .ofNat v
    ^^^^ @type.enum.variant
         ^ @variable
            ^ @variable.builtin
              ^^ @operator
                 ^^^^^^ @keyword.control.return
                        ^^^^^^ @function
                               ^ @variable
  | none, 0 => return if true then 1 else 2
    ^^^^ @type.enum.variant
          ^ @constant.numeric.integer
            ^^ @operator
               ^^^^^^ @keyword.control.return
                      ^^ @keyword.control.conditional
                         ^^^^ @constant.builtin.boolean
                              ^^^^ @keyword.control.conditional
                                   ^ @constant.numeric.integer
                                     ^^^^ @keyword.control.conditional
                                          ^ @constant.numeric.integer
  | _, m + 1 => dbg_trace "m"; pure default
    ^ @variable.builtin
       ^ @variable
         ^ @operator
           ^ @constant.numeric.integer
             ^^ @operator
                ^^^^^^^^^ @function.builtin
                          ^^^ @string
                               ^^^^ @function.builtin
                                    ^^^^^^^ @function.builtin
