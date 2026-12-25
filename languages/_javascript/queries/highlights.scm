; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(formal_parameters
  (identifier) @variable.parameter)

(class_declaration
  name: (identifier) @type)

(class
  name: (identifier) @type)

(class_heritage
  (identifier) @type)

(field_definition
  property: (property_identifier) @function.method
  value: [
    (arrow_function)
    (function_expression)
    (generator_function)
  ])

(import_attribute
  "with" @keyword.control.import)

"static get" @keyword.storage.modifier

"using" @keyword.storage.type

(export_specifier
  "default" @keyword.control.import)

(field_definition
  "accessor" @keyword.storage.modifier)

[
  "defer"
  "source"
] @keyword.control.import
