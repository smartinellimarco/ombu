(identifier) @variable

((identifier) @variable.builtin
  (#match? @variable.builtin "^[$]"))

; Types
(primitive_type) @type.builtin

(qualified_type
  (qualified_name
    (identifier) @type
    .))

(lhs_pattern
  type: (qualified_name
    (identifier) @type
    .))

(type_declaration
  name: (qualified_name
    (identifier) @type
    .))

(type_declaration
  (qualified_name
    (identifier) @type
    .))

((identifier) @type
  (#match? @type "^[A-Z][A-Za-z0-9]*[a-z][A-Za-z0-9]*$"))

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z\\d_]+$"))

; Rules, queries and functions
(rule_decl
  name: (_) @function)

(rule_decl
  "extends"
  (_) @function)

(query_decl
  name: (_) @function)

(function_decl
  .
  (_)
  .
  (identifier) @function)

(method_call
  method: (identifier) @function.method)

(accumulate_function
  .
  (identifier) @function)

(formal_parameters
  (identifier) @variable.parameter)

(parameters
  (parameter
    (identifier) @variable.parameter))

(field_decl
  name: (identifier) @variable.other.member)

(package_decl
  (qualified_name
    (identifier) @namespace))

(import_path
  (identifier) @namespace)

((import_path
  (identifier) @type
  .)
  (#match? @type "^[A-Z]"))

(annotation
  "@" @attribute)

(annotation
  .
  (qualified_name
    (identifier) @attribute))

(label
  (identifier) @variable.parameter)

; Keywords
[
  "declare"
  "enum"
  "global"
  "trait"
  "type"
  "unit"
] @keyword.storage.type

[
  "function"
  "query"
  "rule"
] @keyword.function

[
  "end"
  "extends"
  "then"
  "when"
] @keyword

[
  (query_decl
    "end" @keyword.function)
  (rule_decl
    "end" @keyword.function)
]

(type_declaration
  "end" @keyword.storage.type)

[
  "import"
  "package"
] @keyword.control.import

(import_decl
  "function" @keyword.control.import)

[
  "activation-group"
  "auto-focus"
  "calendars"
  "date-effective"
  "date-expires"
  "dialect"
  "duration"
  "enabled"
  "lock-on-active"
  "no-loop"
  "refract"
  "ruleflow-group"
  "salience"
  "timer"
] @variable.other.member

[
  "accumulate"
  "acc"
  "action"
  "collect"
  "attributes"
  "entry-point"
  "eval"
  "from"
  "groupby"
  "init"
  "over"
  "result"
  "reverse"
  "window"
] @keyword

[
  "after"
  "and"
  "before"
  "coincides"
  "contains"
  "during"
  "excludes"
  "exists"
  "finishedby"
  "finishes"
  "forall"
  "includes"
  "instanceof"
  "matches"
  "meets"
  "memberOf"
  "metby"
  "not"
  "or"
  "overlappedby"
  "overlaps"
  "soundslike"
  "startedby"
  "starts"
  "str"
] @keyword.operator

[
  "delete"
  "insert"
  "insertLogical"
  "modify"
  "retract"
  "update"
] @function.builtin

[
  "else"
  "if"
] @keyword.control.conditional

[
  "break"
  "do"
  "for"
  "while"
] @keyword.control.repeat

"static" @keyword.storage.modifier

"return" @keyword.control.return

"new" @keyword.operator

[
  "super"
  "this"
] @variable.builtin

; Literals
(string_literal) @string

(rule_decl
  name: (string_literal) @function)

(rule_decl
  "extends"
  (string_literal) @function)

(query_decl
  name: (string_literal) @function)

(number) @constant.numeric

(time_interval) @constant.numeric

(boolean_literal) @constant.builtin.boolean

(null_literal) @constant.builtin

; Signs
[
  "!"
  "!="
  "%"
  "%="
  "&"
  "&&"
  "&="
  "*"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "/"
  "/="
  ":="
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
  ">>>"
  ">>>="
  "?"
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
] @operator

[
  ","
  "."
  ":"
  ";"
  "?."
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
