(constructor_decl
  name: (_) @name) @definition.function

(function_decl
  name: (_) @name) @definition.function

(predicate_decl
  name: (_) @name) @definition.function

(value_decl
  name: (_) @name) @definition.constant

(type_decl
  names: (identifier_list
    [
      (escaped_identifier)
      (identifier)
    ] @name)) @definition.type

(named_block
  name: [
    (escaped_identifier)
    (identifier)
  ] @name) @definition.module
