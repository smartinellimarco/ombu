(identifier) @variable

((identifier) @constructor
  (#match? @constructor "^_*[A-Z][a-z]"))

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]*$"))

; Statements

(import_path
  (identifier) @namespace)

(import_statement
  alias: (identifier) @namespace)

(type_alias
  name: (identifier) @type)

((attribute
  name: (dotted_name
    (identifier) @variable.other.member))
  (#has-ancestor? @variable.other.member schema_statement mixin_statement protocol_statement))

(entry
  key: (dotted_name
    (identifier) @variable.other.member))

(shorthand) @variable.other.member

(schema_statement
  name: (_) @type)

(rule_statement
  name: (_) @type)

(mixin_statement
  name: (_) @type)

(protocol_statement
  name: (_) @type)

(bases
  (dotted_name
    (identifier) @type))

(_
  protocol: (dotted_name
    (identifier) @type))

(mixin_list
  (dotted_name
    (identifier) @type))

(decorator
  "@" @attribute
  name: (dotted_name
    (identifier) @attribute))

(index_signature
  name: (identifier) @variable.parameter)

(parameter
  name: (identifier) @variable.parameter)

(keyword_argument
  name: (identifier) @variable.parameter)

; Types: the last name is the type, and the ones before where it is

(type_name
  (dotted_name
    (identifier) @namespace))

(type_name
  (dotted_name
    (identifier) @type .))

((type_name) @type.builtin
  (#any-of? @type.builtin "any" "bool" "float" "int" "number_multiplier" "str"))

; Calls

(selector
  name: (identifier) @variable.other.member)

(call
  function: (identifier) @function)

(call
  function: (selector
    name: (identifier) @function.method))

((call
  function: (identifier) @constructor)
  (#match? @constructor "^_*[A-Z]"))

((call
  function: (selector
    name: (identifier) @constructor))
  (#match? @constructor "^_*[A-Z]"))

((call
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "abs" "all_true" "any_true" "bin" "bool" "dict" "float" "hex" "int" "isunique" "len" "list" "max"
    "min" "multiplyof" "oct" "option" "ord" "pow" "print" "range" "round" "sorted" "str" "sum" "typeof"
    "zip"))

(schema_expression
  name: (dotted_name
    (identifier) @namespace))

(schema_expression
  name: (dotted_name
    (identifier) @constructor .))

((identifier) @variable.builtin
  (#any-of? @variable.builtin "schema" "self"))

; Words

[
  "mixin"
  "protocol"
  "rule"
  "schema"
  "type"
] @keyword.storage.type

[
  "as"
  "import"
] @keyword.control.import

[
  "elif"
  "else"
  "if"
] @keyword.control.conditional

"for" @keyword.control.repeat

"lambda" @keyword.function

[
  "all"
  "and"
  "any"
  "filter"
  "in"
  "is"
  "map"
  "not"
  "or"
] @keyword.operator

(as_expression
  "as" @keyword.operator)

[
  "assert"
  "check"
] @keyword

(_
  "for" @keyword
  protocol: (_))

; Values

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

[
  (none)
  (undefined)
] @constant.builtin

(string) @string

(pattern) @string.regexp

(escape_sequence) @constant.character.escape

(interpolation
  [
    "${"
    "}"
  ] @punctuation.special) @none

(format) @string.special

(schema_statement
  body: (block
    .
    (string) @comment.block.documentation))

(module
  .
  (string) @comment.block.documentation)

(comment) @comment.line

; Signs

[
  "!="
  "%"
  "%="
  "&"
  "&="
  "*"
  "**"
  "**="
  "*="
  "+"
  "+="
  "-"
  "-="
  "->"
  "/"
  "//"
  "//="
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
  ">"
  ">="
  ">>"
  ">>="
  "?"
  "^"
  "^="
  "|"
  "|="
  "~"
] @operator

[
  ","
  "."
  "..."
  ":"
  "?."
] @punctuation.delimiter

[
  "("
  ")"
  "?["
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
