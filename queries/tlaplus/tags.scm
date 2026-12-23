(module
  name: (_) @name) @definition.module

(operator_definition
  name: (identifier) @name) @definition.function

(function_definition
  name: (identifier) @name) @definition.function

(module_definition
  name: (identifier) @name) @definition.module

(theorem
  name: (identifier) @name) @definition.constant

(pcal_algorithm
  name: (identifier) @name) @definition.module

(pcal_macro
  (pcal_macro_decl
    name: (identifier) @name)) @definition.macro

(pcal_procedure
  (pcal_proc_decl
    name: (identifier) @name)) @definition.function

(pcal_process
  name: (identifier) @name) @definition.function
