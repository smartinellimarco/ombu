; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Types

(type_identifier) @type

(predefined_type) @type.builtin

((type_identifier) @type.builtin
  (#any-of? @type.builtin
    "Array" "ArrayBuffer" "Awaited" "BigInt" "Boolean" "ConstructorParameters" "DataView" "Date"
    "Error" "Exclude" "Extract" "Function" "InstanceType" "Map" "NonNullable" "Number" "Object"
    "Omit" "Parameters" "Partial" "Pick" "Promise" "Proxy" "Readonly" "Record" "RegExp" "Required"
    "ReturnType" "Set" "String" "Symbol" "WeakMap" "WeakRef" "WeakSet")
  (#is-not? local))

(type_parameter
  name: (type_identifier) @type.parameter)

(infer_type
  (type_identifier) @type.parameter)

(mapped_type_clause
  name: (type_identifier) @type.parameter)

(this_type) @variable.builtin

(template_literal_type) @string

(template_type
  [
    "${"
    "}"
  ] @punctuation.special)

(enum_declaration
  name: (identifier) @type)

(enum_body
  name: (property_identifier) @type.enum.variant)

(enum_assignment
  name: (property_identifier) @type.enum.variant)

(extends_clause
  value: (identifier) @type)

; Names

(internal_module
  name: (identifier) @namespace)

(module
  name: (identifier) @namespace)

(nested_identifier
  (identifier) @namespace)

(nested_type_identifier
  module: (identifier) @namespace)

(ambient_declaration
  "global" @namespace)

(required_parameter
  pattern: (identifier) @variable.parameter)

(optional_parameter
  pattern: (identifier) @variable.parameter)

(index_signature
  name: (identifier) @variable.parameter)

(type_predicate
  name: (identifier) @variable.parameter)

(function_signature
  name: (identifier) @function)

(method_signature
  name: (property_identifier) @function.method)

(abstract_method_signature
  name: (property_identifier) @function.method)

(property_signature
  name: (property_identifier) @function.method
  type: (type_annotation
    [
      (function_type)
      (union_type
        (parenthesized_type
          (function_type)))
    ]))

(public_field_definition
  name: (property_identifier) @function.method
  value: [
    (arrow_function)
    (function_expression)
    (generator_function)
  ])

; Signs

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

(conditional_type
  [
    "?"
    ":"
  ] @operator)

; What can be missing: `a?: T`, `a!: T`, `-?: T`

(abstract_method_signature
  "?" @punctuation.special)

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

(public_field_definition
  [
    "?"
    "!"
  ] @punctuation.special)

[
  (adding_type_annotation)
  (omitting_type_annotation)
  (opting_type_annotation)
] @punctuation.special

; Keywords

[
  "declare"
  "implements"
] @keyword

[
  "asserts"
  "infer"
  "is"
  "keyof"
  "satisfies"
] @keyword.operator

(as_expression
  "as" @keyword.operator)

(mapped_type_clause
  "as" @keyword.operator)

(as_expression
  "const" @keyword.storage.modifier)

[
  "enum"
  "interface"
  "module"
  "namespace"
  "type"
] @keyword.storage.type

[
  "abstract"
  "accessor"
  "override"
  "private"
  "protected"
  "public"
  "readonly"
] @keyword.storage.modifier

"require" @keyword.control.import

; import type { A } from "a"
(import_statement
  "type" @keyword.control.import)

(import_specifier
  "type" @keyword.control.import)

(export_statement
  "type" @keyword.control.import)

(export_specifier
  "type" @keyword.control.import)

"?." @punctuation.delimiter

(flow_maybe_type
  "?" @punctuation.special)

(import_attribute
  [
    "assert"
    "with"
  ] @keyword.control.import)

"using" @keyword.storage.type
