; From Helix (MPL-2.0).

((comment) @injection.content
 (#set! injection.language "comment"))

([
  (preproc_def
    value: (preproc_arg) @injection.content)
  (preproc_function_def
    value: (preproc_arg) @injection.content)
]
  (#set! injection.language "c")
  (#set! injection.include-children))

; printf("%d", n)
((call_expression
  function: (identifier) @_name
  arguments: (argument_list
    .
    [
      (string_literal
        (string_content) @injection.content)
      (concatenated_string
        (string_literal
          (string_content) @injection.content))
    ]))
  (#any-of? @_name "printf" "printf_s" "scanf" "scanf_s" "vprintf" "vscanf" "vwprintf" "vwscanf" "wprintf" "wscanf")
  (#set! injection.language "printf")
  (#set! injection.combined "parent"))

; fprintf(out, "%d", n)
((call_expression
  function: (identifier) @_name
  arguments: (argument_list
    .
    (_)
    .
    [
      (string_literal
        (string_content) @injection.content)
      (concatenated_string
        (string_literal
          (string_content) @injection.content))
    ]))
  (#any-of? @_name
    "asprintf" "dprintf" "fprintf" "fprintf_s" "fscanf" "fscanf_s" "fwprintf" "fwscanf" "sprintf" "sscanf"
    "sscanf_s" "swscanf" "syslog" "vasprintf" "vdprintf" "vfprintf" "vfscanf" "vsprintf" "vsscanf")
  (#set! injection.language "printf")
  (#set! injection.combined "parent"))

; snprintf(text, size, "%d", n)
((call_expression
  function: (identifier) @_name
  arguments: (argument_list
    .
    (_)
    .
    (_)
    .
    [
      (string_literal
        (string_content) @injection.content)
      (concatenated_string
        (string_literal
          (string_content) @injection.content))
    ]))
  (#any-of? @_name "snprintf" "sprintf_s" "swprintf" "vsnprintf" "vsprintf_s" "vswprintf")
  (#set! injection.language "printf")
  (#set! injection.combined "parent"))

; /** ... */ and /*! ... */
((comment) @injection.content
  (#match? @injection.content "^/[*][*!][^*/]")
  (#set! injection.language "doxygen"))

; /// and //!
((comment) @injection.content
  (#match? @injection.content "^//[/!]([^/]|$)")
  (#set! injection.combined "lines")
  (#set! injection.language "doxygen"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
