theorem a (h : p ∧ q) (f : p → q) : q := by
^^^^^^^ @keyword.function
        ^ @function
           ^ @variable.parameter
               ^ @variable
                 ^ @operator
                   ^ @variable
                       ^ @variable.parameter
                           ^ @variable
                             ^ @operator
                               ^ @variable
                                    ^ @variable
                                      ^^ @operator
                                         ^^ @keyword
  intro x hx
  ^^^^^ @function.builtin
        ^ @variable
          ^^ @variable
  rintro ⟨y, hy⟩ (z | z)
  ^^^^^^ @function.builtin
          ^ @variable
             ^^ @variable
                  ^ @variable
                      ^ @variable
  simp only [ih, ← foo x, Nat.add_comm] at h hx ⊢
  ^^^^ @function.builtin
       ^^^^ @keyword
             ^^ @variable
                 ^ @operator
                   ^^^ @function
                       ^ @variable
                          ^^^^^^^^^^^^ @variable
                                        ^^ @keyword
                                           ^ @variable
                                             ^^ @variable
                                                ^ @operator
  rw [h, show 1 + 1 = 2 by rfl]; exact f h.1
  ^^ @function.builtin
      ^ @variable.parameter
         ^^^^ @keyword
              ^ @constant.numeric.integer
                ^ @operator
                  ^ @constant.numeric.integer
                    ^ @operator
                      ^ @constant.numeric.integer
                        ^^ @keyword
                           ^^^ @function.builtin
                                 ^^^^^ @function.builtin
                                       ^ @function
                                         ^ @variable.parameter
                                           ^ @variable.other.member
  cases h with
  ^^^^^ @function.builtin
        ^ @variable.parameter
          ^^^^ @keyword
  | intro l r => exact f l
    ^^^^^ @type.enum.variant
          ^ @variable
            ^ @variable
              ^^ @operator
                 ^^^^^ @function.builtin
                       ^ @function
                         ^ @variable
  | _ => done
    ^ @variable.builtin
      ^^ @operator
         ^^^^ @function.builtin
  induction n generalizing m with
  ^^^^^^^^^ @function.builtin
            ^ @variable
              ^^^^^^^^^^^^ @keyword
                           ^ @variable
                             ^^^^ @keyword
  | zero => rfl
    ^^^^ @type.enum.variant
         ^^ @operator
            ^^^ @function.builtin
  | succ n ih => omega
    ^^^^ @type.enum.variant
         ^ @variable
           ^^ @variable
              ^^ @operator
                 ^^^^^ @function.builtin
  have key : p := h.left
  ^^^^ @keyword
       ^^^ @variable
             ^ @variable
               ^^ @operator
                  ^^^^^^ @variable
  obtain ⟨w, hw⟩ := key
  ^^^^^^ @function.builtin
          ^ @variable
             ^^ @variable
                 ^^ @operator
                    ^^^ @variable
  refine ⟨?_, fun a => ?b⟩ <;> try simp
  ^^^^^^ @function.builtin
          ^^ @variable.builtin
              ^^^ @keyword.function
                  ^ @variable.parameter
                    ^^ @operator
                       ^^ @variable.builtin
                           ^^^ @operator
                               ^^^ @function.builtin
                                   ^^^^ @function.builtin
  case b => trivial
  ^^^^ @function.builtin
       ^ @variable
         ^^ @operator
            ^^^^^^^ @function.builtin
  all_goals skip
  ^^^^^^^^^ @function.builtin
            ^^^^ @function.builtin
  first
  ^^^^^ @function.builtin
    | assumption
      ^^^^^^^^^^ @function.builtin
    | exact absurd h (by decide)
      ^^^^^ @function.builtin
            ^^^^^^ @function
                   ^ @variable.parameter
                      ^^ @keyword
                         ^^^^^^ @function.builtin
  · calc a
    ^^^^ @keyword
         ^ @variable
      _ = b := by ring
      ^ @variable.builtin
        ^ @operator
          ^ @variable
            ^^ @operator
               ^^ @keyword
                  ^^^^ @function.builtin
      _ ≤ c := foo
      ^ @variable.builtin
        ^ @operator
          ^ @variable
            ^^ @operator
               ^^^ @variable
  · by_cases hp : p
    ^^^^^^^^ @function.builtin
             ^^ @variable
                  ^ @variable
  · sorry
    ^^^^^ @keyword.control.exception
