module Main (default Num, data P, T (data Q)) where
^^^^^^ @keyword.storage.type
       ^^^^ @namespace
             ^^^^^^^ @keyword.storage.type
                     ^^^ @type
                          ^^^^ @keyword.storage.type
                               ^ @type
                                  ^ @type
                                     ^^^^ @keyword.storage.type
                                          ^ @type
                                              ^^^^^ @keyword

import safe qualified A
^^^^^^ @keyword.control.import
       ^^^^ @keyword
            ^^^^^^^^^ @keyword.control.import
                      ^ @namespace
import splice Data.Text (a)
^^^^^^ @keyword.control.import
       ^^^^^^ @keyword
              ^^^^ @namespace
                  ^ @operator
                   ^^^^ @namespace
                         ^ @function
import Data.ByteString quote qualified as B (data D, type C)
^^^^^^ @keyword.control.import
       ^^^^ @namespace
           ^ @operator
            ^^^^^^^^^^ @namespace
                       ^^^^^ @keyword
                             ^^^^^^^^^ @keyword.control.import
                                       ^^ @keyword
                                          ^ @namespace
                                             ^^^^ @keyword.storage.type
                                                  ^ @type
                                                     ^^^^ @keyword.storage.type
                                                          ^ @type

default Num (Int, Double)
^^^^^^^ @keyword.storage.type
        ^^^ @type
             ^^^ @type.builtin
                  ^^^^^^ @type.builtin

infix 4 type <!>, data `P`
^^^^^ @keyword.storage.type
      ^ @constant.numeric.integer
        ^^^^ @keyword
             ^^^ @operator
                  ^^^^ @keyword
                       ^ @operator
                        ^ @type.enum.variant
                         ^ @operator
infixr 2 ->
^^^^^^ @keyword.storage.type
       ^ @constant.numeric.integer
         ^^ @operator

data R = R { (+++) :: Int, x %Many :: Char }
^^^^ @keyword.storage.type
     ^ @type
       ^ @operator
         ^ @type.enum.variant
              ^^^ @operator
                   ^^ @operator
                      ^^^ @type.builtin
                           ^ @variable.other.member
                             ^ @operator
                              ^^^^ @type
                                   ^^ @operator
                                      ^^^^ @type.builtin

text = """
^^^^ @variable
     ^ @operator
       ^^^ @string
  a "b" \"""
  ^^^^^^^^^^ @string
  """ ++ "c\
  ^^^ @string
      ^^ @operator
         ^^^ @string
  \d"
  ^^^ @string

codes = '\n' : f('a') ++ [0x2D#Word8 {---}]
^^^^^ @variable
      ^ @operator
        ^^^^ @constant.character
             ^ @operator
               ^ @function
                 ^^^ @constant.character
                      ^^ @operator
                          ^^^^^^^^^^ @constant.numeric.integer
                                     ^^^^^ @comment.block

labels = f #Foo #3 #"a b" #c'
^^^^^^ @variable
       ^ @operator
         ^ @function
           ^^^^ @string.special.symbol
                ^^ @string.special.symbol
                   ^^^^^^ @string.special.symbol
                          ^^^ @string.special.symbol

tasty (Cupcake; Cookie) = True
^^^^^ @function
       ^^^^^^^ @type.enum.variant
                ^^^^^^ @type.enum.variant
                        ^ @operator
                          ^^^^ @constant.builtin.boolean
tasty _ = False
^^^^^ @function
      ^ @variable.builtin
        ^ @operator
          ^^^^^ @constant.builtin.boolean

food x = case x of
^^^^ @function
     ^ @variable.parameter
       ^ @operator
         ^^^^ @keyword.control.conditional
              ^ @variable
                ^^ @keyword.control.conditional
  1; 2 -> "a"
  ^ @constant.numeric.integer
     ^ @constant.numeric.integer
       ^^ @operator
          ^^^ @string
  3
  ^ @constant.numeric.integer
  4 -> "b"
  ^ @constant.numeric.integer
    ^^ @operator
       ^^^ @string
  (A; B _) -> r { (+++) = 1 }
   ^ @type.enum.variant
      ^ @type.enum.variant
        ^ @variable.builtin
           ^^ @operator
              ^ @variable
                   ^^^ @operator
                        ^ @operator
                          ^ @constant.numeric.integer

types = f (forall a. a -> a) (type Int)
^^^^^ @variable
      ^ @operator
        ^ @function
           ^^^^^^ @keyword
                  ^ @type.parameter
                   ^ @operator
                     ^ @type.parameter
                       ^^ @operator
                          ^ @type.parameter
                              ^^^^ @keyword.storage.type
                                   ^^^ @type.builtin

arrow g = proc (a, b) -> do
^^^^^ @function
      ^ @variable.parameter
        ^ @operator
          ^^^^ @keyword
                ^ @variable
                   ^ @variable
                      ^^ @operator
                         ^^ @keyword
  c <- g -< a + 1
  ^ @variable
    ^^ @operator
       ^ @variable
         ^^ @operator
            ^ @variable
              ^ @operator
                ^ @constant.numeric.integer
  (| both (\y -> returnA -< y) |) c
   ^ @operator
     ^^^^ @function
           ^ @operator
            ^ @variable.parameter
              ^^ @operator
                 ^^^^^^^ @variable
                         ^^ @operator
                            ^ @variable
                               ^ @operator
                                  ^ @variable

run = createProcess (proc "ls" [])
^^^ @variable
    ^ @operator
      ^^^^^^^^^^^^^ @function
                     ^^^^ @function
                          ^^^^ @string

local = let infix 4 =: in 1 =: 2
^^^^^ @variable
      ^ @operator
        ^^^ @keyword
            ^^^^^ @keyword.storage.type
                  ^ @constant.numeric.integer
                    ^^ @operator
                       ^^ @keyword
                          ^ @constant.numeric.integer
                            ^^ @operator
                               ^ @constant.numeric.integer

linear = a
^^^^^^ @variable
       ^ @operator
         ^ @variable
  where
  ^^^^^ @keyword
    %1 a = b
    ^ @operator
     ^ @constant.numeric.integer
       ^ @variable
         ^ @operator
           ^ @variable

$(names [d|
  ^^^^^ @function
         ^ @function.macro
          ^ @operator
    data Z = Z
    ^^^^ @keyword.storage.type
         ^ @type
           ^ @operator
             ^ @type.enum.variant
      { a :: Int, b :: [Char] }
        ^ @variable.other.member
          ^^ @operator
             ^^^ @type.builtin
                  ^ @variable.other.member
                    ^^ @operator
                        ^^^^ @type.builtin
    f x = [x, x]
    ^ @function
      ^ @variable.parameter
        ^ @operator
           ^ @variable
              ^ @variable
  |])

state = \case
^^^^^ @function
      ^ @operator
        ^ @operator
         ^^^^ @keyword.control.conditional
  A -> do
  ^ @type.enum.variant
    ^^ @operator
       ^^ @keyword
    #a .= 1
    ^^ @string.special.symbol
       ^^ @operator
          ^ @constant.numeric.integer
    b <- use #a
    ^ @variable
      ^^ @operator
         ^^^ @function
             ^^ @string.special.symbol
    return b
    ^^^^^^ @function
           ^ @variable
  B -> case do c of
  ^ @type.enum.variant
    ^^ @operator
       ^^^^ @keyword.control.conditional
            ^^ @keyword
               ^ @variable
                 ^^ @keyword.control.conditional
    D -> e
    ^ @type.enum.variant
      ^^ @operator
         ^ @variable
