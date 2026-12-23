(program
  name: (identifier) @name) @definition.module

(state_set
  name: (identifier) @name) @definition.class

(state
  name: (identifier) @name) @definition.function

(funcdef
  (declarator
    (function_declarator
      declarator: (identifier) @name))) @definition.function

(funcdef
  (declarator
    (pointer_declarator
      (function_declarator
        declarator: (identifier) @name)))) @definition.function

(structdef
  name: (identifier) @name) @definition.struct

(preproc_def
  name: (identifier) @name) @definition.constant

(preproc_function_def
  name: (identifier) @name) @definition.macro
