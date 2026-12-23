(macro_definition
  name: (identifier) @name) @definition.macro

(package
  name: (identifier) @name) @definition.module

[
  (section_prep)
  (section_build)
  (section_install)
  (section_check)
] @name @definition.section
