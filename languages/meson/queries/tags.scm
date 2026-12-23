(source_file
  (assignment
    left: (identifier) @name
    "=") @definition.variable)

((call
  function: (identifier) @_command
  arguments: (arguments
    .
    (string) @name)) @definition.module
  (#any-of? @_command "both_libraries" "custom_target" "executable" "library" "project" "run_target"
    "shared_library" "shared_module" "static_library"))
