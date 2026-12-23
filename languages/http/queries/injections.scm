; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; Bodies
((json_body) @injection.content
  (#set! injection.language "json"))

((xml_body) @injection.content
  (#set! injection.language "xml"))

((graphql_data) @injection.content
  (#set! injection.language "graphql"))

; Scripts are of javascript, or of what `# @lang` over them says
((script) @injection.content
  (#offset! @injection.content 0 2 0 -2)
  (#set! injection.language "javascript"))

((comment
  name: (_) @_name
  value: (_) @injection.language)
  .
  (_
    (script) @injection.content)
  (#eq? @_name "lang")
  (#offset! @injection.content 0 2 0 -2))
