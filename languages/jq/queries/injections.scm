; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((function_call
  (funcname) @_function
  (args
    .
    (string
      (string_content) @injection.content)))
  (#any-of? @_function "capture" "gsub" "match" "scan" "split" "splits" "sub" "test")
  (#set! injection.combined "parent")
  (#set! injection.language "regex"))

; `…`
((function_call
  (funcname) @_function
  (args
    .
    (raw_string) @injection.content))
  (#any-of? @_function "capture" "gsub" "match" "scan" "split" "splits" "sub" "test")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))
