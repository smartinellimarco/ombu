; Preamble
[
  (tag)
  (dependency_tag)
] @attribute

(preamble_tag
  (word) @string)

(package_tag
  (word) @string)

[
  (url)
  (url_with_macro)
] @string.special.url

[
  (file)
  (path)
  (directory)
] @string.special.path

[
  (dependency
    name: (word) @namespace)
  (qualified_dependency
    name: (word) @namespace)
  (version_dependency
    name: (word) @namespace)
]

[
  (package
    name: (identifier) @namespace)
  (description
    name: (identifier) @namespace)
  (runtime_scriptlet
    name: (identifier) @namespace)
]

(integer) @constant.numeric.integer

[
  (float)
  (version)
  (version_literal)
  (dependency_version_string)
] @constant.numeric.float

(quoted_string) @string

(escape_sequence) @constant.character.escape

(escaped_percent) @constant.character.escape

(arch
  (identifier) @constant.builtin)

(os
  (identifier) @constant.builtin)

; Macros
(macro_definition
  [
    "define"
    "global"
  ] @keyword.directive)

(macro_definition
  name: (identifier) @function.macro)

(macro_undefinition
  (identifier) @function.macro)

(macro_definition
  (word) @string)

(parametric_options) @variable.parameter

[
  (macro_expansion
    (identifier) @function.macro)
  (conditional_expansion
    (identifier) @function.macro)
]

[
  (builtin)
  (simple_macro)
  (special_macro)
  (patch_legacy_token
    (builtin))
] @function.builtin

(macro_undefinition
  (builtin) @keyword.directive)

(special_variable_name) @variable.builtin

[
  (macro_option)
  (macro_option_terminator)
] @variable.parameter

[
  (macro_expansion
    [
      "%{"
      "}"
    ] @punctuation.special)
  (macro_simple_expansion
    "%" @punctuation.special)
  (macro_shell_expansion
    [
      "%("
      ")"
    ] @punctuation.special)
  (macro_expression
    [
      "%["
      "]"
    ] @punctuation.special)
]

[
  (macro_definition
    "%" @keyword.directive)
  (macro_undefinition
    "%" @keyword.directive)
]

(setup_macro
  "%" @punctuation.special)

(patch_macro
  "%" @punctuation.special)

; Sections
[
  (section_prep)
  (section_generate_buildrequires)
  (section_conf)
  (section_build)
  (section_install)
  (section_check)
  (section_clean)
] @markup.heading

[
  "%changelog"
  "%description"
  "%files"
  "%filetriggerin"
  "%filetriggerpostun"
  "%filetriggerun"
  "%package"
  "%patchlist"
  "%post"
  "%posttrans"
  "%postun"
  "%postuntrans"
  "%pre"
  "%pretrans"
  "%preun"
  "%preuntrans"
  "%sourcelist"
  "%transfiletriggerin"
  "%transfiletriggerpostun"
  "%transfiletriggerun"
  "%triggerin"
  "%triggerpostun"
  "%triggerprein"
  "%triggerun"
] @markup.heading

(verify
  "%verify" @markup.heading)

[
  "-n"
  "-p"
  "-f"
  "-l"
] @variable.parameter

(interpreter_program) @string.special.path

; Files
[
  "%artifact"
  "%attr"
  "%caps"
  "%config"
  "%defattr"
  "%dir"
  "%doc"
  "%docdir"
  "%exclude"
  "%ghost"
  "%license"
  "%missingok"
  "%readme"
] @attribute

(config_option) @variable.parameter

; Conditions
[
  "%elif"
  "%elifarch"
  "%elifos"
  "%else"
  "%endif"
  "%if"
  "%ifarch"
  "%ifnarch"
  "%ifnos"
  "%ifos"
] @keyword.control.conditional

[
  "and"
  "defined"
  "if"
  "not"
  "or"
  "undefined"
  "unless"
  "with"
  "without"
] @keyword.operator

[
  "!"
  "!="
  "&&"
  "*"
  "+"
  "/"
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  "||"
] @operator

(negation_operator) @operator

(conditional_expansion
  "?" @operator)

; Changelog
(changelog_entry
  "*" @markup.list.unnumbered)

(changelog_date) @string.special

(changelog_author) @string

(email) @markup.link.url

(changelog_version) @constant.numeric.float

(changelog_entry
  "-" @markup.list.unnumbered)

(changelog_header
  "-" @punctuation.delimiter)

[
  ","
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

[
  (macro_expansion
    "}" @punctuation.special)
  (macro_shell_expansion
    ")" @punctuation.special)
]

(line_continuation) @constant.character.escape

(comment) @comment.line
