; {{code language="java"}}
((macro
  name: (macro_name) @_name
  (attribute
    name: (attribute_name) @_attribute
    value: [
      (attribute_value) @injection.language
      (quoted_value
        (attribute_text) @injection.language)
    ])
  (raw_text) @injection.content)
  (#eq? @_name "code")
  (#eq? @_attribute "language"))

; The macros that are named as the language they have
((macro
  name: (macro_name) @injection.language
  (raw_text) @injection.content)
  (#any-of? @injection.language
    "asciidoc" "css" "groovy" "html" "javascript" "markdown" "mermaid" "php" "plantuml" "python"
    "ruby" "sql"))

; It writes wiki text
((macro
  name: (macro_name) @_name
  (raw_text) @injection.content)
  (#eq? @_name "velocity")
  (#set! injection.language "xwiki+velocity"))

((macro
  name: (macro_name) @_name
  (raw_text) @injection.content)
  (#eq? @_name "formula")
  (#set! injection.language "latex"))

((macro
  name: (macro_name) @_name
  (raw_text) @injection.content)
  (#eq? @_name "jython")
  (#set! injection.language "python"))

((macro
  name: (macro_name) @_name
  (raw_text) @injection.content)
  (#eq? @_name "liveData")
  (#set! injection.language "json"))

((macro
  name: (macro_name) @_name
  (raw_text) @injection.content)
  (#eq? @_name "comment")
  (#set! injection.language "comment"))
