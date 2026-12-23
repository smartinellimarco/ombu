(section
  .
  (NAME) @name) @definition.module

(memory_spec
  .
  (NAME) @name) @definition.constant

((assignment
  .
  (NAME) @name) @definition.variable
  (#not-eq? @name "."))
