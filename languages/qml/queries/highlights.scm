; inherits: ecma,_typescript
; From Helix (MPL-2.0).

; The names of QML
((identifier) @variable.builtin
  (#eq? @variable.builtin "parent")
  (#is-not? local))

(ui_object_definition
  type_name: (identifier) @type)

; A group of properties, as `font { bold: true }`
((ui_object_definition
  type_name: (identifier) @variable.other.member)
  (#match? @variable.other.member "^[a-z]"))

(ui_object_definition
  type_name: (nested_identifier
    (identifier) @namespace))

(ui_object_definition
  type_name: (nested_identifier
    (identifier) @type
    .))

(ui_object_definition_binding
  type_name: (identifier) @type)

(ui_object_definition_binding
  name: (identifier) @variable.other.member)

(ui_inline_component
  name: (identifier) @type)

(ui_annotation
  "@" @attribute)

(ui_annotation
  type_name: (identifier) @attribute)

(ui_binding
  name: (identifier) @variable.other.member)

(ui_binding
  name: (nested_identifier
    (identifier) @variable.other.member))

((ui_binding
  name: (identifier) @function.method)
  (#match? @function.method "^on[A-Z]"))

((ui_binding
  name: (nested_identifier
    (identifier) @function.method
    .))
  (#match? @function.method "^on[A-Z]"))

(ui_property
  name: (identifier) @variable.other.member)

(ui_required
  name: (identifier) @variable.other.member)

(ui_signal
  name: (identifier) @function)

(ui_signal_parameter
  name: (identifier) @variable.parameter)

((ui_binding
  name: (identifier) @_name
  value: (expression_statement
    (identifier) @label))
  (#eq? @_name "id"))

((type_identifier) @type.builtin
  (#any-of? @type.builtin "alias"
    "bool" "color" "date" "double" "enumeration" "font" "int" "list" "matrix4x4" "point" "quaternion"
    "real" "rect" "size" "string" "url" "var" "variant" "vector2d" "vector3d" "vector4d" "void"))

(enum_body
  name: (identifier) @type.enum.variant)

(enum_assignment
  name: (identifier) @type.enum.variant)

; Imports
(ui_import
  source: (identifier) @namespace)

(ui_import
  source: (nested_identifier
    (identifier) @namespace))

(ui_import
  alias: (identifier) @namespace)

(ui_import
  [
    "as"
    "import"
  ] @keyword.control.import)

(ui_version_specifier
  (number) @constant.numeric)

(ui_pragma
  "pragma" @keyword.directive)

(ui_pragma
  name: (identifier) @keyword.directive)

(ui_pragma
  value: (identifier) @constant)

; Keywords and signs
(ui_property_modifier) @keyword.storage.modifier

(ui_property
  "property" @keyword.storage.type)

(ui_inline_component
  "component" @keyword.storage.type)

(ui_signal
  "signal" @keyword.function)

(ui_required
  "required" @keyword.storage.modifier)

(ui_object_definition_binding
  "on" @keyword)

(ui_list_property_type
  [
    "<"
    ">"
  ] @punctuation.bracket)
