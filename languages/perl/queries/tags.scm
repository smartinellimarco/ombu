; From Helix (MPL-2.0).

(subroutine_declaration_statement
  name: (bareword) @name) @definition.function

(method_declaration_statement
  name: (bareword) @name) @definition.method

(package_statement
  name: (package) @name) @definition.module

(class_statement
  name: (package) @name) @definition.class
