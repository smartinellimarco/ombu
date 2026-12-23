-- c
^^^^ @comment.line
{- d -}
^^^^^^^ @comment.block
{-# OPTIONS --safe #-}
^^^^^^^^^^^^^^^^^^^^^^ @keyword.directive
module A.B where
^^^^^^ @keyword.control.import
       ^^^ @namespace
           ^^^^^ @keyword
open import Data.Nat using (ℕ; zero) renaming (suc to s)
^^^^ @keyword.control.import
     ^^^^^^ @keyword.control.import
            ^^^^^^^^ @namespace
                     ^^^^^ @keyword.control.import
                            ^ @type
                               ^^^^ @variable
                                     ^^^^^^^^ @keyword.control.import
                                                   ^^ @keyword.control.import
data N : Set where
^^^^ @keyword.storage.type
     ^ @type
         ^^^ @type.builtin
  z : N
  ^ @constructor
      ^ @type
  s : N → N
  ^ @constructor
        ^ @operator
record R (A : Set) : Set₁ where
^^^^^^ @keyword.storage.type
       ^ @type
          ^ @variable.parameter
                     ^^^^ @type.builtin
  constructor mk
  ^^^^^^^^^^^ @keyword
              ^^ @constructor
  field
  ^^^^^ @keyword
    x : A
    ^ @variable.other.member
      ^ @punctuation.delimiter
_+_ : N → N → N
^^^ @function
z + m = m
^ @variable
  ^ @function
    ^ @variable
      ^ @operator
        ^ @variable
s n + m = s (n + m)
^ @function
          ^ @function
             ^ @variable
               ^ @operator
f = λ x → x
    ^ @operator
      ^ @variable.parameter
          ^ @variable.parameter
infixl 6 _+_
^^^^^^ @keyword
       ^ @constant.numeric.integer
postulate p : N
^^^^^^^^^ @keyword
          ^ @function
g with z
  ^^^^ @keyword
... | s n = let y = 1 in y
^^^ @operator
    ^ @operator
            ^^^ @keyword
                    ^ @constant.numeric.integer
                      ^^ @keyword
str = "a"
      ^^^ @string
private
^^^^^^^ @keyword.storage.modifier
  h = 1.5
      ^^^ @constant.numeric.float
