; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((query
  function: (funcname) @_function
  function: (args
    .
    (query
      (string) @injection.content)))
  (#any-of? @_function "capture" "gsub" "match" "scan" "split" "splits" "sub" "test")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))

((query
  function: (funcname) @_function
  function: (args
    .
    (args
      (query
        (string) @injection.content))))
  (#any-of? @_function "capture" "gsub" "match" "scan" "split" "splits" "sub" "test")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))
