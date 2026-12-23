; From Helix (MPL-2.0).

[
  (tag_end)
  (tag_start)
] @punctuation.special

; {% name key=value #id .class %}
[
  (tag_close
    tag_name: (identifier) @tag)
  (tag_open
    tag_name: (identifier) @tag)
]

[
  (tag_close
    "/" @punctuation.special)
  (tag_self_closing
    "/" @punctuation.special)
]

((tag_open
  tag_name: (identifier) @keyword.control.conditional)
  (#any-of? @keyword.control.conditional "else" "if"))

((tag_close
  tag_name: (identifier) @keyword.control.conditional)
  (#eq? @keyword.control.conditional "if"))

(attribute
  key: (identifier) @attribute)

(attribute
  shorthand: [
    "#"
    "."
    (identifier)
  ] @label)

; $a.b, equals(a, b)
(variable
  (variable_sigil) @punctuation.special
  variable: (identifier) @variable)

(variable_tail
  property: (identifier) @variable.other.member)

(hash_key
  key: (identifier) @variable.other.member)

(function
  function_name: (identifier) @function)

((function
  function_name: (identifier) @function.builtin)
  (#any-of? @function.builtin "and" "debug" "default" "equals" "not" "or"))

(function_parameter_named
  parameter: (identifier) @variable.parameter)

; Literals
(string) @string

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.]"))

(boolean) @constant.builtin.boolean

(null) @constant.builtin

; Signs
"=" @operator

[
  ","
  ":"
] @punctuation.delimiter

(variable_tail
  "." @punctuation.delimiter)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
