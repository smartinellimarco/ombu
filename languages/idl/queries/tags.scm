(module_dcl
  (identifier) @name) @definition.module

(template_module_dcl
  (identifier) @name) @definition.module

(struct_def
  (identifier) @name) @definition.struct

(union_def
  (identifier) @name) @definition.union

(except_dcl
  (identifier) @name) @definition.class

[
  (bitmask_dcl
    (identifier) @name)
  (enum_dcl
    (identifier) @name)
] @definition.enum

(bitset_dcl
  (identifier) @name) @definition.struct

[
  (component_def
    (component_header
      (identifier) @name))
  (connector_dcl
    (connector_header
      (identifier) @name))
  (event_abs_def
    (identifier) @name)
  (event_def
    (event_header
      (identifier) @name))
  (home_dcl
    (home_header
      (identifier) @name))
  (porttype_def
    (identifier) @name)
  (value_abs_def
    (identifier) @name)
  (value_def
    (value_header
      (identifier) @name))
] @definition.class

(interface_def
  (interface_header
    (identifier) @name)) @definition.interface

(annotation_dcl
  (identifier) @name) @definition.interface

(typedef_dcl
  (type_declarator
    (any_declarators
      (any_declarator
        [
          (array_declarator
            (identifier) @name)
          (simple_declarator
            (identifier) @name)
        ])))) @definition.type

(const_dcl
  (identifier) @name) @definition.constant

[
  (factory_dcl
    (identifier) @name)
  (finder_dcl
    (identifier) @name)
  (init_dcl
    (identifier) @name)
  (op_dcl
    (identifier) @name)
  (op_oneway_dcl
    (identifier) @name)
] @definition.method
