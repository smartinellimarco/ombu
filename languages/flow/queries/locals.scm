; inherits: ecma,_typescript,_jsx

; Scopes

[
  (component_declaration)
  (component_type)
  (hook_declaration)
  (match_case)
  (opaque_type_declaration)
  (record_declaration)
] @local.scope

; Definitions

(binding_pattern
  name: (identifier) @local.definition.variable)

(as_pattern
  "as"
  (identifier) @local.definition.variable)

; What it is called by isn't defined
(required_parameter
  name: (identifier) @_
  "as")

(optional_parameter
  name: (identifier) @_
  "as")
