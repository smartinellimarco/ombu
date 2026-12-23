; From Helix (MPL-2.0).

(unison
  (term_declaration
    (term_definition
      name: (regular_identifier) @name)) @definition.function)

(type_declaration
  (type_constructor
    (type_name
      (regular_identifier) @name))) @definition.type

(ability_declaration
  (ability_name
    (regular_identifier) @name)) @definition.interface
