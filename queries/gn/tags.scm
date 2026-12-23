((call_expression
  function: (identifier) @_template
  (primary_expression
    (string
      (string_content) @name))) @definition.function
  (#eq? @_template "template"))

((call_expression
  function: (identifier) @_target
  (primary_expression
    (string
      (string_content) @name))) @definition.module
  (#not-any-of? @_target "assert"
    "defined" "print" "template" "read_file" "rebase_path" "get_label_info" "get_path_info"
    "string_replace" "exec_script"))
