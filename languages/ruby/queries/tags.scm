; From Helix (MPL-2.0).

(method
  name: (_) @name) @definition.method

(singleton_method
  name: (_) @name) @definition.method

(alias
  name: (_) @name) @definition.method

(class
  name: (_) @name) @definition.class

(singleton_class
  value: (_) @name) @definition.class

(module
  name: (_) @name) @definition.module

(assignment
  left: (constant) @name) @definition.constant
