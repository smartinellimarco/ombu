vim9script
^^^^^^^^^^ @vim9

function Old(a)
^^^^^^^^^^^^^^^ @vim
  let x = a:a
  ^^^^^^^^^^^ @vim
endfunction
^^^^^^^^^^^ @vim

legacy let g:x = 1
^^^^^^^ @vim9
       ^^^^^^^^^^^ @vim

lua local a = 1
^^^^ @vim9
    ^^^^^^^^^^^ @lua

python3 << EOF
^^^^^^^^^^^^^^ @vim9
import os
^^^^^^^^^ @python
EOF
^^^ @vim9

autocmd BufRead * {
^^^^^^^^^^^^^^^^^^^ @vim9
  var a = 1
  ^^^^^^^^^ @vim9
}
^ @vim9
