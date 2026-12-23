(source_line
  (label
    name: (word) @name)) @definition.function

[
  (preproc_function_def
    name: (word) @name)
  (preproc_multiline_macro
    name: (word) @name)
] @definition.macro

(struc_declaration
  name: (word) @name) @definition.struct
