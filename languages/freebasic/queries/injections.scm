; inherits: _basic

; The text of a macro
((preproc_text) @injection.content
  (#has-parent? @injection.content "preproc_define" "preproc_macro")
  (#set! injection.language "freebasic"))

((ERROR
  "#macro"
  (preproc_text) @injection.content)
  (#set! injection.language "freebasic"))

((asm_code) @injection.content
  (#set! injection.language "nasm"))
