; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; [html|...|]
(quasiquote
  quoter: (quoter . (variable) @injection.language .)
  body: (quasiquote_body) @injection.content)

; [Library.html|...|]
((quasiquote
  quoter: (quoter
    (qualified
      id: (variable) @injection.language))
  body: (quasiquote_body) @injection.content)
  (#not-eq? @injection.language "builder"))

((quasiquote
  quoter: (quoter) @_quoter
  body: (quasiquote_body) @injection.content)
  (#any-of? @_quoter "cassius" "lucius")
  (#set! injection.language "css"))


((quasiquote
  quoter: (quoter) @_quoter
  body: (quasiquote_body) @injection.content)
  (#any-of? @_quoter "hamlet" "hsx" "ihamlet" "shamlet" "xhamlet" "xshamlet")
  (#set! injection.language "html"))


((quasiquote
  quoter: (quoter) @_quoter
  body: (quasiquote_body) @injection.content)
  (#any-of? @_quoter "js" "julius")
  (#set! injection.language "javascript"))


((quasiquote
  quoter: (quoter) @_quoter
  body: (quasiquote_body) @injection.content)
  (#any-of? @_quoter "tsc" "tscJSX")
  (#set! injection.language "typescript"))


((quasiquote
  quoter: (quoter) @_quoter
  body: (quasiquote_body) @injection.content)
  (#any-of? @_quoter "aesonQQ")
  (#set! injection.language "json"))


((quasiquote
  quoter: (quoter) @_quoter
  body: (quasiquote_body) @injection.content)
  (#any-of? @_quoter "py_" "pye" "pyf" "pymain")
  (#set! injection.language "python"))


((quasiquote
  quoter: (quoter) @_quoter
  body: (quasiquote_body) @injection.content)
  (#any-of? @_quoter "persistLowerCase" "persistUpperCase" "persistWith")
  (#set! injection.language "haskell-persistent"))

