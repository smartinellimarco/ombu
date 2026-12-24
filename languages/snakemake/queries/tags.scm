; inherits: python
(rule_definition
  name: (identifier) @name) @definition.class

(module_definition
  name: (identifier) @name) @definition.module

(rule_import
  alias: (rule_pattern) @name) @definition.class
