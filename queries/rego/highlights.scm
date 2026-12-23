; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(var) @variable

((var) @variable.builtin
  (#any-of? @variable.builtin "data" "input" "self"))

(ref_arg_dot
  (var) @variable.other.member)

(object_item
  key: (scalar
    (string) @variable.other.member))

; Packages
[
  (import)
  (package)
] @keyword.control.import

((package)
  .
  (ref
    (var) @namespace))

((package)
  .
  (ref
    (ref_arg
      (ref_arg_dot
        (var) @namespace))))

((import)
  .
  (ref
    (ref_arg
      (ref_arg_dot
        (var) @namespace))))

; Rules, and the ones with parameters
(rule_head
  .
  (var) @function)

(rule_args
  (term
    (ref
      .
      (var) @variable.parameter)))

(fn_name
  (var) @function)

((fn_name
  .
  (var) @function.builtin
  .)
  (#any-of? @function.builtin "abs"
    "all" "any" "ceil" "concat" "count" "endswith" "floor" "format_int" "indexof" "intersection" "is_array"
    "is_boolean" "is_null" "is_number" "is_object" "is_set" "is_string" "lower" "max" "min" "opa" "print"
    "product" "replace" "round" "sort" "split" "sprintf" "startswith" "substring" "sum" "to_number" "trace"
    "trim" "trim_left" "trim_prefix" "trim_right" "trim_space" "trim_suffix" "type_name" "union" "upper"
    "walk"))

; Literals
[
  (raw_string)
  (string)
] @string

[
  (interpolation_escape)
  (string_escape)
] @constant.character.escape

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.eE]"))

(boolean) @constant.builtin.boolean

(scalar
  "null" @constant.builtin)

(object_item
  key: (scalar
    (string) @variable.other.member))

; Keywords
[
  (as)
  (contains)
  (default)
  (with)
] @keyword

[
  (else)
  (if)
] @keyword.control.conditional

[
  (every)
  (some)
] @keyword.control.repeat

[
  (and)
  (in)
  (not)
  (or)
] @keyword.operator

; Signs
[
  (arith_operator)
  (assignment)
  (assignment_operator)
  (bin_operator)
  (bool_operator)
  (unification)
] @operator

[
  ":"
  ","
  "."
  ";"
] @punctuation.delimiter

"|" @punctuation.delimiter

[
  (close_bracket)
  (close_curly)
  (close_paren)
  (open_bracket)
  (open_curly)
  (open_paren)
] @punctuation.bracket

(comment) @comment.line
