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
  [
    (word) @string.special.path
    (concatenation
      (word) @string.special.path)
  ])

(targets
  [
    (word) @function
    (concatenation
      (word) @function)
  ])

; The names with a dot, of GNU and of BSD make
([
  (prerequisites
    (word) @constant.builtin)
  (targets
    (word) @constant.builtin)
]
  (#any-of? @constant.builtin
    ".BEGIN" ".DEFAULT" ".DELETE_ON_ERROR" ".END" ".ERROR" ".EXEC" ".EXPORT_ALL_VARIABLES" ".IGNORE" ".INTERMEDIATE"
    ".INTERRUPT" ".INVISIBLE" ".JOIN" ".LOW_RESOLUTION_TIME" ".MADE" ".MAIN" ".MAKE" ".MAKEFLAGS" ".META"
    ".NOMETA" ".NOPATH" ".NOTINTERMEDIATE" ".NOTMAIN" ".NOTPARALLEL" ".NO_PARALLEL" ".NULL" ".OBJDIR" ".ONESHELL"
    ".OPTIONAL" ".ORDER" ".PATH" ".PHONY" ".POSIX" ".PRECIOUS" ".READONLY" ".RECURSIVE" ".SECONDARY"
    ".SECONDEXPANSION" ".SHELL" ".SILENT" ".STALE" ".SUFFIXES" ".SYSPATH" ".USE" ".USEBEFORE" ".WAIT" ".WARN"))

(rule
  target: (pattern_list
    (word) @string.regexp))

(rule
  prerequisite: (pattern_list
    (word) @string.regexp))

[
  (include_directive
    filenames: (list
      (word) @string.special.path))
  (load_directive
    filenames: (list
      (word) @string.special.path))
  (paths
    (word) @string.special.path)
]

(vpath_directive
  pattern: (word) @string.regexp)

((bsd_directive
  directive: _ @_directive
  value: (text) @string.special.path)
  (#match? @_directive "include$"))

(archive
  archive: (word) @string.special.path)

((word) @string.regexp
  (#match? @string.regexp "[%*?]"))

; Variables

(variable_assignment
  name: [
    (word) @variable
    (concatenation
      (word) @variable)
  ])

(shell_assignment
  name: (word) @variable)

(define_directive
  name: [
    (word) @variable
    (concatenation
      (word) @variable)
  ])

(undefine_directive
  variable: (word) @variable)

(export_directive
  variables: (list
    (word) @variable))

(unexport_directive
  variables: (list
    (word) @variable))

[
  (ifdef_directive
    variable: (word) @variable)
  (ifndef_directive
    variable: (word) @variable)
  (if_directive
    variable: (word) @variable)
  (bsd_for
    variable: (word) @variable)
]

(condition
  (word) @string)

; `else A` and `endif A` of automake
[
  (conditional
    variable: (word) @variable)
  (else_directive
    variable: (word) @variable)
]

(variable_reference
  (word) @variable)

(substitution_reference
  text: (word) @variable)

([
  (bsd_conditional
    _ @_directive
    condition: (condition
      (word) @variable))
  (bsd_elif
    _ @_directive
    condition: (condition
      (word) @variable))
]
  (#match? @_directive "def$"))

((bsd_directive
  directive: _ @_directive
  value: (text) @variable)
  (#match? @_directive "undef$|export"))

; `${A:M*.c:S/a/b/}` of BSD make
(modifier) @string.regexp

(modifier
  (word) @string.regexp)

(condition_call
  function: _ @function.builtin)

((condition_call
  function: _ @_name
  argument: [
    (word) @variable
    (concatenation
      (word) @variable)
  ])
  (#any-of? @_name "defined" "empty"))

((condition_call
  function: _ @_name
  argument: [
    (word) @string.special.path
    (concatenation
      (word) @string.special.path)
  ])
  (#eq? @_name "exists"))

((condition_call
  function: _ @_name
  argument: [
    (word) @function
    (concatenation
      (word) @function)
  ])
  (#any-of? @_name "commands" "make" "target"))

((word) @variable.builtin
  (#any-of? @variable.builtin
    ".ALLSRC" ".ALLTARGETS" ".ARCHIVE" ".CURDIR" ".DEFAULT_GOAL" ".EXTRA_PREREQS" ".FEATURES" ".IMPSRC"
    ".INCLUDED_FROM_DIR" ".INCLUDED_FROM_FILE" ".INCLUDE_DIRS" ".LIBPATTERNS" ".LOADED" ".MAKE"
    ".MAKE.DEPENDFILE" ".MAKE.EXPORTED" ".MAKE.JOBS" ".MAKE.LEVEL" ".MAKE.MAKEFILES" ".MAKE.MODE"
    ".MAKEFLAGS" ".MAKEOVERRIDES" ".MEMBER" ".OBJDIR" ".OODATE" ".OS" ".PARSEDIR" ".PARSEFILE" ".PATH"
    ".PREFIX" ".RECIPEPREFIX" ".SHELL" ".SHELLFLAGS" ".SHELLSTATUS" ".TARGET" ".TARGETS" ".VARIABLES"
    ".newline" "AR" "ARFLAGS" "AS" "ASFLAGS" "CC" "CFLAGS" "CO" "COFLAGS" "CPP" "CPPFLAGS" "CTANGLE"
    "CURDIR" "CWEAVE" "CXX" "CXXFLAGS" "FC" "FFLAGS" "GET" "GFLAGS" "GNUMAKEFLAGS" "LDFLAGS" "LDLIBS" "LEX"
    "LFLAGS" "LINT" "LINTFLAGS" "LOADLIBES" "M2C" "MAKE" "MAKECMDGOALS" "MAKEFILES" "MAKEFILE_LIST"
    "MAKEFLAGS" "MAKEINFO" "MAKELEVEL" "MAKEOVERRIDES" "MAKESHELL" "MAKE_COMMAND" "MAKE_HOST"
    "MAKE_RESTARTS" "MAKE_TERMERR" "MAKE_TERMOUT" "MAKE_VERSION" "MFLAGS" "NORMAL_INSTALL"
    "NORMAL_UNINSTALL" "PC" "PFLAGS" "POST_INSTALL" "POST_UNINSTALL" "PRE_INSTALL" "PRE_UNINSTALL" "RFLAGS"
    "RM" "SHELL" "SUFFIXES" "TANGLE" "TEX" "TEXI2DVI" "WEAVE" "YACC" "YFLAGS")
  (#has-parent? @variable.builtin
    "condition_call" "ifdef_directive" "ifndef_directive" "shell_assignment" "substitution_reference"
    "variable_assignment" "variable_reference"))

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
  "&::"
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
  ":::="
  "?="
  "+="
  "!="
] @operator

; A rule of BSD make that is always run
(rule
  "!" @punctuation.delimiter)

(condition
  [
    "!"
    "!="
    "&&"
    "<"
    "<="
    "=="
    ">"
    ">="
    "||"
  ] @operator)

(if_directive
  "!" @operator)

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
  "if"
  ".if"
  ".elif"
  ".else"
  ".endif"
] @keyword.control.conditional

; The function is one of the others
(function_call
  function: "if" @function.builtin)

[
  ".endfor"
  ".for"
  "in"
] @keyword.control.repeat

[
  ".error"
  ".export"
  ".undef"
] @keyword

[
  "-include"
  "-load"
  ".include"
  "include"
  "load"
  "sinclude"
] @keyword.control.import
