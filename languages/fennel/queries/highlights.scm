; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (symbol)
  (symbol_binding)
  (symbol_fragment)
] @variable

(multi_symbol
  "." @punctuation.delimiter
  member: (symbol_fragment) @variable.other.member)

(multi_symbol_method
  ":" @punctuation.delimiter
  method: (symbol_fragment) @function.method)

; `$`, `$1`, `...`
((symbol) @variable.builtin
  (#match? @variable.builtin "^(\\$([1-9]|\\.\\.\\.)?|\\.\\.\\.)$"))

([
  (symbol) @variable.builtin
  (multi_symbol
    .
    base: (symbol_fragment) @variable.builtin)
]
  (#any-of? @variable.builtin "_ENV"
    "_G" "arg" "coroutine" "debug" "io" "jit" "math" "os" "package" "string" "table" "utf8" "vim"))

((symbol) @constant.builtin
  (#eq? @constant.builtin "_VERSION"))

; Literals
[
  (string)
  (string_binding)
] @string

(escape_sequence) @constant.character.escape

[
  (number)
  (number_binding)
] @constant.numeric

[
  (boolean)
  (boolean_binding)
] @constant.builtin.boolean

[
  (nil)
  (nil_binding)
] @constant.builtin

(comment) @comment.line

(docstring) @comment.block.documentation

[
  (shebang)
  (symbol_option)
] @keyword.directive

; Functions
(list
  call: (symbol) @function)

(list
  call: (multi_symbol
    member: (symbol_fragment) @function
    .))

(fn_form
  name: [
    (symbol) @function
    (multi_symbol
      member: (symbol_fragment) @function
      .)
  ])

(lambda_form
  name: [
    (symbol) @function
    (multi_symbol
      member: (symbol_fragment) @function
      .)
  ])

(macro_form
  name: [
    (symbol) @function.macro
    (multi_symbol
      member: (symbol_fragment) @function.macro
      .)
  ])

(import_macros_form
  imports: (table_binding
    (table_binding_pair
      value: (symbol_binding) @function.macro)))

(sequence_arguments
  (symbol_binding) @variable.parameter)

(sequence_arguments
  (rest_binding
    rhs: (symbol_binding) @variable.parameter))

((symbol) @function.builtin
  (#any-of? @function.builtin "assert"
    "collectgarbage" "dofile" "error" "getmetatable" "ipairs" "load" "loadfile" "next" "pairs" "pcall"
    "print" "rawequal" "rawget" "rawlen" "rawset" "require" "select" "setmetatable" "tonumber" "tostring"
    "type" "unpack" "warn" "xpcall"))

((symbol) @operator
  (#any-of? @operator "%" "*" "+" "-" ".." "/" "//" "<" "<=" "=" ">" ">=" "^" "~=" "#" "." "?."))

; Keywords
((symbol) @keyword.operator
  (#any-of? @keyword.operator "and" "band" "bnot" "bor" "bxor" "length" "lshift" "not" "not=" "or" "rshift"))

((symbol) @keyword
  (#any-of? @keyword "comment"
    "do" "doc" "doto" "eval-compiler" "let" "lua" "macrodebug" "pick-args" "pick-values" "quote" "set"
    "set-forcibly!" "tail!" "tset" "unquote" "values" "with-open"))

((symbol) @keyword.storage.type
  (#any-of? @keyword.storage.type "global" "local" "macro" "macros" "var"))

((symbol) @keyword.function
  (#any-of? @keyword.function "fn" "hashfn" "lambda" "λ"))

((symbol) @function.macro
  (#any-of? @function.macro "->" "->>" "-?>" "-?>>" "partial"))

((symbol) @keyword.control.conditional
  (#any-of? @keyword.control.conditional "case" "case-try" "if" "match" "match-try" "when"))

((symbol) @keyword.control.repeat
  (#any-of? @keyword.control.repeat "accumulate"
    "collect" "each" "faccumulate" "fcollect" "for" "icollect" "while"))

((symbol) @keyword.control.import
  (#any-of? @keyword.control.import "import-macros" "include" "require" "require-macros"))

(case_catch
  call: (symbol) @keyword.control.conditional)

(case_guard
  call: (_) @keyword.control.conditional)

(case_guard_or_special
  call: (_) @keyword.control.conditional)

(hashfn_reader_macro
  macro: _ @keyword.function)

; Signs
(quasi_quote_reader_macro
  macro: _ @operator)

(quote_reader_macro
  macro: _ @operator)

(unquote_reader_macro
  macro: _ @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
