; From nvim-treesitter (Apache-2.0).

((description) @injection.content
  (#not-has-parent? @injection.content "url_title")
  (#set! injection.language "html"))

; @see <a href="https://a.b">the site</a>
((url_title) @injection.content
  (#set! injection.language "html")
  (#set! injection.include-children))

((markdown_description) @injection.content
  (#set! injection.language "markdown")
  (#set! injection.combined "parent"))

; {@value %.2f #NAME}
((bare_format_string) @injection.content
  (#set! injection.language "printf"))

((literal_format_string) @injection.content
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "printf"))

; {@snippet : ...}, which is of Java when it doesn't say
((snippet_tag
  !attributes
  body: (snippet
    (snippet_line) @injection.content))
  (#set! injection.combined "parent")
  (#set! injection.language "java"))

((snippet_tag
  attributes: (attributes
    (attribute
      name: (identifier) @_name
      value: (attribute_value
        [
          (identifier) @injection.language
          (string_literal
            (quoted_value) @injection.language)
        ])))
  body: (snippet
    (snippet_line) @injection.content))
  (#eq? @_name "lang")
  (#set! injection.combined "parent"))
