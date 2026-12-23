(source_file
  (operatorunit
    .
    (identifier) @name
    .
    "=") @definition.variable)

((normal_command
  command: (identifier) @_command
  .
  "("
  .
  (variableunit
    (string) @name)) @definition.module
  (#any-of? @_command "custom_target"
    "executable" "library" "project" "run_target" "shared_library" "shared_module" "static_library"
    "both_libraries"))
