((verbatim_paragraph) @injection.content
  (#set! injection.include-children)
  (#set! injection.language "perl"))

((begin_paragraph
  format: (format_name) @injection.language
  (data) @injection.content)
  (#any-of? @injection.language "html" "latex" "markdown"))

((for_paragraph
  format: (format_name) @injection.language
  (content) @injection.content)
  (#any-of? @injection.language "html" "latex" "markdown"))
