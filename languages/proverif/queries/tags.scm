[
  (function_declaration
    name: (_) @name)
  (letfun_declaration
    name: (_) @name)
  (predicate_declaration
    name: (_) @name)
  (process_declaration
    name: (_) @name)
] @definition.function

(macro_definition
  name: (_) @name) @definition.macro

(type_declaration
  name: (_) @name) @definition.type

(table_declaration
  name: (_) @name) @definition.struct

(event_declaration
  name: (_) @name) @definition.event

[
  (const_declaration
    name: (_) @name)
  (free_declaration
    name: (_) @name)
  (channel_declaration
    name: (_) @name)
] @definition.constant
