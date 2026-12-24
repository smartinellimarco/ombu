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
    [
      (string_fragment) @injection.content
      (template_substitution)
    ]+))
  (#any-of? @injection.language
    "bash" "glsl" "graphql" "html" "javascript" "js" "json" "jsx" "markdown" "md" "python" "sh"
    "sql" "svg" "ts" "typescript" "wgsl" "yaml"))

; sql(`...`)
((call_expression
  function: [
    (identifier) @injection.language
    (member_expression
      property: (property_identifier) @injection.language)
  ]
  arguments: (arguments
    .
    (template_string
      [
        (string_fragment) @injection.content
        (template_substitution)
      ]+)))
  (#any-of? @injection.language "css" "graphql" "html" "sql"))

; /* html */ `...`: a comment names it
((comment) @injection.language
  .
  (template_string
    [
      (string_fragment) @injection.content
      (template_substitution)
    ]+)
  (#match? @injection.language "^/\\*\\s*\\w+\\s*\\*/$")
  (#offset! @injection.language 0 2 0 -2))

; $`...`, of zx, Bun and execa
((call_expression
  function: [
    (identifier) @_tag
    (member_expression
      property: (property_identifier) @_tag)
  ]
  arguments: (template_string
    [
      (string_fragment) @injection.content
      (template_substitution)
    ]+))
  (#eq? @_tag "$")
  (#set! injection.language "bash"))

((call_expression
  function: (identifier) @_tag
  arguments: [
    (template_string
      [
        (string_fragment) @injection.content
        (template_substitution)
      ]+)
    (arguments
      .
      (template_string
        [
          (string_fragment) @injection.content
          (template_substitution)
        ]+))
    (arguments
      .
      (string
        (string_fragment) @injection.content))
  ])
  (#any-of? @_tag "gql" "graphql")
  (#set! injection.language "graphql"))

([
  (string
    (string_fragment) @injection.content)
  (template_string
    .
    (string_fragment) @injection.content)
]
  (#match? @injection.content "^\\s*#graphql")
  (#set! injection.language "graphql"))

((call_expression
  function: (identifier) @_tag
  arguments: (template_string
    [
      (string_fragment) @injection.content
      (template_substitution)
    ]+))
  (#eq? @_tag "hbs")
  (#set! injection.language "handlebars"))

; styled-components and emotion: css`...`, styled.a`...`, styled(A).attrs(...)`...`
((call_expression
  function: (_) @_tag
  arguments: (template_string
    [
      (string_fragment) @injection.content
      (template_substitution)
    ]+))
  (#match? @_tag "^(createGlobalStyle|css|injectGlobal|keyframes|styled)\\b")
  (#set! injection.language "styled")
  (#set! injection.include-children))

; element.innerHTML = "..."
((assignment_expression
  left: (member_expression
    property: (property_identifier) @_name)
  right: [
    (string
      (string_fragment) @injection.content)
    (template_string
      [
        (string_fragment) @injection.content
        (template_substitution)
      ]+)
  ])
  (#any-of? @_name "innerHTML" "outerHTML")
  (#set! injection.language "html"))

; document.querySelector("...")
((call_expression
  function: (member_expression
    property: (property_identifier) @_name)
  arguments: (arguments
    .
    (string
      (string_fragment) @injection.content)))
  (#any-of? @_name "closest" "matches" "querySelector" "querySelectorAll")
  (#set! injection.language "css"))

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
              [
                (string_fragment) @injection.content
                (template_substitution)
              ]+)
          ])))))
  (#eq? @_name "Component")
  (#eq? @_key "template")
  (#set! injection.language "angular"))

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
              [
                (string_fragment) @injection.content
                (template_substitution)
              ]+)
            (array
              [
                (string
                  (string_fragment) @injection.content)
                (template_string
                  [
                    (string_fragment) @injection.content
                    (template_substitution)
                  ]+)
              ])
          ])))))
  (#eq? @_name "Component")
  (#eq? @_key "styles")
  (#set! injection.language "css"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))
