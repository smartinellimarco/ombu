module Main
^ @keyword.storage.type
       ^^^^ @namespace

import Data.List
^ @keyword.control.import

data Shape = Circle Double | Empty
^ @keyword.storage.type
     ^^^^^ @type
                           ^ @operator

add : Int -> Int -> Int
^ @function
    ^ @punctuation.delimiter
          ^^ @operator
add x y = if x > 1 then x else y
^ @function
          ^^ @keyword.control.conditional
               ^ @operator
                 ^ @constant.numeric.integer
                   ^^^^ @keyword.control.conditional

main : IO ()
main = do
       ^^ @keyword
  putStrLn "a\n"
           ^^^^^ @string

sign : Int -> Char
sign x = case x of
         ^^^^ @keyword.control.conditional
                ^^ @keyword.control.conditional
  0 => 'z'
    ^^ @operator
       ^^^ @constant.character
  _ => let c = 'c' in c
  ^ @variable.builtin
       ^^^ @keyword
                   ^^ @keyword
