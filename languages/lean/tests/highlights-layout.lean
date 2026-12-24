theorem a : |x + (|y|)| = |x| := by
^^^^^^^ @keyword.function
        ^ @function
             ^ @variable
               ^ @operator
                   ^ @variable
                        ^ @operator
                           ^ @variable
                              ^^ @operator
                                 ^^ @keyword
  calc |x| = |y| := foo
  ^^^^ @keyword
        ^ @variable
           ^ @operator
              ^ @variable
                 ^^ @operator
                    ^^^ @variable
  _ ≤ n ! * m := by simp
  ^ @variable.builtin
    ^ @operator
      ^ @variable
        ^ @operator
          ^ @operator
            ^ @variable
              ^^ @operator
                 ^^ @keyword
                    ^^^^ @function.builtin
  _ = ⨁ f := rfl
  ^ @variable.builtin
    ^ @operator
      ^ @operator
        ^ @variable
          ^^ @operator
             ^^^ @variable
  cases h with
  ^^^^^ @function.builtin
        ^ @variable
          ^^^^ @keyword
  -- a comment
  ^^^^^^^^^^^^ @comment.line
  | inl a | inr a => exact a
    ^^^ @type.enum.variant
        ^ @variable
            ^^^ @type.enum.variant
                ^ @variable
                  ^^ @operator
                     ^^^^^ @function.builtin
                           ^ @variable
def b := foo (let x := 1
^^^ @keyword.function
    ^ @function
      ^^ @operator
         ^^^ @function
              ^^^ @keyword.storage.type
                  ^ @variable
                    ^^ @operator
                       ^ @constant.numeric.integer
  x) fun
  ^ @variable
     ^^^ @keyword.function
  | 0, y => y
    ^ @constant.numeric.integer
       ^ @variable
         ^^ @operator
            ^ @variable
  | _, _ => 1
    ^ @variable.builtin
       ^ @variable.builtin
         ^^ @operator
            ^ @constant.numeric.integer
def c := do
^^^ @keyword.function
    ^ @function
      ^^ @operator
         ^^ @keyword
  let z ← if p then q
  ^^^ @keyword.storage.type
      ^ @variable
        ^ @operator
          ^^ @keyword.control.conditional
             ^ @variable
               ^^^^ @keyword.control.conditional
                    ^ @variable
    else r
    ^^^^ @keyword.control.conditional
         ^ @variable
  if let some x := z then
  ^^ @keyword.control.conditional
     ^^^ @keyword.storage.type
         ^^^^ @type.enum.variant
              ^ @variable
                ^^ @operator
                   ^ @variable
                     ^^^^ @keyword.control.conditional
    throwError
    ^^^^^^^^^^ @keyword.control.exception
"at the first column {x}"
^^^^^^^^^^^^^^^^^^^^^ @string
                      ^ @variable
                        ^ @string
  for x in xs do f x; g x
  ^^^ @keyword.control.repeat
      ^ @variable
        ^^ @keyword.control.repeat
           ^^ @variable
              ^^ @keyword.control.repeat
                 ^ @function
                   ^ @variable
                      ^ @function
                        ^ @variable
  return { a with b := 1
  ^^^^^^ @keyword.control.return
           ^ @variable
             ^^^^ @keyword
                  ^ @variable.other.member
                    ^^ @operator
                       ^ @constant.numeric.integer
                  c := 2 }
                  ^ @variable.other.member
                    ^^ @operator
                       ^ @constant.numeric.integer
def d := x where
^^^ @keyword.function
    ^ @function
      ^^ @operator
         ^ @variable
           ^^^^^ @keyword
  x y := y
  ^ @function
    ^ @variable.parameter
      ^^ @operator
         ^ @variable.parameter
  /-- doc -/
  ^^^^^^^^^^ @comment.block.documentation
  w := 2
  ^ @function
    ^^ @operator
       ^ @constant.numeric.integer
example := by
^^^^^^^ @keyword.function
        ^^ @operator
           ^^ @keyword
  · intro
    ^^^^^ @function.builtin
    | .a => skip
      ^^ @type.enum.variant
         ^^ @operator
            ^^^^ @function.builtin
  first | done | skip
  ^^^^^ @function.builtin
          ^^^^ @function.builtin
                 ^^^^ @function.builtin
  (constructor; · simp) <;> rfl
   ^^^^^^^^^^^ @function.builtin
                  ^^^^ @function.builtin
                        ^^^ @operator
                            ^^^ @function.builtin
example : a.b⁻¹ = a.1.2 ∧ xs[i]! = ‹Nat› := ⟨_, by assumption⟩
^^^^^^^ @keyword.function
          ^^^ @variable
             ^^ @operator
                ^ @operator
                  ^ @variable
                    ^ @variable.other.member
                      ^ @variable.other.member
                        ^ @operator
                          ^^ @variable
                             ^ @variable
                               ^ @operator
                                 ^ @operator
                                    ^^^ @type.builtin
                                         ^^ @operator
                                             ^ @variable.builtin
                                                ^^ @keyword
                                                   ^^^^^^^^^^ @function.builtin
macro "m" : tactic => `(tactic| (intro $[$a:ident]*; exact $(b)))
^^^^^ @keyword.directive
      ^^^ @string
            ^^^^^^ @type
                   ^^ @operator
                                 ^^^^^ @function.builtin
                                         ^^^^^^^^ @variable.parameter
                                                     ^^^^^ @function.builtin
                                                             ^ @variable
