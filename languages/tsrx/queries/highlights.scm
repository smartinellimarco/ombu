; Names

(identifier) @variable

((identifier) @type
  (#match? @type "^[A-Z]"))

(object
  (shorthand_property_identifier) @variable)

(object_pattern
  (shorthand_property_identifier_pattern) @variable)

(object_assignment_pattern
  left: (_) @variable)

(property_name
  (identifier) @variable.other.member)

(member_expression
  property: (identifier) @variable.other.member)

(private_property_identifier) @variable.other.member.private

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

((object
  (shorthand_property_identifier) @constant)
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

(namespace_import
  (identifier) @namespace)

(namespace_export
  (identifier) @namespace)

(import_alias
  .
  (identifier) @namespace)

(internal_module
  name: (identifier) @namespace)

(module_declaration
  name: (identifier) @namespace)

(nested_identifier
  (identifier) @namespace)

(ambient_declaration
  "global" @namespace)

(labeled_statement
  label: (identifier) @label)

(break_statement
  (identifier) @label)

(continue_statement
  (identifier) @label)

; Types

(type
  (identifier) @type)

(generic_type
  (identifier) @type)

(type_identifier) @type

(nested_type_identifier
  (identifier) @namespace)

(predefined_type) @type.builtin

((type
  (identifier) @type.builtin)
  (#any-of? @type.builtin
    "Array" "ArrayBuffer" "Awaited" "BigInt" "Boolean" "ConstructorParameters" "DataView" "Date"
    "Error" "Exclude" "Extract" "Function" "InstanceType" "Map" "NonNullable" "Number" "Object"
    "Omit" "Parameters" "Partial" "Pick" "Promise" "Proxy" "Readonly" "Record" "RegExp" "Required"
    "ReturnType" "Set" "String" "Symbol" "WeakMap" "WeakRef" "WeakSet")
  (#is-not? local))

((generic_type
  (identifier) @type.builtin)
  (#any-of? @type.builtin
    "Array" "ArrayBuffer" "Awaited" "BigInt" "Boolean" "ConstructorParameters" "DataView" "Date"
    "Error" "Exclude" "Extract" "Function" "InstanceType" "Map" "NonNullable" "Number" "Object"
    "Omit" "Parameters" "Partial" "Pick" "Promise" "Proxy" "Readonly" "Record" "RegExp" "Required"
    "ReturnType" "Set" "String" "Symbol" "WeakMap" "WeakRef" "WeakSet")
  (#is-not? local))

(type_parameter
  .
  (identifier) @type.parameter)

(infer_type
  .
  "infer"
  .
  (type_identifier) @type.parameter)

(mapped_type_clause
  name: (type_identifier) @type.parameter)

(class_declaration
  name: (identifier) @type)

(class_expression
  name: (identifier) @type)

(class_heritage
  (identifier) @type)

(enum_declaration
  name: (identifier) @type)

(enum_body
  name: (property_name
    (identifier) @type.enum.variant))

(enum_assignment
  name: (property_name
    (identifier) @type.enum.variant))

(template_literal_type) @string

(template_type
  [
    "${"
    "}"
  ] @punctuation.special)

; Parameters

(required_parameter
  pattern: (identifier) @variable.parameter)

(required_parameter
  name: (identifier) @variable.parameter)

(optional_parameter
  name: (identifier) @variable.parameter)

(rest_parameter
  (identifier) @variable.parameter)

(arrow_function
  parameter: (identifier) @variable.parameter)

(index_signature
  name: (identifier) @variable.parameter)

(type_predicate
  name: (identifier) @variable.parameter)

([
  (array_pattern
    (identifier) @variable.parameter)
  (assignment_pattern
    left: (identifier) @variable.parameter)
  (object_assignment_pattern
    left: (_) @variable.parameter)
  (object_pattern
    (shorthand_property_identifier_pattern) @variable.parameter)
  (pair_pattern
    value: (identifier) @variable.parameter)
  (rest_pattern
    (identifier) @variable.parameter)
]
  (#has-ancestor? @variable.parameter "formal_parameters")
  (#not-has-ancestor? @variable.parameter "statement_block" "jsx_statement_container"))

; What a component calls a prop that has another name: `class as cls`
((required_parameter
  name: (identifier) @variable.other.member)
  (#has-ancestor? @variable.other.member "component_declaration")
  (#not-has-ancestor? @variable.other.member "tuple_type"))

; Functions, where they are defined and where they get their name

(function_declaration
  name: (identifier) @function)

(function_signature
  name: (identifier) @function)

(function_expression
  name: (identifier) @function)

(fragment_declaration
  name: (identifier) @function)

(component_declaration
  name: (identifier) @constructor)

(variable_declarator
  name: (identifier) @function
  (initializer
    [
      (arrow_function)
      (function_expression)
    ]))

(assignment_expression
  left: (identifier) @function
  right: [
    (arrow_function)
    (function_expression)
  ])

(assignment_expression
  left: (member_expression
    property: (identifier) @function.method)
  right: [
    (arrow_function)
    (function_expression)
  ])

(pair
  key: (property_name
    (identifier) @function.method)
  value: [
    (arrow_function)
    (function_expression)
  ])

(field_definition
  property: (property_name
    (identifier) @function.method)
  (initializer
    [
      (arrow_function)
      (function_expression)
    ]))

(property_signature
  name: (property_name
    (identifier) @function.method)
  (type
    [
      (function_type)
      (union_type
        (type
          (parenthesized_type
            (type
              (function_type)))))
    ]))

(method_definition
  name: (property_name
    (identifier) @function.method))

(method_definition
  name: (property_name
    (private_property_identifier) @function.method.private))

(method_signature
  name: (property_name
    (identifier) @function.method))

(abstract_method_signature
  name: (property_name
    (identifier) @function.method))

((method_definition
  name: (property_name
    (identifier) @constructor))
  (#eq? @constructor "constructor"))

; What is called

(call_expression
  function: (identifier) @function)

(call_expression
  function: (await_expression
    (identifier) @function))

(call_expression
  function: (member_expression
    property: (identifier) @function.method))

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
    property: (identifier) @constructor))

; What the language brings

((identifier) @type.builtin
  (#any-of? @type.builtin
    "Object" "Function" "Boolean" "Symbol" "Number" "BigInt" "String" "RegExp" "Array" "Map" "Set"
    "WeakMap" "WeakSet" "WeakRef" "Promise" "Proxy" "Date" "ArrayBuffer" "SharedArrayBuffer"
    "DataView" "Int8Array" "Uint8Array" "Uint8ClampedArray" "Int16Array" "Uint16Array"
    "Int32Array" "Uint32Array" "Float32Array" "Float64Array" "BigInt64Array" "BigUint64Array"
    "Error" "EvalError" "RangeError" "ReferenceError" "SyntaxError" "TypeError" "URIError"
    "AggregateError")
  (#not-has-parent? @type.builtin "member_expression" "property_name")
  (#is-not? local))

((identifier) @variable.builtin
  (#any-of? @variable.builtin
    "Atomics" "Intl" "JSON" "Math" "Reflect" "console" "document" "exports" "global" "globalThis"
    "module" "navigator" "process" "self" "window")
  (#not-has-parent? @variable.builtin "jsx_attribute" "property_name")
  (#is-not? local))

(member_expression
  object: (_)
  property: (identifier) @variable.other.member
  (#any-of? @variable.other.member "document" "exports" "global" "module" "process" "self" "window"))

"arguments" @variable.builtin

((identifier) @constant.builtin
  (#any-of? @constant.builtin "Infinity" "NaN"))

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "alert" "atob" "btoa" "clearInterval" "clearTimeout" "confirm" "decodeURI" "decodeURIComponent"
    "encodeURI" "encodeURIComponent" "eval" "fetch" "isFinite" "isNaN" "parseFloat" "parseInt"
    "prompt" "queueMicrotask" "require" "setInterval" "setTimeout" "structuredClone")
  (#is-not? local))

[
  "track"
  "untrack"
] @function.builtin

[
  (super)
  (this)
] @variable.builtin

(meta_property
  [
    "meta"
    "target"
  ] @variable.builtin)

; Tags. One in capitals is a component.

(jsx_element_name
  (identifier) @tag)

(jsx_non_namespaced_element_name
  (identifier) @tag)

((jsx_element_name
  (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

((jsx_non_namespaced_element_name
  (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

(jsx_member_name
  (identifier) @variable)

(jsx_member_name
  (identifier) @constructor
  .)

(jsx_hyphenated_name) @tag

(jsx_hyphenated_name
  (identifier) @tag)

(jsx_namespace_name
  (identifier) @tag)

(jsx_attribute
  name: (identifier) @attribute)

(jsx_attribute
  name: (jsx_hyphenated_name) @attribute)

(jsx_attribute
  name: (jsx_hyphenated_name
    (identifier) @attribute))

(jsx_attribute
  name: (jsx_namespace_name
    (identifier) @attribute))

(jsx_attribute
  name: (jsx_namespace_name
    (jsx_hyphenated_name
      (identifier) @attribute)))

(style_element
  [
    "</style>"
    "<style"
  ] @tag)

(script_element
  "script" @tag)

; Literals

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

(hash_bang_line) @keyword.directive

; "use strict"
((expression_statement
  (string) @keyword.directive)
  (#match? @keyword.directive "^.use [a-z ]+.$"))

; Signs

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

(template_substitution
  "${" @punctuation.special
  "}" @punctuation.special) @none

[
  "!"
  "!="
  "!=="
  "%"
  "%="
  "&"
  "&&"
  "&&="
  "&="
  "*"
  "**"
  "**="
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "..."
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
  "==="
  "=>"
  ">"
  ">="
  ">>"
  ">>="
  ">>>"
  ">>>="
  "??"
  "??="
  "^"
  "^="
  "|"
  "|="
  "||"
  "||="
  "~"
] @operator

(regex
  "/" @string.regexp)

(ternary_expression
  ":" @operator)

(conditional_type
  [
    ":"
    "?"
  ] @operator)

(jsx_hyphenated_name
  "-" @tag)

(jsx_attribute
  name: (jsx_hyphenated_name
    "-" @attribute))

(jsx_attribute
  "=" @punctuation.delimiter)

(type_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket)

[
  (jsx_closing_element
    [
      "</"
      ">"
    ] @punctuation.bracket)
  (jsx_closing_fragment
    [
      "</"
      ">"
    ] @punctuation.bracket)
  (jsx_opening_element
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (jsx_opening_fragment
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (jsx_self_closing_element
    [
      "/>"
      "<"
    ] @punctuation.bracket)
  (script_element
    [
      "/>"
      "<"
      "</"
      ">"
    ] @punctuation.bracket)
  (style_element
    [
      "/>"
      ">"
    ] @punctuation.bracket)
]

(jsx_expression
  [
    "{"
    "}"
  ] @punctuation.special)

(jsx_statement_container
  [
    "@{"
    "}"
  ] @punctuation.special)

; What can be missing: `a?: T`, `a!: T`

(abstract_method_signature
  "?" @punctuation.special)

(field_definition
  [
    "!"
    "?"
  ] @punctuation.special)

(index_signature
  [
    "+"
    "-"
    "?"
  ] @punctuation.special)

(method_definition
  "?" @punctuation.special)

(method_signature
  "?" @punctuation.special)

(optional_parameter
  "?" @punctuation.special)

(optional_type
  "?" @punctuation.special)

(property_signature
  "?" @punctuation.special)

(required_parameter
  "?" @punctuation.special)

(variable_declarator
  "!" @punctuation.special)

; Keywords

[
  "async"
  "debugger"
  "declare"
  "extends"
  "implements"
] @keyword

[
  "as"
  "asserts"
  "delete"
  "in"
  "infer"
  "instanceof"
  "is"
  "keyof"
  "new"
  "of"
  "satisfies"
  "typeof"
  "void"
] @keyword.operator

[
  "component"
  "fragment"
  "function"
] @keyword.function

(renders_type
  operator: _ @keyword)

[
  "class"
  "const"
  "enum"
  "interface"
  "let"
  "module"
  "namespace"
  "type"
  "using"
  "var"
] @keyword.storage.type

[
  "abstract"
  "get"
  "out"
  "override"
  "private"
  "protected"
  "public"
  "readonly"
  "set"
  "static"
] @keyword.storage.modifier

(as_expression
  "const" @keyword.storage.modifier)

(type_parameter
  "const" @keyword.storage.modifier)

(type_parameter
  "in" @keyword.storage.modifier)

"await" @keyword.control

[
  "case"
  "else"
  "if"
  "switch"
  "@case"
  "@default"
  "@else"
] @keyword.control.conditional

(switch_default
  "default" @keyword.control.conditional)

[
  "break"
  "continue"
  "do"
  "for"
  "while"
  "@empty"
] @keyword.control.repeat

(for_in_statement
  "in" @keyword.control.repeat)

(for_of_statement
  [
    "index"
    "key"
    "of"
  ] @keyword.control.repeat)

(jsx_for_expression
  [
    "@"
    "in"
    "index"
    "key"
    "of"
  ] @keyword.control.repeat)

(jsx_if_expression
  "@" @keyword.control.conditional)

(jsx_switch_expression
  "@" @keyword.control.conditional)

[
  "return"
  "yield"
] @keyword.control.return

[
  "catch"
  "finally"
  "pending"
  "throw"
  "try"
  "@catch"
  "@pending"
] @keyword.control.exception

(jsx_try_expression
  "@" @keyword.control.exception)

[
  "assert"
  "defer"
  "export"
  "from"
  "import"
  "require"
  "with"
] @keyword.control.import

(import) @keyword.control.import

(export_statement
  [
    "as"
    "default"
    "namespace"
    "type"
  ] @keyword.control.import)

(export_specifier
  [
    "as"
    "type"
  ] @keyword.control.import)

(import_alias
  "type" @keyword.control.import)

(import_specifier
  [
    "as"
    "type"
  ] @keyword.control.import)

(import_statement
  "type" @keyword.control.import)

(namespace_export
  "as" @keyword.control.import)

(namespace_import
  "as" @keyword.control.import)
