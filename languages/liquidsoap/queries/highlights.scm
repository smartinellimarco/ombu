; From nvim-treesitter (Apache-2.0).

(var) @variable

((var) @variable.builtin
  (#eq? @variable.builtin "_"))

((var) @constant.builtin
  (#eq? @constant.builtin "null"))

"_" @variable.builtin

; Types

(type
  "_" @type.builtin)

(type
  (var) @type)

((type
  (var) @type.builtin)
  (#any-of? @type.builtin "any" "bool" "float" "int" "never" "string" "unit"))

(type
  "json.object" @type)

[
  (content_type
    (var) @type)
  (source_type
    (var) @type)
]

; Members and parameters

(method) @variable.other.member

(meth_type
  (var) @variable.other.member)

(source_tracks_type
  (var) @variable.other.member)

(method_app
  name: (var) @function.method)

(anonymous_argument
  .
  (var) @variable.parameter)

(anonymous_argument
  "("
  .
  (var) @variable.parameter)

(labeled_argument
  label: (var) @variable.parameter)

(labeled_argument
  ":"
  .
  (var) @variable.parameter)

(labeled_argument
  ignored_label: (var) @variable.parameter)

((tuple_pattern
  (var) @variable.parameter)
  (#has-ancestor? @variable.parameter "anonymous_argument" "labeled_argument"))

((list_pattern
  (var) @variable.parameter)
  (#has-ancestor? @variable.parameter "anonymous_argument" "labeled_argument"))

((meth_pattern
  (var) @variable.parameter)
  (#has-ancestor? @variable.parameter "anonymous_argument" "labeled_argument"))

(meth_pattern
  (var) @variable.other.member
  .
  "=")

[
  (arg_type
    (var) @variable.parameter)
  (content_arg_type
    (var) @variable.parameter
    .
    "=")
  (encoder_params
    .
    (var) @variable.parameter)
  (encoder_params
    ","
    .
    (var) @variable.parameter)
  (named_arg
    name: (var) @variable.parameter)
]

(if_def
  .
  _
  .
  (var) @constant)

; Functions

(def
  defined: (var) @function
  arguments: (_))

(def
  defined: (subfield
    (method) @function
    .)
  arguments: (_))

[
  (let
    defined: (var) @function
    (definition
      (anonymous_function)))
  (binding
    defined: (var) @function
    (definition
      (anonymous_function)))
]

(app
  name: (var) @function)

((app
  name: (var) @function.builtin)
  (#any-of? @function.builtin
    "abs" "bool_of_string" "char" "error" "exit" "float_of_int" "float_of_string" "fst" "getter" "id"
    "ignore" "int" "int_of_float" "int_of_string" "null" "on_shutdown" "print" "ref" "snd" "string"))

(encoder_name) @constant.builtin

; Literals

(string) @string

(string_interpolation) @none

(escape_sequence) @constant.character.escape

(regexp) @string.regexp

(integer) @constant.numeric.integer

(float) @constant.numeric.float

[
  (time_interval)
  (time_predicate)
  (version)
] @constant.numeric

(bool) @constant.builtin.boolean

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^#<"))

(include) @string.special.path

; Keywords

(let_decoration) @keyword

((let_decoration) @punctuation.bracket
  (#any-of? @punctuation.bracket "[" "]"))

[
  "begin"
  "block_end"
] @keyword

"let" @keyword.storage.type

[
  "def"
  "def_end"
  "fun"
] @keyword.function

[
  "and"
  "as"
  "not"
  "or"
] @keyword.operator

((op) @keyword.operator
  (#eq? @keyword.operator "mod"))

[
  "%include"
  "%include_extra"
  "open"
] @keyword.control.import

[
  "else"
  "elsif"
  "if"
  "if_end"
  "then"
] @keyword.control.conditional

[
  "do"
  "for"
  "for_end"
  "to"
  "while"
  "while_end"
] @keyword.control.repeat

[
  "catch"
  "finally"
  "try"
  "try_end"
] @keyword.control.exception

(try
  [
    "do"
    "end"
    "for_end"
  ] @keyword.control.exception)

[
  "%argsof"
  "%else"
  "%endif"
  "%ifdef"
  "%ifencoder"
  "%ifndef"
  "%ifnencoder"
  "%ifversion"
  "%typeof"
] @keyword.directive

; Signs

((op) @operator
  (#not-eq? @operator "mod"))

[
  "!"
  "*"
  "->"
  "..."
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  "?"
  "~"
] @operator

(include
  [
    "<"
    ">"
  ] @string.special.path)

[
  ","
  "."
  ":"
  ";"
  "?."
] @punctuation.delimiter

(inline_if
  ":" @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(string_interpolation
  [
    "#{"
    "}"
  ] @punctuation.special)
