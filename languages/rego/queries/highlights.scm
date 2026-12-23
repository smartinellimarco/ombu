; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(var) @variable

(member
  name: (var) @variable.other.member)

; Packages
(package
  (var) @namespace)

(package
  (_
    (var) @namespace))

(package
  (_
    (_
      (var) @namespace)))

(package
  (_
    (_
      (_
        (var) @namespace))))

(import
  (member
    (var) @namespace))

(import
  (member
    (member
      (var) @namespace)))

(import
  (member
    (member
      (member
        (var) @namespace))))

; Rules, and the ones with parameters
(rule_head
  name: [
    (index
      (var) @function)
    (member
      name: (var) @function)
    (var) @function
  ])

(parameters
  (var) @variable.parameter)

; Calls
(call
  function: [
    (member
      name: (var) @function)
    (var) @function
  ])

(call
  function: (member
    .
    [
      (member
        (var) @namespace)
      (var) @namespace
    ]))

((var) @variable.builtin
  (#any-of? @variable.builtin "_" "data" "input" "self"))

((call
  function: (var) @function.builtin)
  (#any-of? @function.builtin "abs"
    "all" "any" "cast_array" "ceil" "concat" "contains" "count" "endswith" "floor" "format_int"
    "indexof" "intersection" "is_array" "is_boolean" "is_null" "is_number" "is_object" "is_set"
    "is_string" "lower" "max" "min" "print" "product" "replace" "round" "set" "sort" "split" "sprintf"
    "startswith" "substring" "sum" "to_number" "trace" "trim" "trim_left" "trim_prefix" "trim_right"
    "trim_space" "trim_suffix" "type_name" "union" "upper" "walk"))

; Literals
[
  (raw_string)
  (string)
] @string

(pair
  key: (string) @variable.other.member)

(escape_sequence) @constant.character.escape

(interpolation) @none

(interpolation
  [
    "{"
    "}"
  ] @punctuation.special)

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.eE]"))

(boolean) @constant.builtin.boolean

(null) @constant.builtin

; Keywords
[
  "as"
  "contains"
  "default"
  "with"
] @keyword

[
  "import"
  "package"
] @keyword.control.import

[
  "else"
  "if"
] @keyword.control.conditional

[
  "every"
  "some"
] @keyword.control.repeat

[
  "and"
  "in"
  "not"
  "or"
] @keyword.operator

; Signs
[
  "!="
  "%"
  "&"
  "*"
  "+"
  "-"
  "/"
  ":="
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  "|"
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(comprehension
  "|" @punctuation.delimiter)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line
