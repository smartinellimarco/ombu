; inherits: hlsl

(function_declaration
  name: (identifier) @name) @definition.function

(interface_specifier
  name: (_) @name) @definition.interface

(extension_specifier
  name: (_) @name) @definition.class

(typealias_declaration
  name: (type_identifier) @name) @definition.type

(associatedtype_declaration
  name: (type_identifier) @name) @definition.type

(property_declaration
  name: (identifier) @name) @definition.field
