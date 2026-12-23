(node
  label: (identifier) @name) @definition.module

(node
  !label
  name: (_) @name) @definition.module

(preproc_def
  name: (identifier) @name) @definition.macro

(preproc_function_def
  name: (identifier) @name) @definition.macro
