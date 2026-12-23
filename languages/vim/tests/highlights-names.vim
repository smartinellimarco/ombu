" note
^^^^^^ @comment.line
set number tabstop=4
^^^ @keyword
    ^^^^^^ @variable.builtin
           ^^^^^^^ @variable.builtin
                   ^ @constant.numeric.integer
let g:a = 1.5
^^^ @keyword
    ^ @namespace
      ^ @variable
        ^ @operator
          ^^^ @constant.numeric.float
function! Foo(a, ...) abort
^^^^^^^^ @keyword.function
        ^ @punctuation.special
          ^^^ @function
              ^ @variable.parameter
                      ^^^^^ @keyword
  if a ==# 'b'
  ^^ @keyword.control.conditional
     ^ @variable.parameter
       ^^^ @operator
           ^^^ @string
    call bar(a, v:true)
    ^^^^ @keyword
         ^^^ @function.builtin
             ^ @variable.parameter
                ^ @namespace
                  ^^^^ @constant.builtin.boolean
  endif
  ^^^^^ @keyword.control.conditional
  return [1, "c"]
  ^^^^^^ @keyword.control.return
endfunction
^^^^^^^^^^^ @keyword.function
autocmd BufRead *.vim echo 1
^^^^^^^ @keyword
        ^^^^^^^ @constant
                ^^^^^ @string.special
nnoremap <silent> <leader>x :q<CR>
^^^^^^^^ @keyword
         ^^^^^^^^ @constant.builtin
                  ^^^^^^^^ @constant.character.escape
                              ^^^^ @constant.character.escape
highlight Normal guifg=#ffffff
^^^^^^^^^ @keyword
          ^^^^^^ @type
                 ^^^^^ @variable.other.member
                       ^^^^^^^ @constant
command! -nargs=1 Foo call Foo()
^^^^^^^ @keyword
          ^^^^^ @variable.other.member
                ^ @constant
                  ^^^ @function.macro
source ~/a.vim
^^^^^^ @keyword.control.import
       ^^^^^^^ @string.special.path
