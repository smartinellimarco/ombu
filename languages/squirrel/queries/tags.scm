(class_declaration
  "class"
  .
  (identifier) @name) @definition.class

(enum_declaration
  "enum"
  .
  (identifier) @name) @definition.enum

(const_declaration
  "const"
  .
  (identifier) @name) @definition.constant

((function_declaration
  (identifier) @name
  .
  "(") @definition.function
  (#not-has-parent? @definition.function "member_declaration" "table_slot"))

(member_declaration
  (function_declaration
    (identifier) @name
    .
    "(")) @definition.method

(member_declaration
  "constructor" @name) @definition.constructor

(table_slot
  (function_declaration
    (identifier) @name
    .
    "(")) @definition.method

(member_declaration
  (identifier) @name
  .
  "=") @definition.field
