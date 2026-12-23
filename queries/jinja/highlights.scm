; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @variable.builtin
  (#any-of? @variable.builtin "caller" "kwargs" "loop" "self" "varargs"))

((identifier) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "False" "True"))

((identifier) @constant.builtin
  (#eq? @constant.builtin "None"))

(primary_expression
  "."
  (identifier) @variable.other.member)

(assignment_expression
  "."
  (identifier) @variable.other.member)

(arg
  .
  (identifier) @variable.parameter
  (binary_operator))

(block_statement
  (identifier) @label)

; Functions, and what comes after | and after is
(function_call
  (identifier) @function)

((function_call
  (identifier) @function.builtin)
  (#any-of? @function.builtin "caller" "cycler" "dict" "joiner" "lipsum" "namespace" "range" "super"))

(primary_expression
  "."
  (function_call
    (identifier) @function.method))

(primary_expression
  (primary_expression
    (identifier) @function)
  "(")

(primary_expression
  (primary_expression
    "."
    (identifier) @function.method)
  "(")

((binary_expression
  (binary_operator) @_operator
  (unary_expression
    (primary_expression
      .
      (identifier) @function
      .)))
  (#any-of? @_operator "is" "|"))

(filter_statement
  (expression
    (binary_expression
      (unary_expression
        (primary_expression
          (identifier) @function)))))

(builtin_test
  _ @function.builtin
  (#not-kind-eq? @function.builtin "expression"))

(inline_trans
  "_" @function.builtin)

(macro_statement
  (function_call
    (identifier) @function))

(macro_statement
  (function_call
    (arg
      .
      (expression
        (binary_expression
          (unary_expression
            (primary_expression
              (identifier) @variable.parameter)))))))

; Literals
(string_literal) @string

[
  (big_dec_literal)
  (number_literal)
] @constant.numeric.integer

(primary_expression
  (dec_literal) @constant.numeric.integer)

(float_literal) @constant.numeric.float

(boolean_literal) @constant.builtin.boolean

(null_literal) @constant.builtin

((comment) @comment.block
  (#match? @comment.block "^[{]#"))

; Keywords
[
  "elif"
  "if"
] @keyword.control.conditional

[
  "for"
  "recursive"
] @keyword.control.repeat

"macro" @keyword.function

"set" @keyword.storage.type

[
  "autoescape"
  "block"
  "call"
  "do"
  "filter"
  "pluralize"
  "trans"
  "with"
] @keyword

[
  "as"
  "extends"
  "from"
  "import"
  "include"
] @keyword.control.import

"required" @keyword.storage.modifier

[
  (else_statement)
  (endif_statement)
] @keyword.control.conditional

(ternary_expression
  [
    "else"
    "if"
  ] @keyword.control.conditional)

(for_block
  (else_block
    (else_statement) @keyword.control.repeat))

(endfor_statement) @keyword.control.repeat

(endmacro_statement) @keyword.function

(endset_statement) @keyword.storage.type

[
  (endautoescape_statement)
  (endblock_statement)
  (endcall_statement)
  (endfilter_statement)
  (endtrans_statement)
  (endwith_statement)
] @keyword

(statement
  "debug" @keyword)

(statement
  [
    "break"
    "continue"
  ] @keyword.control.repeat)

[
  (attribute_context)
  (attribute_ignore)
] @keyword.control.import

(attribute_context
  [
    "with"
    "without"
  ] @keyword.control.import)

[
  (raw_end)
  (raw_start)
] @keyword.directive

; Signs
[
  (binary_operator)
  (unary_operator)
] @operator

((binary_operator) @keyword.operator
  (#match? @keyword.operator "^[a-z]"))

((unary_operator) @keyword.operator
  (#match? @keyword.operator "^[a-z]"))

(in_expression
  (binary_operator) @keyword.control.repeat)

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  "%}"
  "+%}"
  "+}}"
  "-%}"
  "-}}"
  "{%"
  "{%+"
  "{%-"
  "{{"
  "{{+"
  "{{-"
  "}}"
] @punctuation.special
