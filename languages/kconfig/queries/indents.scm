; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (comment_entry)
  (config)
  (configdefault)
  (menuconfig)
] @indent @extend

(choice) @indent

(help_text) @indent.always @extend

"endchoice" @outdent

; What is left open
(ERROR
  [
    "choice"
    "comment"
    "config"
    "if"
    "menu"
    "menuconfig"
  ] @opener) @indent @extend
