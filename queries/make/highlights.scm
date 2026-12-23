; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; What a value or a recipe says

[
  (raw_text)
  (string)
  (text)
] @string

(comment) @comment.line

(escape) @constant.character.escape

; Rules. What a rule makes has the color of a function, and so where another one needs it.

(prerequisites
  (word) @string.special.path)

(targets
  (word) @function)

((targets
  (word) @constant.builtin)
  (#any-of? @constant.builtin
    ".DEFAULT" ".DELETE_ON_ERROR" ".EXPORT_ALL_VARIABLES" ".IGNORE" ".INTERMEDIATE"
    ".LOW_RESOLUTION_TIME" ".NOTPARALLEL" ".ONESHELL" ".PHONY" ".POSIX" ".PRECIOUS" ".SECONDARY"
    ".SECONDEXPANSION" ".SILENT" ".SUFFIXES"))

(rule
  target: (pattern_list
    (word) @string.regexp))

(rule
  prerequisite: (pattern_list
    (word) @string.regexp))

(include_directive
  filenames: (list
    (word) @string.special.path))

(archive
  archive: (word) @string.special.path)

((word) @string.regexp
  (#match? @string.regexp "[%*?]"))

; Variables

(variable_assignment
  name: (word) @variable)

(shell_assignment
  name: (word) @variable)

(define_directive
  name: (word) @variable)

(undefine_directive
  variable: (word) @variable)

(export_directive
  variables: (list
    (word) @variable))

(unexport_directive
  variables: (list
    (word) @variable))

(ifdef_directive
  variable: (word) @variable)

(ifndef_directive
  variable: (word) @variable)

(variable_reference
  (word) @variable)

(substitution_reference
  text: (word) @variable)

((word) @variable.builtin
  (#any-of? @variable.builtin
    ".DEFAULT_GOAL" ".EXTRA_PREREQS" ".EXTRA_PREREQS.VARIABLES" ".FEATURES" ".INCLUDE_DIRS"
    ".LOADED" ".RECIPEPREFIX" "AR" "ARFLAGS" "AS" "ASFLAGS" "CC" "CFLAGS" "CO" "COFLAGS" "CPP"
    "CPPFLAGS" "CTANGLE" "CWEAVE" "CXX" "CXXFLAGS" "FC" "FFLAGS" "GET" "GFLAGS" "LDFLAGS" "LDLIBS"
    "LEX" "LFLAGS" "LINT" "LINTFLAGS" "M2C" "MAKEFILE_LIST" "MAKEINFO" "MAKE_RESTARTS"
    "MAKE_TERMERR" "MAKE_TERMOUT" "NORMAL_INSTALL" "NORMAL_UNINSTALL" "PC" "PFLAGS" "POST_INSTALL"
    "POST_UNINSTALL" "PRE_INSTALL" "PRE_UNINSTALL" "RFLAGS" "RM" "TANGLE" "TEX" "TEXI2DVI" "WEAVE"
    "YACC" "YFLAGS")
  (#has-parent? @variable.builtin "shell_assignment" "variable_assignment" "variable_reference"))

(automatic_variable) @variable.builtin

[
  "VPATH"
  ".RECIPEPREFIX"
] @variable.builtin

[
  (ifeq_directive
    (word) @string)
  (ifneq_directive
    (word) @string)
]

; Functions

(function_call
  function: _ @function.builtin)

(shell_function
  function: _ @function.builtin)

; Signs

[
  ":"
  "&:"
  "::"
  "|"
  ";"
  ","
] @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

[
  "$"
  "$$"
] @punctuation.special

[
  "="
  ":="
  "::="
  "?="
  "+="
  "!="
] @operator

(recipe_line
  [
    "@"
    "-"
    "+"
  ] @operator)

; Keywords

[
  "define"
  "endef"
  "undefine"
  "vpath"
] @keyword

[
  "export"
  "override"
  "private"
  "unexport"
] @keyword.storage.modifier

[
  "else"
  "endif"
  "ifdef"
  "ifeq"
  "ifndef"
  "ifneq"
] @keyword.control.conditional

(else_directive) @keyword.control.conditional

[
  "-include"
  "include"
  "sinclude"
] @keyword.control.import
