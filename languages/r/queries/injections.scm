; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; sprintf("%d", n)
((call
  function: (identifier) @_name
  arguments: (arguments
    .
    (argument
      (string
        (string_content) @injection.content))))
  (#any-of? @_name "gettextf" "sprintf")
  (#set! injection.language "printf"))
