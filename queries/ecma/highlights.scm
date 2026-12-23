; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Names

(identifier) @variable

[
  (property_identifier)
  (shorthand_property_identifier)
] @variable.other.member

(private_property_identifier) @variable.other.member.private

((identifier) @type
  (#match? @type "^[A-Z]"))

([
  (identifier)
  (property_identifier)
  (shorthand_property_identifier)
  (shorthand_property_identifier_pattern)
] @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

(shorthand_property_identifier_pattern) @variable

(namespace_import
  (identifier) @namespace)

(namespace_export
  (identifier) @namespace)

(statement_identifier) @label

; Parameters. JavaScript and TypeScript differ in what holds the plain ones, not in what is inside.

(arrow_function
  parameter: (identifier) @variable.parameter)

([
  (array_pattern
    (identifier) @variable.parameter)
  (assignment_pattern
    left: (identifier) @variable.parameter)
  (object_assignment_pattern
    left: (shorthand_property_identifier_pattern) @variable.parameter)
  (object_pattern
    (shorthand_property_identifier_pattern) @variable.parameter)
  (pair_pattern
    value: (identifier) @variable.parameter)
  (rest_pattern
    (identifier) @variable.parameter)
]
  (#has-ancestor? @variable.parameter "formal_parameters"))

; Functions, where they are defined and where they get their name

(function_declaration
  name: (identifier) @function)

(function_expression
  name: (identifier) @function)

(generator_function
  name: (identifier) @function)

(generator_function_declaration
  name: (identifier) @function)

(variable_declarator
  name: (identifier) @function
  value: [
    (arrow_function)
    (function_expression)
    (generator_function)
  ])

(assignment_expression
  left: (identifier) @function
  right: [
    (arrow_function)
    (function_expression)
    (generator_function)
  ])

(assignment_expression
  left: (member_expression
    property: (property_identifier) @function.method)
  right: [
    (arrow_function)
    (function_expression)
    (generator_function)
  ])

(assignment_expression
  left: (member_expression
    property: (private_property_identifier) @function.method.private)
  right: [
    (arrow_function)
    (function_expression)
    (generator_function)
  ])

(pair
  key: (property_identifier) @function.method
  value: [
    (arrow_function)
    (function_expression)
    (generator_function)
  ])

(method_definition
  name: (property_identifier) @function.method)

(method_definition
  name: (private_property_identifier) @function.method.private)

((method_definition
  name: (property_identifier) @constructor)
  (#eq? @constructor "constructor"))

; What is called

(call_expression
  function: (identifier) @function)

(call_expression
  function: (await_expression
    (identifier) @function))

(call_expression
  function: (member_expression
    property: (property_identifier) @function.method))

(call_expression
  function: (member_expression
    property: (private_property_identifier) @function.method.private))

((call_expression
  function: (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

(new_expression
  constructor: (identifier) @constructor)

(new_expression
  constructor: (member_expression
    property: (property_identifier) @constructor))

(decorator
  "@" @attribute)

(decorator
  (identifier) @attribute)

(decorator
  (member_expression
    property: (property_identifier) @attribute))

(decorator
  (call_expression
    function: (identifier) @attribute))

(decorator
  (call_expression
    function: (member_expression
      property: (property_identifier) @attribute)))

; What the language brings

((identifier) @type.builtin
 (#any-of? @type.builtin
  "Object" "Function" "Boolean" "Symbol" "Number" "BigInt" "String" "RegExp"
  "Array" "Map" "Set" "WeakMap" "WeakSet" "WeakRef" "Promise" "Proxy" "Date"
  "ArrayBuffer" "SharedArrayBuffer" "DataView"
  "Int8Array" "Uint8Array" "Uint8ClampedArray" "Int16Array" "Uint16Array"
  "Int32Array" "Uint32Array" "Float32Array" "Float64Array"
  "BigInt64Array" "BigUint64Array"
  "Error" "EvalError" "RangeError" "ReferenceError" "SyntaxError" "TypeError"
  "URIError" "AggregateError")
 (#is-not? local))

((identifier) @variable.builtin
  (#any-of? @variable.builtin
    "Atomics" "Intl" "JSON" "Math" "Reflect" "arguments" "console" "document" "exports" "global"
    "globalThis" "module" "navigator" "process" "self" "window")
  (#is-not? local))

((identifier) @constant.builtin
  (#any-of? @constant.builtin "Infinity" "NaN"))

((call_expression
  function: (identifier) @function.builtin)
 (#any-of? @function.builtin
  "eval"
  "fetch"
  "isFinite"
  "isNaN"
  "parseFloat"
  "parseInt"
  "decodeURI"
  "decodeURIComponent"
  "encodeURI"
  "encodeURIComponent"
  "require"
  "alert"
  "prompt"
  "btoa"
  "atob"
  "confirm"
  "structuredClone"
  "setTimeout"
  "clearTimeout"
  "setInterval"
  "clearInterval"
  "queueMicrotask")
 (#is-not? local))

; Literals

[
  (super)
  (this)
] @variable.builtin

[
  (null)
  (undefined)
] @constant.builtin

[
  (false)
  (true)
] @constant.builtin.boolean

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^[^xX]*[.eE]"))

[
  (string)
  (template_string)
] @string

(escape_sequence) @constant.character.escape

(regex) @string.regexp

(regex_flags) @constant.character

; Comments

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*\\*[^*/]"))

(html_comment) @comment.block

(hash_bang_line) @keyword.directive

; "use strict"
((expression_statement
  (string
    (string_fragment) @_said) @keyword.directive)
  (#match? @_said "^use [a-z ]+$"))

; Signs

[
  ";"
  ":"
  ","
  "."
  (optional_chain)
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(template_substitution
  "${" @punctuation.special
  "}" @punctuation.special) @embedded

[
  "-"
  "--"
  "-="
  "+"
  "++"
  "+="
  "*"
  "*="
  "**"
  "**="
  "/"
  "/="
  "%"
  "%="
  "<"
  "<="
  "<<"
  "<<="
  "="
  "=="
  "==="
  "!"
  "!="
  "!=="
  "=>"
  ">"
  ">="
  ">>"
  ">>="
  ">>>"
  ">>>="
  "~"
  "^"
  "&"
  "|"
  "^="
  "&="
  "|="
  "&&"
  "||"
  "??"
  "&&="
  "||="
  "??="
  "..."
] @operator

(ternary_expression
  [
    "?"
    ":"
  ] @operator)

; Keywords

[
  "async"
  "debugger"
  "extends"
  "target"
  "with"
] @keyword

[
  "delete"
  "in"
  "instanceof"
  "new"
  "of"
  "typeof"
  "void"
] @keyword.operator

"function" @keyword.function

[
  "class"
  "const"
  "let"
  "using"
  "var"
] @keyword.storage.type

[
  "get"
  "set"
  "static"
] @keyword.storage.modifier

"await" @keyword.control

[
  "case"
  "else"
  "if"
  "switch"
] @keyword.control.conditional

(switch_default
  "default" @keyword.control.conditional)

[
  "break"
  "continue"
  "do"
  "for"
  "while"
] @keyword.control.repeat

(for_in_statement
  operator: _ @keyword.control.repeat)

[
  "as"
  "export"
  "from"
  "import"
] @keyword.control.import

(export_statement
  "default" @keyword.control.import)

[
  "return"
  "yield"
] @keyword.control.return

[
  "catch"
  "finally"
  "throw"
  "try"
] @keyword.control.exception

(meta_property
  "meta" @variable.builtin)
