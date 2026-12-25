; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
 (#set! injection.language "comment"))

([
  (shell_command)
  (shell_text)
] @injection.content
  (#set! injection.include-unnamed-children)
  (#set! injection.language "bash"))

; A variable can have what a recipe runs: `cmd_cc = $(CC) -c $<`, as the kernel calls them, or lines of the shell
((variable_assignment
  name: (_) @_name
  value: (text) @injection.content)
  (#match? @_name "^cmd_")
  (#set! injection.include-unnamed-children)
  (#set! injection.language "bash"))

((variable_assignment
  name: (_) @_name
  value: (text) @injection.content)
  (#not-match? @_name "(?i)descr|help|licen[cs]e|message")
  (#not-match? @injection.content "^\\s*;")
  (#match? @injection.content "(;|&&|[|][|]|\\bthen|\\bdo)[ \\t]*\\\\\r?\n")
  (#set! injection.include-unnamed-children)
  (#set! injection.language "bash"))

; What a `define` has is read again where it is put: for `$(eval $(call …))`, where a $$ is a $
((define_directive
  name: (_) @_name
  value: (raw_text) @injection.content)
  (#not-match? @_name "[dD]escription$|[hH]elp(text)?$|/config$")
  (#not-match? @injection.content "^\\s*(#!|\")")
  (#match? @injection.content "(^|[^\\\\]\n)[ \\t]*[^\\s=:#]+([ \\t]*([:?+]|::)=|[ \\t]+=[ \\t])|(^|[^\\\\]\n) *[^\\s=:#]+=|(^|\n)[^\\s:=#][^:=#\n]*::?([ \\t\n]|$)|\\$\\$\\$\\$[({A-Za-z_]|\\$\\$+\\((call|error|eval|foreach|if|info|warning)\\b")
  (#set! injection.include-unnamed-children)
  (#set! injection.language "make"))

; or once, as the lines of a recipe or as what a function answers
((define_directive
  name: (_) @_name
  value: (raw_text) @injection.content)
  (#not-match? @_name "[dD]escription$|[hH]elp(text)?$|/config$")
  (#not-match? @injection.content "^\\s*(#!|\")")
  (#not-match? @injection.content "(^|[^\\\\]\n)[ \\t]*[^\\s=:#]+([ \\t]*([:?+]|::)=|[ \\t]+=[ \\t])|(^|[^\\\\]\n) *[^\\s=:#]+=|(^|\n)[^\\s:=#][^:=#\n]*::?([ \\t\n]|$)|\\$\\$\\$\\$[({A-Za-z_]|\\$\\$+\\((call|error|eval|foreach|if|info|warning)\\b")
  (#match? @injection.content "(?m)^\\t+[^\\s#]|([;|{(]|&&|\\bthen|\\bdo)[ \\t]*\\\\$|^[ \\t]*-?[@({\\[]|^[ \\t]*((-?include|define|export|ifn?def|ifn?eq|override)\\b|\\$+\\((call|error|eval|foreach|if|info|shell|warning)\\b)")
  (#set! injection.include-children)
  (#set! injection.language "make"))

; The script of a package
((define_directive
  value: (raw_text) @injection.content)
  (#match? @injection.content "^\\s*#!.*sh\\b")
  (#set! injection.language "bash"))

; The options of a package of OpenWrt
((define_directive
  name: (_) @_name
  value: (raw_text) @injection.content)
  (#match? @_name "/config$")
  (#set! injection.language "kconfig"))

; $$ is a $ of the shell, and of what is evaluated
[
  (shell_command
    (escape) @injection.escape)
  (shell_text
    (escape) @injection.escape)
  (raw_text
    (escape) @injection.escape)
  (text
    (escape) @injection.escape)
]

; What is put in reads as a word
[
  (automatic_variable)
  (function_call)
  (shell_function)
  (substitution_reference)
  (variable_reference)
] @injection.word

; The one that hides a command, `$(Q)(cd a; b)`, is nothing for the shell
((shell_text
  .
  (variable_reference
    (word) @_name) @injection.break)
  (#match? @_name "^(AM_V_|QUIET|quiet|(AT|E|ECHO|Q|V|Verb|q|_\\+_)$)"))

((shell_text
  .
  (_) @injection.break) @_text
  (#match? @_text "^\\$\\(([^()]|\\([^()]*\\))*\\)\\("))

; And the one that puts whole commands
((shell_text
  (function_call
    (arguments
      argument: (text) @_text .)) @injection.break)
  (#match? @_text "(;|&&|[|][|])[\\s\\\\]*$"))
