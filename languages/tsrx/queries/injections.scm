((comment) @injection.content
  (#set! injection.language "comment"))

((comment) @injection.content
  (#match? @injection.content "^/\\*\\*[^*/]")
  (#set! injection.language "jsdoc"))

((regex_pattern) @injection.content
  (#set! injection.language "regex"))

((style_element
  (raw_text) @injection.content)
  (#set! injection.language "css"))

((script_element
  (raw_text) @injection.content)
  (#set! injection.language "typescript"))

; html`...`, sql`...`, db.sql`...`: the tag names the language
((call_expression
  function: [
    (identifier) @injection.language
    (member_expression
      property: (identifier) @injection.language)
  ]
  arguments: (template_string) @injection.content)
  (#any-of? @injection.language
    "bash" "glsl" "graphql" "html" "javascript" "js" "json" "jsx" "markdown" "md" "python" "sh"
    "sql" "ts" "typescript" "wgsl" "yaml")
  (#offset! @injection.content 0 1 0 -1))

; svg`...` is what goes in the `<svg>` of a page, where a value has quotes or doesn't
((call_expression
  function: (identifier) @_tag
  arguments: (template_string) @injection.content)
  (#eq? @_tag "svg")
  (#set! injection.language "html")
  (#offset! @injection.content 0 1 0 -1))

; sql(`...`), sql("...")
((call_expression
  function: [
    (identifier) @injection.language
    (member_expression
      property: (identifier) @injection.language)
  ]
  arguments: (arguments
    .
    [
      (string)
      (template_string)
    ] @injection.content))
  (#any-of? @injection.language "graphql" "html" "sql")
  (#offset! @injection.content 0 1 0 -1))

; /* html */ `...`: a comment names it
((comment) @injection.language
  .
  (template_string) @injection.content
  (#match? @injection.language "^/\\*\\s*\\w+\\s*\\*/$")
  (#offset! @injection.language 0 2 0 -2)
  (#offset! @injection.content 0 1 0 -1))

; $`...`, of zx, Bun and execa
((call_expression
  function: [
    (identifier) @_tag
    (member_expression
      property: (identifier) @_tag)
  ]
  arguments: (template_string) @injection.content)
  (#eq? @_tag "$")
  (#set! injection.language "bash")
  (#offset! @injection.content 0 1 0 -1))

((call_expression
  function: (identifier) @_tag
  arguments: [
    (template_string) @injection.content
    (arguments
      .
      [
        (string)
        (template_string)
      ] @injection.content)
  ])
  (#eq? @_tag "gql")
  (#set! injection.language "graphql")
  (#offset! @injection.content 0 1 0 -1))

; css`...`, styled.a`...`, styled(A).attrs(...)`...`
((call_expression
  function: (_) @_tag
  arguments: (template_string) @injection.content)
  (#match? @_tag "^(createGlobalStyle|css|injectGlobal|keyframes|styled)\\b")
  (#set! injection.language "css")
  (#offset! @injection.content 0 1 0 -1))

; element.innerHTML = "..."
((assignment_expression
  left: (member_expression
    property: (identifier) @_name)
  right: [
    (string)
    (template_string)
  ] @injection.content)
  (#any-of? @_name "innerHTML" "outerHTML")
  (#set! injection.language "html")
  (#offset! @injection.content 0 1 0 -1))

; document.querySelector("...")
((call_expression
  function: (member_expression
    property: (identifier) @_name)
  arguments: (arguments
    .
    (string) @injection.content))
  (#any-of? @_name "closest" "matches" "querySelector" "querySelectorAll")
  (#set! injection.language "css")
  (#offset! @injection.content 0 1 0 -1))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(template_substitution) @injection.word
