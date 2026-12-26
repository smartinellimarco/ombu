lua local a = 1
    ^^^^^ @lua
lua <<EOF
local b = 2
^^^^^ @lua
EOF
python3 import os
        ^^^^^^ @python
vim9cmd var x = 1
        ^^^ @vim9
def Foo(a: number)
^^^ @vim9
  var b = a
  ^^^ @vim9
enddef
^^^^^^ @vim9
command Bar {
            ^ @vim9
  echo <q-args>
  ^^^^ @vim9
}
^ @vim9
let lines =<< trim END
  vim9script
  ^^^^^^^^^^ @vim9
  var a = 1
  ^^^ @vim9
END
let lines =<< trim END
  let a = 1
END
