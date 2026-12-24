; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (value_name)
  (value_pattern)
] @variable

; Modules and types
[
  (module_name)
  (module_type_name)
] @namespace

[
  (block_access_type)
  (class_name)
  (class_type_name)
  (kind_name)
  (modality)
  (mode)
  (type_constructor)
] @type

((type_constructor) @type.builtin
  (#any-of? @type.builtin "array"
    "bool" "bytes" "char" "exn" "float" "format6" "int" "int32" "int64" "lazy_t" "list" "nativeint"
    "option" "string" "unit"))

(type_variable) @type.parameter

[
  (constructor_name)
  (tag)
] @type.enum.variant

; Members and parameters
[
  (field_name)
  (instance_variable_name)
] @variable.other.member

(label_name) @variable.parameter

(parameter
  (value_pattern) @variable.parameter)

(parameter
  (typed_pattern
    (value_pattern) @variable.parameter))

((value_pattern) @variable.builtin
  (#eq? @variable.builtin "_"))

(any_pattern) @variable.builtin

; `$1` and `$startpos`, in the action of a parser
(ocamlyacc_value) @variable.builtin

; Functions
(let_binding
  pattern: (value_name) @function
  (parameter))

(let_binding
  pattern: (value_name) @function
  body: [
    (fun_expression)
    (function_expression)
  ])

(external
  (value_name) @function)

(value_specification
  (value_name) @function
  type: (function_type))

(application_expression
  function: (value_path
    (value_name) @function))

((infix_expression
  left: (value_path
    (value_name) @function)
  operator: (concat_operator) @_operator)
  (#eq? @_operator "@@"))

((infix_expression
  operator: (rel_operator) @_operator
  right: (value_path
    (value_name) @function))
  (#eq? @_operator "|>"))

(method_name) @function.method

((value_path
  .
  (value_name) @function.builtin)
  (#any-of? @function.builtin "failwith"
    "ignore" "invalid_arg" "not" "print_endline" "print_int" "print_newline" "print_string" "raise"
    "raise_notrace" "ref"))

; Literals
[
  (quoted_string)
  (string)
] @string

(character) @constant.character

(escape_sequence) @constant.character.escape

[
  (conversion_specification)
  (pretty_printing_indication)
] @string.special

[
  (number)
  (signed_number)
] @constant.numeric

(boolean) @constant.builtin.boolean

[
  (empty_list)
  (unit)
] @constant.builtin

(comment) @comment.block

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^\\(\\*\\*[^*)]"))

[
  (directive)
  (line_number_directive)
] @keyword.directive

((compilation_unit
  .
  (_) @keyword.directive)
  (#kind-eq? @keyword.directive "shebang"))

; Keywords
[
  "and"
  "as"
  "assert"
  "begin"
  "borrow_"
  "constraint"
  "do"
  "done"
  "effect"
  "end"
  "exclave_"
  "external"
  "global_"
  "in"
  "inherit"
  "initializer"
  "kind_"
  "kind_of_"
  "local_"
  "of"
  "sig"
  "stack_"
  "val"
  "with"
] @keyword

[
  "class"
  "exception"
  "let"
  "module"
  "object"
  "struct"
  "type"
] @keyword.storage.type

[
  "lazy"
  "mutable"
  "nonrec"
  "private"
  "rec"
  "virtual"
] @keyword.storage.modifier

[
  "fun"
  "function"
  "functor"
  "method"
] @keyword.function

[
  "asr"
  "land"
  "lor"
  "lsl"
  "lsr"
  "lxor"
  "mod"
  "new"
  "or"
] @keyword.operator

[
  "else"
  "if"
  "match"
  "then"
  "when"
] @keyword.control.conditional

(match_expression
  "with" @keyword.control.conditional)

(match_expression
  (match_operator) @keyword.control.conditional)

[
  "downto"
  "for"
  "to"
  "while"
] @keyword.control.repeat

(do_clause
  [
    "do"
    "done"
  ] @keyword.control.repeat)

"try" @keyword.control.exception

(try_expression
  "with" @keyword.control.exception)

[
  "include"
  "open"
] @keyword.control.import

; Signs
[
  "!"
  "#"
  "&"
  "*"
  "+"
  "+="
  "-"
  "->"
  ".."
  "::"
  ":="
  ":>"
  "<-"
  "="
  "?"
  "|"
  "~"
  (add_operator)
  (and_operator)
  (assign_operator)
  (concat_operator)
  (hash_operator)
  (indexing_operator)
  (let_and_operator)
  (let_operator)
  (mult_operator)
  (or_operator)
  (pow_operator)
  (prefix_operator)
  (rel_operator)
  (sign_operator)
] @operator

[
  ","
  "."
  ":"
  ";"
  ";;"
] @punctuation.delimiter

[
  "("
  ")"
  ":]"
  ">}"
  "["
  "[:"
  "[<"
  "[>"
  "[|"
  "]"
  "{"
  "{<"
  "|]"
  "}"
] @punctuation.bracket

(object_type
  [
    "<"
    ">"
  ] @punctuation.bracket)

; Attributes and extensions
(attribute_id) @attribute

(attribute
  [
    "[@"
    "]"
  ] @attribute)

(item_attribute
  [
    "[@@"
    "]"
  ] @attribute)

(floating_attribute
  [
    "[@@@"
    "]"
  ] @attribute)

(extension
  [
    "[%"
    "]"
  ] @punctuation.special)

(item_extension
  [
    "[%%"
    "]"
  ] @punctuation.special)

(quoted_extension
  [
    "{%"
    "}"
  ] @punctuation.special)

(quoted_item_extension
  [
    "{%%"
    "}"
  ] @punctuation.special)

"%" @punctuation.special
