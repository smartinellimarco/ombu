; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @variable.builtin
  (#any-of? @variable.builtin "current_cpu"
    "current_os" "current_toolchain" "default_toolchain" "gn_version" "host_cpu" "host_os" "invoker"
    "python_path" "root_build_dir" "root_gen_dir" "root_out_dir" "target_cpu" "target_gen_dir"
    "target_name" "target_os" "target_out_dir"))

(scope_access
  field: (identifier) @variable.other.member)

; What makes targets, and what is built in
(call_expression
  function: (identifier) @function)

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "action"
    "action_foreach" "assert" "bundle_data" "config" "copy" "create_bundle" "declare_args" "defined"
    "exec_script" "executable" "filter_exclude" "filter_include" "forward_variables_from" "generated_file"
    "get_label_info" "get_path_info" "get_target_outputs" "getenv" "group" "label_matches"
    "loadable_module" "not_needed" "path_exists" "pool" "print" "process_file_template" "read_file"
    "rebase_path" "rust_library" "rust_proc_macro" "set_default_toolchain" "set_defaults" "shared_library"
    "source_set" "split_list" "static_library" "string_join" "string_replace" "string_split" "tool"
    "toolchain" "write_file"))

((call_expression
  function: (identifier) @keyword.function)
  (#eq? @keyword.function "template"))

; Literals
(string) @string

(import_statement
  (primary_expression
    (string) @string.special.path))

(import_statement
  (primary_expression
    (string
      (string_content) @string.special.path)))

(escape_sequence) @constant.character.escape

[
  (hex)
  (integer)
] @constant.numeric.integer

(boolean) @constant.builtin.boolean

; Keywords
"import" @keyword.control.import

"foreach" @keyword.control.repeat

[
  "else"
  "if"
] @keyword.control.conditional

; Signs
[
  "!"
  "!="
  "&&"
  "+"
  "+="
  "-"
  "-="
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  "||"
] @operator

[
  ","
  "."
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(expansion
  [
    "$"
    "${"
    "}"
  ] @punctuation.special)

(comment) @comment.line
