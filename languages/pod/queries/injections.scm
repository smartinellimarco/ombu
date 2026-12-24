; What a verbatim paragraph shows is Perl, but for a page, a template, a session and how a command is called
((verbatim_paragraph) @injection.content
  (#not-match? @injection.content "^\\s*([$#] |\\./|<|%=* |[Uu]sage:)")
  (#set! injection.include-children)
  (#set! injection.language "perl"))

((verbatim_paragraph) @injection.content
  (#match? @injection.content "^\\s*<[!/a-zA-Z]")
  (#set! injection.include-children)
  (#set! injection.language "html"))

((verbatim_paragraph) @injection.content
  (#match? @injection.content "^\\s*(<%|%=* )")
  (#set! injection.include-children)
  (#set! injection.language "embedded-perl"))

((begin_paragraph
  format: (format_name) @injection.language
  (data) @injection.content)
  (#any-of? @injection.language "html" "latex" "markdown"))

((for_paragraph
  format: (format_name) @injection.language
  (content) @injection.content)
  (#any-of? @injection.language "html" "latex" "markdown"))
