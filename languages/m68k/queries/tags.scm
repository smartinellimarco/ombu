(macro_definition
  name: (symbol) @name) @definition.macro

; The ones with a dot are of the label before them.
((label
  name: (symbol) @name) @definition.function
  (#not-match? @name "^[.]"))

(external_label
  name: (symbol) @name) @definition.function

(offset_definition
  name: (symbol) @name) @definition.constant

(register_definition
  name: (symbol) @name) @definition.constant

(register_list_definition
  name: (symbol) @name) @definition.constant

(symbol_assignment
  name: (symbol) @name) @definition.constant

(symbol_definition
  name: (symbol) @name) @definition.constant

(section
  name: (symbol) @name) @definition.module
