; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Names
(value
  (identifier) @variable)

(assignment
  name: (identifier) @variable)

(unexport
  name: (identifier) @variable)

(shell_variable_name) @variable

(function_decl_parameters
  (identifier) @variable.parameter)

(recipe_parameter
  name: (identifier) @variable.parameter)

(attribute_named_parameter
  name: (identifier) @variable.parameter)

(recipe
  name: (identifier) @function)

(recipe_dependency
  name: (identifier) @function)

(alias
  alias_name: (identifier) @function)

(alias
  name: (identifier) @function)

(function
  name: (identifier) @function)

(function_call
  name: (identifier) @function)

((function_call
  name: (identifier) @function.builtin)
  (#any-of? @function.builtin "absolute_path"
    "append" "arch" "blake3" "blake3_file" "cache_directory" "canonicalize" "capitalize" "choose" "clean"
    "config_directory" "config_local_directory" "data_directory" "data_local_directory" "datetime"
    "datetime_utc" "encode_uri_component" "env" "env_var" "env_var_or_default" "error"
    "executable_directory" "extension" "file_name" "file_stem" "home_directory" "invocation_directory"
    "invocation_directory_native" "is_dependency" "join" "just_executable" "just_pid" "justfile"
    "justfile_directory" "kebabcase" "lowercamelcase" "lowercase" "module_directory" "module_file"
    "num_cpus" "os" "os_family" "parent_directory" "path_exists" "prepend" "quote" "read" "replace"
    "replace_regex" "require" "semver_matches" "sha256" "sha256_file" "shell" "shoutykebabcase"
    "shoutysnakecase" "snakecase" "source_directory" "source_file" "style" "titlecase" "trim" "trim_end"
    "trim_end_match" "trim_end_matches" "trim_start" "trim_start_match" "trim_start_matches"
    "uppercamelcase" "uppercase" "uuid" "which" "without_extension"))

(mod
  name: (identifier) @namespace)

(module_path
  name: (identifier) @namespace)

(setting
  name: _ @variable.other.member)

(attribute
  name: (identifier) @attribute)

; Literals
[
  (external_command)
  (string)
] @string

(regex) @string.regexp

[
  (escape_sequence)
  (escape_variable_end)
] @constant.character.escape

(import
  (path) @string.special.path)

(mod
  (path) @string.special.path)

(boolean) @constant.builtin.boolean

(comment) @comment.line

[
  (shebang_line)
  (shebang_shell)
] @keyword.directive

; Keywords
[
  "alias"
  "eager"
  "set"
] @keyword

"assert" @function.builtin

[
  "export"
  "unexport"
] @keyword.storage.modifier

[
  "import"
  "mod"
] @keyword.control.import

[
  "else"
  "if"
] @keyword.control.conditional

; Signs
[
  "!="
  "!~"
  "&&"
  "+"
  "/"
  ":="
  "="
  "=="
  "=~"
  "||"
] @operator

(variadic_parameter
  [
    "*"
    "+"
  ] @operator)

(recipe
  [
    "&&"
    "@"
  ] @operator)

(recipe_parameter
  "$" @operator)

[
  ","
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  "`"
  "```"
  "{{"
  "}}"
] @punctuation.special

(shell_expanded_string
  [
    (expansion_long_end)
    (expansion_long_middle)
    (expansion_long_start)
    (expansion_short_start)
  ] @punctuation.special)

(interpolation
  [
    "{{"
    "}}"
  ] @punctuation.special)
