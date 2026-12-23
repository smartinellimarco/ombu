; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; What takes capitals in an argument is a keyword of the command: PUBLIC, REQUIRED
((argument
  (unquoted_argument)) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]*$"))

[
  (bracket_argument)
  (quoted_argument)
] @string

(escape_sequence) @constant.character.escape

((argument
  (unquoted_argument)) @constant.numeric
  (#match? @constant.numeric "^[0-9]+([.][0-9]+)*$"))

((argument
  (unquoted_argument)) @constant.builtin.boolean
  (#match? @constant.builtin.boolean "^(?i)(on|off|yes|no|true|false|y|n|ignore|notfound|.*-notfound)$"))

; Commands: their names take any case
(normal_command
  (identifier) @function)

((normal_command
  (identifier) @function.builtin)
  (#match? @function.builtin "^(?i)(add_compile_definitions|add_compile_options|add_custom_command|add_custom_target|add_definitions|add_dependencies|add_executable|add_library|add_link_options|add_subdirectory|add_test|aux_source_directory|build_command|cmake_host_system_information|cmake_language|cmake_minimum_required|cmake_parse_arguments|cmake_path|cmake_policy|configure_file|create_test_sourcelist|ctest_build|ctest_configure|ctest_coverage|ctest_empty_binary_directory|ctest_memcheck|ctest_read_custom_files|ctest_run_script|ctest_sleep|ctest_start|ctest_submit|ctest_test|ctest_update|ctest_upload|define_property|enable_language|enable_testing|execute_process|export|file|find_file|find_library|find_package|find_path|find_program|fltk_wrap_ui|foreach|get_cmake_property|get_directory_property|get_filename_component|get_property|get_source_file_property|get_target_property|get_test_property|include|include_directories|include_external_msproject|include_guard|include_regular_expression|install|link_directories|link_libraries|list|load_cache|macro|mark_as_advanced|math|message|option|project|remove_definitions|separate_arguments|set_directory_properties|set_property|set_source_files_properties|set_target_properties|set_tests_properties|site_name|source_group|string|target_compile_definitions|target_compile_features|target_compile_options|target_include_directories|target_link_directories|target_link_libraries|target_link_options|target_precompile_headers|target_sources|try_compile|try_run|variable_watch|set|unset)$"
))

((normal_command
  (identifier) @keyword.control.repeat)
  (#match? @keyword.control.repeat "^(?i)(break|continue)$"))

((normal_command
  (identifier) @keyword.control.return)
  (#match? @keyword.control.return "^(?i)return$"))

((normal_command
  (identifier) @keyword.control.import)
  (#match? @keyword.control.import "^(?i)(add_subdirectory|find_package|include)$"))

; Variables: the one a command sets, and the ones read
((normal_command
  (identifier) @_command
  (argument_list
    .
    (argument
      (unquoted_argument)) @variable))
  (#match? @_command "^(?i)(option|set|set_property|unset)$"))

((normal_command
  (identifier) @_command
  (argument_list
    .
    (argument)
    .
    (argument
      (unquoted_argument)) @variable))
  (#match? @_command "^(?i)(list|math|string)$")
  (#match? @variable "[a-z_]"))

(foreach_command
  (argument_list
    .
    (argument
      (unquoted_argument)) @variable))

(variable) @variable

[
  "CACHE"
  "ENV"
] @namespace

; Definitions
(function_command
  (argument_list
    .
    (argument) @function
    (argument)* @variable.parameter))

(macro_command
  (argument_list
    .
    (argument) @function.macro
    (argument)* @variable.parameter))

((if_command
  (argument_list
    (argument) @keyword.operator))
  (#any-of? @keyword.operator "AND"
    "COMMAND" "DEFINED" "EQUAL" "EXISTS" "GREATER" "GREATER_EQUAL" "IN_LIST" "IS_ABSOLUTE" "IS_DIRECTORY"
    "IS_EXECUTABLE" "IS_NEWER_THAN" "IS_READABLE" "IS_SYMLINK" "IS_WRITABLE" "LESS" "LESS_EQUAL" "MATCHES"
    "NOT" "OR" "PATH_EQUAL" "POLICY" "STREQUAL" "STRGREATER" "STRGREATER_EQUAL" "STRLESS" "STRLESS_EQUAL"
    "TARGET" "TEST" "VERSION_EQUAL" "VERSION_GREATER" "VERSION_GREATER_EQUAL" "VERSION_LESS"
    "VERSION_LESS_EQUAL"))

((elseif_command
  (argument_list
    (argument) @keyword.operator))
  (#any-of? @keyword.operator "AND"
    "COMMAND" "DEFINED" "EQUAL" "EXISTS" "GREATER" "GREATER_EQUAL" "IN_LIST" "IS_ABSOLUTE" "IS_DIRECTORY"
    "IS_EXECUTABLE" "IS_NEWER_THAN" "IS_READABLE" "IS_SYMLINK" "IS_WRITABLE" "LESS" "LESS_EQUAL" "MATCHES"
    "NOT" "OR" "PATH_EQUAL" "POLICY" "STREQUAL" "STRGREATER" "STRGREATER_EQUAL" "STRLESS" "STRLESS_EQUAL"
    "TARGET" "TEST" "VERSION_EQUAL" "VERSION_GREATER" "VERSION_GREATER_EQUAL" "VERSION_LESS"
    "VERSION_LESS_EQUAL"))

((while_command
  (argument_list
    (argument) @keyword.operator))
  (#any-of? @keyword.operator "AND"
    "COMMAND" "DEFINED" "EQUAL" "EXISTS" "GREATER" "GREATER_EQUAL" "IN_LIST" "IS_ABSOLUTE" "IS_DIRECTORY"
    "IS_EXECUTABLE" "IS_NEWER_THAN" "IS_READABLE" "IS_SYMLINK" "IS_WRITABLE" "LESS" "LESS_EQUAL" "MATCHES"
    "NOT" "OR" "PATH_EQUAL" "POLICY" "STREQUAL" "STRGREATER" "STRGREATER_EQUAL" "STRLESS" "STRLESS_EQUAL"
    "TARGET" "TEST" "VERSION_EQUAL" "VERSION_GREATER" "VERSION_GREATER_EQUAL" "VERSION_LESS"
    "VERSION_LESS_EQUAL"))

((foreach_command
  (argument_list
    (argument) @keyword.control.repeat))
  (#any-of? @keyword.control.repeat "IN" "ITEMS" "LISTS" "RANGE" "ZIP_LISTS"))

; Keywords
[
  (else)
  (elseif)
  (endif)
  (if)
] @keyword.control.conditional

[
  (endforeach)
  (endwhile)
  (foreach)
  (while)
] @keyword.control.repeat

[
  (endfunction)
  (endmacro)
  (function)
  (macro)
] @keyword.function

[
  (block)
  (endblock)
] @keyword

(line_comment) @comment.line

(bracket_comment) @comment.block

((source_file
  .
  (line_comment) @keyword.directive)
  (#match? @keyword.directive "^#!"))

"$" @punctuation.special

[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

(normal_var
  [
    "{"
    "}"
  ] @punctuation.special)

(env_var
  [
    "{"
    "}"
  ] @punctuation.special)

(cache_var
  [
    "{"
    "}"
  ] @punctuation.special)
