module Main (main, Foo(..)) where
^^^^^^ @keyword.storage.type
       ^^^^ @namespace
             ^^^^ @function
                   ^^^ @type
                       ^^ @operator
                            ^^^^^ @keyword
import Data.Map as M
^^^^^^ @keyword.control.import
            ^^^ @namespace
                ^^ @keyword
                   ^ @namespace
import Data.A (b, class C)
               ^ @function
                        ^ @type
-- | a
^^^^^^ @comment.line.documentation
data Foo a = Bar Int | Baz { x :: a }
^^^^ @keyword.storage.type
     ^^^ @type
         ^ @type.parameter
           ^ @operator
             ^^^ @type.enum.variant
                 ^^^ @type.builtin
                     ^ @operator
                             ^ @variable.other.member
                               ^^ @operator
                                  ^ @type.parameter
class Eq a <= Show a where
^^^^^ @keyword.storage.type
           ^^ @operator
              ^^^^ @type
  show :: a -> String
  ^^^^ @function
            ^^ @operator
instance showN :: Show N where
^^^^^^^^ @keyword.storage.type
         ^^^^^ @function
  show (N x) = M.go x
          ^ @variable
                 ^^ @function
foreign import f :: Int -> Int
^^^^^^^ @keyword
        ^^^^^^ @keyword
               ^ @function
run :: forall a. Int -> Effect Unit
^^^ @function
       ^^^^^^ @keyword
                        ^^^^^^ @type.builtin
run x n | n > 1.5 = do
^^^ @function
    ^ @variable.parameter
            ^ @operator
              ^^^ @constant.numeric.float
                    ^^ @keyword
  y <- log "a"
  ^ @variable
       ^^^ @function
           ^^^ @string
  let z = x.b { c = 1 }
  ^^^ @keyword
            ^ @variable.other.member
                ^ @variable.other.member
                    ^ @constant.numeric.integer
  pure $ if true then \q -> q else case x of
  ^^^^ @function
       ^ @operator
         ^^ @keyword.control.conditional
            ^^^^ @constant.builtin.boolean
                 ^^^^ @keyword.control.conditional
                      ^ @operator
                       ^ @variable
                            ^ @variable
                              ^^^^ @keyword.control.conditional
                                   ^^^^ @keyword.control.conditional
                                          ^^ @keyword.control.conditional
    Just w -> w `div` 'c'
    ^^^^ @type.enum.variant
         ^ @variable
                ^ @operator
                 ^^^ @function
                      ^^^ @constant.character
    _ -> f x
    ^ @variable.builtin
-- note
^^^^^^^ @comment.line
