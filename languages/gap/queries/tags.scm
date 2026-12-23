(assignment_statement
  left: (identifier) @name
  right: [
    (atomic_function)
    (function)
    (lambda)
  ]) @definition.function

(source_file
  (assignment_statement
    left: (identifier) @name
    right: (_) @_value) @definition.constant
  (#not-kind-eq? @_value "atomic_function" "function" "lambda"))

((call
  function: (identifier) @_declares
  arguments: (argument_list
    .
    argument: [
      (identifier) @name
      (string
        (string_content) @name)
    ])) @definition.function
  (#match? @_declares
    "^(Declare(Attribute|Constructor|GlobalFunction|Operation|Property|Synonym)|InstallGlobalFunction|InstallMethod|InstallOtherMethod)"))

((call
  function: (identifier) @_declares
  arguments: (argument_list
    .
    argument: (string
      (string_content) @name))) @definition.class
  (#match? @_declares "^Declare(Category|Filter|Representation)"))

((call
  function: (identifier) @_declares
  arguments: (argument_list
    .
    argument: (string
      (string_content) @name))) @definition.constant
  (#match? @_declares "^(BindGlobal|Declare(GlobalName|GlobalVariable|InfoClass))$"))
