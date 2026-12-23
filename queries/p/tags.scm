[
  (impl_machine_decl
    name: (identifier) @name)
  (spec_machine_decl
    name: (identifier) @name)
] @definition.class

[
  (foreign_fun_decl
    name: (identifier) @name)
  (p_fun_decl
    name: (identifier) @name)
  (pure_decl
    name: (identifier) @name)
  (safety_test_decl
    test_name: (identifier) @name)
  (refinement_test_decl
    test_name: (identifier) @name)
] @definition.function

(enum_type_def_decl
  name: (identifier) @name) @definition.enum

(type_def_decl
  name: (identifier) @name) @definition.type

(event_decl
  name: (identifier) @name) @definition.constant

(state_decl
  name: (identifier) @name) @definition.method

(named_module_decl
  name: (identifier) @name) @definition.module
