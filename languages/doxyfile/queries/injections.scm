; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

(option
  name: (name) @_name
  value: (value
    [
      (pair
        value: (pair_value) @injection.content)
      (string
        (pair
          value: (pair_value) @injection.content))
    ])
  (#eq? @_name "ALIASES")
  (#set! injection.include-children)
  (#set! injection.language "doxygen"))

; INPUT_FILTER = "sed -e 's/a/b/'"
(option
  name: (name) @_name
  value: (value
    (string
      (string_content) @injection.content))
  (#any-of? @_name "FILE_VERSION_FILTER" "INPUT_FILTER")
  (#set! injection.combined "string")
  (#set! injection.language "bash"))

(option
  name: (name) @_name
  value: (value
    [
      (pair
        value: (pair_value
          (string_content) @injection.content))
      (string
        (pair
          value: (pair_value
            (string_content) @injection.content)))
    ])
  (#any-of? @_name "FILTER_PATTERNS" "FILTER_SOURCE_PATTERNS")
  (#set! injection.combined "pair_value")
  (#set! injection.language "bash"))

(string
  (escape) @injection.escape)

(pair_value
  (escape) @injection.escape)
