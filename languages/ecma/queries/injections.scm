; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((comment) @injection.content
  (#match? @injection.content "^/\\*\\*[^*/]")
  (#set! injection.language "jsdoc"))

((regex_pattern) @injection.content
  (#set! injection.language "regex"))

; html`...`, sql`...`, db.sql`...`: the tag names the language
((call_expression
  function: [
    (identifier) @injection.language
    (member_expression
      property: (property_identifier) @injection.language)
  ]
  arguments: (template_string
    (string_fragment) @injection.content))
  (#any-of? @injection.language
    "bash" "glsl" "graphql" "html" "javascript" "js" "json" "jsx" "markdown" "md" "python" "sh"
    "sql" "ts" "typescript" "wgsl" "yaml")
  (#set! injection.combined "parent"))

; svg`...` is what goes in the `<svg>` of a page, where a value has quotes or doesn't
((call_expression
  function: (identifier) @_tag
  arguments: (template_string
    (string_fragment) @injection.content))
  (#eq? @_tag "svg")
  (#set! injection.language "html")
  (#set! injection.combined "parent"))

; sql(`...`), sql("...")
((call_expression
  function: [
    (identifier) @injection.language
    (member_expression
      property: (property_identifier) @injection.language)
  ]
  arguments: (arguments
    .
    [
      (string
        (string_fragment) @injection.content)
      (template_string
        (string_fragment) @injection.content)
    ]))
  (#any-of? @injection.language "css" "graphql" "html" "sql")
  (#set! injection.combined "parent"))

; /* html */ `...`: a comment names it
((comment) @injection.language
  .
  (template_string
    (string_fragment) @injection.content)
  (#match? @injection.language "^/\\*\\s*\\w+\\s*\\*/$")
  (#offset! @injection.language 0 2 0 -2)
  (#set! injection.combined "parent"))

; $`...`, of zx, Bun and execa
((call_expression
  function: [
    (identifier) @_tag
    (member_expression
      property: (property_identifier) @_tag)
  ]
  arguments: (template_string
    (string_fragment) @injection.content))
  (#eq? @_tag "$")
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

((call_expression
  function: (identifier) @_tag
  arguments: [
    (template_string
      (string_fragment) @injection.content)
    (arguments
      .
      [
        (string
          (string_fragment) @injection.content)
        (template_string
          (string_fragment) @injection.content)
      ])
  ])
  (#eq? @_tag "gql")
  (#set! injection.language "graphql")
  (#set! injection.combined "parent"))

([
  (string
    (string_fragment) @injection.content)
  (template_string
    (string_fragment) @injection.content)
] @_string
  (#match? @_string "^.\\s*#graphql")
  (#set! injection.language "graphql")
  (#set! injection.combined "parent"))

((call_expression
  function: (identifier) @_tag
  arguments: (template_string
    (string_fragment) @injection.content))
  (#eq? @_tag "hbs")
  (#set! injection.language "handlebars")
  (#set! injection.combined "parent"))

; styled-components and emotion: css`...`, styled.a`...`, styled(A).attrs(...)`...`
((call_expression
  function: (_) @_tag
  arguments: (template_string
    (string_fragment) @injection.content))
  (#match? @_tag "^(createGlobalStyle|css|injectGlobal|keyframes|styled)\\b")
  (#set! injection.language "css")
  (#set! injection.combined "parent"))

; element.innerHTML = "..."
((assignment_expression
  left: (member_expression
    property: (property_identifier) @_name)
  right: [
    (string
      (string_fragment) @injection.content)
    (template_string
      (string_fragment) @injection.content)
  ])
  (#any-of? @_name "innerHTML" "outerHTML")
  (#set! injection.language "html")
  (#set! injection.combined "parent"))

; document.querySelector("...")
((call_expression
  function: (member_expression
    property: (property_identifier) @_name)
  arguments: (arguments
    .
    (string
      (string_fragment) @injection.content)))
  (#any-of? @_name "closest" "matches" "querySelector" "querySelectorAll")
  (#set! injection.language "css")
  (#set! injection.combined "parent"))

; @Component({ template: `...`, styles: [`...`] })
((decorator
  (call_expression
    function: (identifier) @_name
    arguments: (arguments
      (object
        (pair
          key: (property_identifier) @_key
          value: [
            (string
              (string_fragment) @injection.content)
            (template_string
              (string_fragment) @injection.content)
          ])))))
  (#eq? @_name "Component")
  (#eq? @_key "template")
  (#set! injection.language "angular")
  (#set! injection.combined "parent"))

((decorator
  (call_expression
    function: (identifier) @_name
    arguments: (arguments
      (object
        (pair
          key: (property_identifier) @_key
          value: [
            (string
              (string_fragment) @injection.content)
            (template_string
              (string_fragment) @injection.content)
            (array
              [
                (string
                  (string_fragment) @injection.content)
                (template_string
                  (string_fragment) @injection.content)
              ])
          ])))))
  (#eq? @_name "Component")
  (#eq? @_key "styles")
  (#set! injection.language "css")
  (#set! injection.combined "parent"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(template_substitution) @injection.word

; and a whole line of CSS is only a break: ${mixin}
((call_expression
  function: (_) @_tag
  arguments: (template_string
    .
    "`"
    .
    (template_substitution) @injection.break
    .
    (string_fragment) @_after))
  (#match? @_tag "^(createGlobalStyle|css|injectGlobal|keyframes|styled)\\b")
  (#match? @_after "^[ \t]*\n"))

((call_expression
  function: (_) @_tag
  arguments: (template_string
    (string_fragment) @_before
    .
    (template_substitution) @injection.break
    .
    (string_fragment) @_after))
  (#match? @_tag "^(createGlobalStyle|css|injectGlobal|keyframes|styled)\\b")
  (#match? @_before "(^|[;{}]|\\*/)\\s*$")
  (#match? @_after "^[ \t]*\n"))
