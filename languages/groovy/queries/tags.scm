(class_declaration
  name: (_) @name) @definition.class

(record_declaration
  name: (_) @name) @definition.class

(enum_declaration
  name: (_) @name) @definition.enum

(interface_declaration
  name: (_) @name) @definition.interface

(trait_declaration
  name: (_) @name) @definition.interface

(annotation_declaration
  name: (_) @name) @definition.interface

(source_file
  (method_declaration
    name: (_) @name) @definition.function)

(class_body
  (method_declaration
    name: (_) @name) @definition.method)

(constructor_declaration
  name: (_) @name) @definition.method

(class_body
  (variable_declaration
    (variable
      name: (_) @name)) @definition.field)

(enum_constant
  name: (_) @name) @definition.constant

; `task foo {}` of Gradle, and `stage('foo') {}` of Jenkins
((command_expression
  function: (identifier) @_function
  arguments: (arguments
    .
    [
      (call_expression
        function: (call_expression
          function: (identifier) @name))
      (call_expression
        function: (identifier) @name
        argument: (_))
    ])) @definition.function
  (#eq? @_function "task"))

((call_expression
  function: (call_expression
    function: (identifier) @_function
    arguments: (arguments
      .
      (string
        (string_content) @name)))) @definition.function
  (#eq? @_function "stage"))
