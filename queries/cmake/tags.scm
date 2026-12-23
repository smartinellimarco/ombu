(function_def
  (function_command
    (argument_list
      .
      (argument) @name))) @definition.function

(macro_def
  (macro_command
    (argument_list
      .
      (argument) @name))) @definition.macro

((normal_command
  (identifier) @_command
  (argument_list
    .
    (argument) @name)) @definition.module
  (#match? @_command "^(?i)(add_custom_target|add_executable|add_library)$"))
