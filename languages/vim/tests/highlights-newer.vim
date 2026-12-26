let x = (1, 'a')
^^^ @keyword
    ^ @variable
      ^ @operator
         ^ @constant.numeric.integer
            ^^^ @string
let y = 1 << 2 >> 3
^^^ @keyword
    ^ @variable
      ^ @operator
        ^ @constant.numeric.integer
          ^^ @operator
             ^ @constant.numeric.integer
               ^^ @operator
                  ^ @constant.numeric.integer
let z = 1'000
^^^ @keyword
    ^ @variable
      ^ @operator
        ^^^^^ @constant.numeric.integer
vim9cmd echo x
^^^^^^^ @keyword
        ^^^^ @keyword
             ^ @variable
def! Foo(a: number)
^^^ @keyword.function
     ^^^ @function
         ^ @variable.parameter
            ^^^^^^ @type.builtin
enddef
^^^^^^ @keyword.function
command Foo {
^^^^^^^ @keyword
        ^^^ @function.macro
  echo 1
  ^^^^ @keyword
       ^ @constant.numeric.integer
}
syn region Text
^^^ @keyword
    ^^^^^^ @keyword
           ^^^^ @type
      \ start='foo'
        ^^^^^^ @variable.other.member
               ^^^ @string.regexp
      "\ comment
      ^^^^^^^^^^ @comment.line
      \ end='bar'
        ^^^^ @variable.other.member
             ^^^ @string.regexp
call foo(1,
^^^^ @keyword
     ^^^ @function.builtin
         ^ @constant.numeric.integer
      \ 2)
        ^ @constant.numeric.integer
