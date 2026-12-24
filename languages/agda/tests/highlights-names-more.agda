{- a {- b -} c -}
^^^^^^^^^^^^^^^^^ @comment.block
open import A as B using (module C; _d_) renaming (e to infixl 5 f)
^^^^ @keyword.control.import
     ^^^^^^ @keyword.control.import
            ^ @namespace
              ^^ @keyword.control.import
                 ^ @namespace
                   ^^^^^ @keyword.control.import
                          ^^^^^^ @keyword.control.import
                                 ^ @type
                                    ^^^ @variable
                                         ^^^^^^^^ @keyword.control.import
                                                   ^ @variable
                                                     ^^ @keyword.control.import
                                                        ^^^^^^ @keyword
                                                               ^ @constant.numeric.integer
                                                                 ^ @variable
variable
^^^^^^^^ @keyword
  {g} ⦃ h ⦄ : Set
   ^ @variable.other.member
        ^ @variable.other.member
              ^^^ @type.builtin
  .i @0 j : Prop₁
   ^ @variable.other.member
     ^^ @attribute
        ^ @variable.other.member
            ^^^^^ @type.builtin
f : ∀ {x} (y : A) → (let z = y) → z ⟶ g y
^ @function
    ^ @operator
       ^ @variable.parameter
           ^ @variable.parameter
               ^ @type
                  ^ @operator
                     ^^^ @keyword
                         ^ @function
                           ^ @operator
                             ^ @variable
                                ^ @operator
                                  ^ @variable
                                    ^ @operator
                                      ^ @function
                                        ^ @variable
f {x} y@(s k) with l ← g x in eq | h y
^ @function
   ^ @variable
      ^ @variable
       ^ @operator
         ^ @function
           ^ @variable
              ^^^^ @keyword
                   ^ @variable
                     ^ @operator
                       ^ @function
                         ^ @variable
                           ^^ @keyword
                              ^^ @variable
                                 ^ @operator
                                   ^ @function
                                     ^ @variable
... | yes p | no () = λ { (a , b) → c ; d → e }
^^^ @operator
    ^ @operator
      ^^^ @variable
          ^ @variable
            ^ @operator
              ^^ @variable
                    ^ @operator
                      ^ @operator
                           ^ @variable
                             ^ @operator
                               ^ @variable
                                  ^ @operator
                                    ^ @variable
                                        ^ @variable
                                          ^ @operator
                                            ^ @variable
... | q rewrite r = λ where
^^^ @operator
    ^ @operator
      ^ @variable
        ^^^^^^^ @keyword
                ^ @variable
                  ^ @operator
                    ^ @operator
                      ^^^^^ @keyword
  .force → do
   ^^^^^ @variable
         ^ @operator
           ^^ @keyword
    x ← y
    ^ @variable
      ^ @operator
        ^ @variable
    let z = 'a'
    ^^^ @keyword
        ^ @function
          ^ @operator
            ^^^ @constant.character
    pure z + ?
    ^^^^ @function
         ^ @variable
           ^ @variable
             ^ @operator
  () 
interleaved mutual
^^^^^^^^^^^ @keyword.storage.modifier
            ^^^^^^ @keyword.storage.modifier
  data m where
  ^^^^ @keyword.storage.type
       ^ @type
         ^^^^^ @keyword
  constructor
  ^^^^^^^^^^^ @keyword
    n : m
    ^ @constructor
        ^ @variable
opaque
^^^^^^ @keyword.storage.modifier
  unfolding f
  ^^^^^^^^^ @keyword
            ^ @variable
  1' : (| a b |)
  ^^ @function
          ^ @function
            ^ @variable
  1' = record o { p = -1 ; q = {! r !} }
  ^^ @function
     ^ @operator
       ^^^^^^ @keyword
              ^ @variable
                  ^ @variable.other.member
                    ^ @operator
                      ^^ @constant.numeric.integer
                           ^ @variable.other.member
                             ^ @operator
                               ^^^^^^^ @special
syntax Σ A (λ x → B) = Σ[ x ∈ A ] B
^^^^^^ @keyword.storage.type
       ^ @function
         ^ @type
            ^ @operator
              ^ @variable.parameter
                ^ @operator
                  ^ @type
                     ^ @operator
                       ^^ @type
                          ^ @variable
                            ^ @operator
                              ^ @type
                                ^ @operator
                                  ^ @type
pattern [_] x = x ∷ []
^^^^^^^ @keyword
        ^^^ @constructor
            ^ @variable
              ^ @operator
                ^ @variable
                  ^ @variable
                    ^^ @operator
unquoteDecl data t constructor u = v
^^^^^^^^^^^ @keyword
            ^^^^ @keyword.storage.type
                 ^ @type
                   ^^^^^^^^^^^ @keyword
                               ^ @constructor
                                 ^ @operator
                                   ^ @variable
{-# BUILTIN LIST w #-}
^^^^^^^^^^^^^^^^^^^^^^ @keyword.directive
