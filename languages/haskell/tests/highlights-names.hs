{-# LANGUAGE GADTs #-}
^^^^^^^^^^^^^^^^^^^^^^ @keyword.directive
module Main (main, Foo(..)) where
^^^^^^ @keyword.storage.type
       ^^^^ @namespace
             ^^^^ @function
                            ^^^^^ @keyword

import qualified Data.Map as M
^^^^^^ @keyword.control.import
       ^^^^^^^^^ @keyword.control.import
                      ^^^ @namespace
                          ^^ @keyword
                             ^ @namespace
import Data.List (sort, Foo (..))
                  ^^^^ @function
                             ^^ @operator

-- | a
^^^^^^ @comment.line.documentation
data Foo a = Bar Int | Baz { x :: a, y :: !Int } deriving (Eq)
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
                                       ^^ @operator
                                          ^ @operator
                                           ^^^ @type.builtin
                                                 ^^^^^^^^ @keyword
                                                           ^^ @type
newtype Q = Q { unQ :: Int }
^^^^^^^ @keyword.storage.type
                ^^^ @variable.other.member
type N = M.Map Int
^^^^ @keyword.storage.type
     ^ @type
           ^^^ @type
class Ord a => C a where
^^^^^ @keyword.storage.type
            ^^ @operator
               ^ @type
                 ^ @type.parameter
  go :: a -> a
  ^^ @function
          ^^ @operator
             ^ @type.parameter

main :: IO ()
^^^^ @variable
        ^^ @type.builtin
           ^^ @punctuation.bracket
main = do
     ^ @operator
       ^^ @keyword
  l <- getX l
  ^ @variable
    ^^ @operator
       ^^^^ @function
            ^ @variable
  print $ l + 1
  ^^^^^ @function
        ^ @operator
            ^ @operator
              ^ @constant.numeric.integer

f :: Int -> Int
^ @function
f n | n > 1.5 = g n (h 2)
^ @function
  ^ @variable.parameter
      ^ @variable
          ^^^ @constant.numeric.float
                ^ @function
                  ^ @variable
                     ^ @function
    | otherwise = 'c'
      ^^^^^^^^^ @constant.builtin.boolean
                  ^^^ @constant.character
v :: Int
^ @variable
v = if True then "a" else Just _
    ^^ @keyword.control.conditional
       ^^^^ @constant.builtin.boolean
            ^^^^ @keyword.control.conditional
                 ^^^ @string
                     ^^^^ @keyword.control.conditional
                          ^^^^ @type.enum.variant
                               ^ @variable
c = \\z -> case z of { Just w -> w; _ -> error "b" }
    ^^ @operator
      ^ @variable.parameter
           ^^^^ @keyword.control.conditional
                  ^^ @keyword.control.conditional
                       ^^^^ @type.enum.variant
                            ^ @variable
                                 ^ @variable
                                    ^ @variable.builtin
                                         ^^^^^ @keyword.control.exception
p = f . g <$> xs
    ^ @function
      ^ @operator
        ^ @function
          ^^^ @operator
              ^^ @variable
d = a `elem` b
      ^ @operator
       ^^^^ @function
           ^ @operator
d = [sql|a|]
     ^^^ @function.macro
        ^ @punctuation.special
          ^^ @punctuation.special
-- note
^^^^^^^ @comment.line

# 1 "a.hs"
^^^^^^^^^^ @keyword.directive
lined = 1
^^^^^ @variable
