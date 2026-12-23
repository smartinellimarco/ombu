(entity_declaration
  entity: (_) @name) @definition.class

(architecture_definition
  architecture: (_) @name) @definition.class

(component_declaration
  component: (_) @name) @definition.class

(package_declaration
  package: (_) @name) @definition.module

(package_definition
  package: (_) @name) @definition.module

(configuration_declaration
  configuration: (_) @name) @definition.module

(subprogram_definition
  (function_specification
    function: (_) @name)) @definition.function

(subprogram_declaration
  (function_specification
    function: (_) @name)) @definition.function

(subprogram_definition
  (procedure_specification
    procedure: (_) @name)) @definition.function

(subprogram_declaration
  (procedure_specification
    procedure: (_) @name)) @definition.function

(process_statement
  (label_declaration
    (label) @name)) @definition.function

(type_declaration
  type: (_) @name) @definition.type

(subtype_declaration
  type: (_) @name) @definition.type

(constant_declaration
  (identifier_list
    (_) @name)) @definition.constant
