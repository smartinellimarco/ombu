module Main.A
^^^^^^ @keyword.storage.type
       ^^^^ @namespace
import Data.List
^^^^^^ @keyword.control.import
            ^^^^ @namespace
||| a
^^^^^ @comment.line.documentation
data Shape : Type -> Type where
^^^^ @keyword.storage.type
     ^^^^^ @type
           ^ @punctuation.delimiter
             ^^^^ @type
                  ^^ @operator
                          ^^^^^ @keyword
  Circle : Double -> Shape a
  ^^^^^^ @type.enum.variant
           ^^^^^^ @type
                     ^^^^^ @type
                           ^ @type.parameter
record P where
^^^^^^ @keyword.storage.type
       ^ @type
  constructor MkP
  ^^^^^^^^^^^ @keyword
              ^^^ @type.enum.variant
  x : Int
  ^ @variable.other.member
      ^^^ @type
interface Show a => Foo a where
^^^^^^^^^ @keyword.storage.type
          ^^^^ @type
                 ^^ @operator
                    ^^^ @type
  foo : a -> Int
  ^^^ @function
implementation Foo Int where
^^^^^^^^^^^^^^ @keyword.storage.type
  foo x = 1
      ^ @variable.parameter
total
^^^^^ @keyword.storage.modifier
add : {a : Type} -> (x : Int) -> Int
^^^ @function
       ^ @variable.parameter
                     ^ @variable.parameter
add x _ = if x > 1.5 then f x else 2
^^^ @function
      ^ @variable.builtin
        ^ @operator
          ^^ @keyword.control.conditional
             ^ @variable.parameter
               ^ @operator
                 ^^^ @constant.numeric.float
                     ^^^^ @keyword.control.conditional
                          ^ @function
                              ^^^^ @keyword.control.conditional
                                   ^ @constant.numeric.integer
main = do
       ^^ @keyword
  y <- g "a"
  ^ @variable
    ^^ @operator
       ^ @function
         ^^^ @string
  let z = \q => q
  ^^^ @keyword
          ^ @operator
           ^ @variable.parameter
                ^ @variable.parameter
  putStrLn $ show y
  ^^^^^^^^ @function
           ^ @operator
  case y of
  ^^^^ @keyword.control.conditional
         ^^ @keyword.control.conditional
    Just w => w `div` 'c'
    ^^^^ @type.enum.variant
                ^ @operator
                 ^^^ @function
                      ^^^ @constant.character
    _ => hole
-- note
^^^^^^^ @comment.line
%default total
^^^^^^^^ @keyword.directive
