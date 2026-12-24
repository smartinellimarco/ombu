[
  (block_end)
  (block_start)
  (ignore_block)
] @keyword.directive

(block_name) @namespace

(block_option
  name: _ @attribute)

(definition
  name: (name) @type)

(reference) @type

(configuration
  "re2c:" @keyword.directive)

(option) @attribute

((option) @constant
  (#match? @constant "YY[A-Z]+(@\\w+)?$"))

(value) @constant.builtin

(number) @constant.numeric.integer

[
  "!entry"
  "!include"
  "!post_rule"
  "!pre_rule"
  "!use"
] @keyword.control.import

(path) @string.special.path

; <a, b> "x" => c { ... }
(condition) @label

(conditions
  [
    "!"
    "*"
  ] @operator)

(tag) @variable.other.member

; Patterns
(string) @string

(character_class) @string.regexp

(literal) @string

(escape_sequence) @constant.character.escape

(character_class
  "^" @operator)

(count) @constant.numeric.integer

[
  "*"
  "+"
  "/"
  ":=>"
  "="
  "=>"
  "?"
  "\\"
  "|"
] @operator

[
  (any)
  (default)
  (end_of_input)
] @constant.builtin

[
  "("
  "(!"
  ")"
  "<"
  ">"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  ","
  ":"
  ":="
  ";"
] @punctuation.delimiter

[
  (command)
  (comment)
  (line_directive)
] @comment

((comment) @comment.line
  (#match? @comment.line "^//"))

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

(line_directive) @keyword.directive
