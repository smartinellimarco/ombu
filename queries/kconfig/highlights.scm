; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(symbol) @constant

((symbol) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "m" "n" "y"))

((symbol) @constant.numeric.integer
  (#match? @constant.numeric.integer "^-?(0[xX][0-9a-fA-F]+|[0-9]+)$"))

; Entries
[
  "choice"
  "comment"
  "config"
  "configdefault"
  "endchoice"
  "endmenu"
  "mainmenu"
  "menu"
  "menuconfig"
] @keyword

[
  "orsource"
  "osource"
  "rsource"
  "source"
] @keyword.control.import

[
  "endif"
  "if"
] @keyword.control.conditional

; What an entry says
[
  "default"
  "depends on"
  "help"
  "imply"
  "prompt"
  "range"
  "select"
  "visible if"
  (modules)
  (optional)
] @keyword

[
  "bool"
  "hex"
  "int"
  "string"
  "tristate"
] @type.builtin

[
  "def_bool"
  "def_hex"
  "def_int"
  "def_string"
  "def_tristate"
] @type.builtin

(variable
  left: (symbol) @variable)

; Text
[
  (string)
  (text)
] @string

[
  (comment_entry
    name: (string) @markup.heading)
  (mainmenu
    name: (string) @markup.heading)
  (menu
    name: (string) @markup.heading)
]

(source
  (string) @string.special.path)

(macro_variable
  [
    "$("
    ")"
  ] @punctuation.special)

(macro_content) @string

[
  "!"
  "!="
  "&&"
  "+="
  ":="
  "<"
  "<="
  "="
  ">"
  ">="
  "?="
  "||"
] @operator

"," @punctuation.delimiter

(parenthesized_expression
  [
    "("
    ")"
  ] @punctuation.bracket)

(comment) @comment.line
