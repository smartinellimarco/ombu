((latex) @injection.content
  (#set! injection.language "latex")
  (#set! injection.combined))

((code) @injection.content
  (#set! injection.language "r"))

((value) @injection.content
  (#set! injection.language "r"))

(chunk
  (options
    (option
      value: (engine
        (engine_name) @injection.language)))
  (code) @injection.content)

(chunk
  (options
    (option
      value: (engine
        (engine_name) @_name)))
  (code) @injection.content
  (#eq? @_name "Rcpp")
  (#set! injection.language "cpp"))
