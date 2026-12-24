((comment) @injection.content
  (#set! injection.language "comment"))

((yaml) @injection.content
  (#set! injection.language "yaml"))

((json) @injection.content
  (#set! injection.language "json")
  (#set! injection.include-children))

; %%{init: { … }}%%, but for a %%{wrap}%%
((directive) @injection.content
  (#match? @injection.content ":")
  (#offset! @injection.content 0 2 0 -2)
  (#set! injection.language "json5"))

; mermaid a { … }
((diagram_text) @injection.content
  (#set! injection.language "mermaid"))

((markdown_string) @injection.content
  (#offset! @injection.content 0 2 0 -2)
  (#set! injection.language "markdown.inline"))

((math) @injection.content
  (#set! injection.language "latex"))

; @{ shape: rect } is YAML with its braces, and on many lines without them
((data) @injection.content
  (#one-line? @injection.content)
  (#offset! @injection.content 0 1 0 0)
  (#set! injection.language "yaml")
  (#set! injection.include-children))

((data
  (data_text) @injection.content) @_data
  (#not-one-line? @_data)
  (#set! injection.language "yaml"))

; `json` { … }
(_
  (data_type
    (language) @injection.language)
  (data_block
    (data_text) @injection.content))

; The braces are of the JSON too, but for the ones around another `{`
((_
  (data_type
    (language) @_language)
  (data_block) @injection.content)
  (#eq? @_language "json")
  (#not-match? @injection.content "^\\{\\s*[{\\[]")
  (#set! injection.language "json")
  (#set! injection.include-children))
