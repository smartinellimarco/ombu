(nonterminal
  name: (_) @name) @definition.function

(associated_type
  "type"
  .
  (type_identifier) @name) @definition.type

(enum
  [
    (type_identifier) @name
    (generic_type
      (type_identifier) @name)
  ]) @definition.enum
