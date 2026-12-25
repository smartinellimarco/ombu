; From Helix (MPL-2.0).

([(line_comment !doc) (block_comment !doc)] @injection.content
 (#set! injection.language "comment"))

; An attribute that writes a line of the documentation goes on with it, and nothing of it is read.
([
  (doc_comment)
  (attribute_item
    (attribute
      .
      (identifier) @_doc
      (#eq? @_doc "doc")))
 ] @injection.content
 (#set! injection.language "markdown-rustdoc")
 (#set! injection.combined "lines"))

((macro_invocation
  (token_tree) @injection.content)
 (#set! injection.language "rust")
 (#set! injection.include-children))

((macro_rule
  (token_tree) @injection.content)
 (#set! injection.language "rust")
 (#set! injection.include-children))

; What it repeats. The one that is in a tree is read with it.
((token_repetition
  (token_tree) @injection.content)
 (#not-has-ancestor? @injection.content "token_tree")
 (#set! injection.language "rust")
 (#set! injection.include-children))

; What isn't Rust can have Rust in its brackets: `select! { a = b => { c() } }`
((source_file
  (token_tree
    [
      (token_tree) @injection.content
      (token_repetition
        (token_tree) @injection.content)
    ]))
 (#set! injection.language "rust")
 (#set! injection.include-children))

((macro_invocation
   macro:
     [
       (scoped_identifier
         name: (_) @_macro_name)
       (identifier) @_macro_name
     ]
   (token_tree) @injection.content)
 (#any-of? @_macro_name "html" "view")
 (#set! injection.language "html")
 (#set! injection.include-children))

((macro_invocation
   macro:
     [
       (scoped_identifier
         name: (_) @_macro_name)
       (identifier) @_macro_name
     ]
   (token_tree) @injection.content)
 (#eq? @_macro_name "slint")
 (#set! injection.language "slint")
 (#set! injection.include-children))

((macro_invocation
   macro:
     [
       (scoped_identifier name: (_) @_macro_name)
       (identifier) @_macro_name
     ]
   (token_tree
     (token_tree . "{" "}" .) @injection.content))
 (#eq? @_macro_name "json")
 (#set! injection.language "json")
 (#set! injection.include-children))

(call_expression
  function: (scoped_identifier
    path: (identifier) @_regex (#any-of? @_regex "Regex" "RegexBuilder")
    name: (identifier) @_new (#eq? @_new "new"))
  arguments:
    (arguments
      [
        (string_literal (string_content) @injection.content)
        (raw_string_literal (string_content) @injection.content)
      ])
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

(call_expression
  function: (scoped_identifier
    path: (scoped_identifier (identifier) @_regex (#any-of? @_regex "Regex" "RegexBuilder") .)
    name: (identifier) @_new (#eq? @_new "new"))
  arguments:
    (arguments
      [
        (string_literal (string_content) @injection.content)
        (raw_string_literal (string_content) @injection.content)
      ])
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

; Highlight SQL in `sqlx::query!()`, `sqlx::query_scalar!()`, and `sqlx::query_scalar_unchecked!()`
(macro_invocation
  macro: (scoped_identifier
    path: (identifier) @_sqlx (#eq? @_sqlx "sqlx")
    name: (identifier) @_query (#match? @_query "^query(_scalar|_scalar_unchecked)?$"))
  (token_tree
    ; Only the first argument is SQL
    .
    [
      (string_literal (string_content) @injection.content)
      (raw_string_literal (string_content) @injection.content)
    ]
  )
  (#set! injection.language "sql")
  (#set! injection.combined "parent"))

; Highlight SQL in `sqlx::query_as!()` and `sqlx::query_as_unchecked!()`
(macro_invocation
  macro: (scoped_identifier
    path: (identifier) @_sqlx (#eq? @_sqlx "sqlx")
    name: (identifier) @_query_as (#match? @_query_as "^query_as(_unchecked)?$"))
  (token_tree
    ; Only the second argument is SQL
    .
    ; Allow anything as the first argument in case the user has lower case type
    ; names for some reason
    (_)
    [
      (string_literal (string_content) @injection.content)
      (raw_string_literal (string_content) @injection.content)
    ]
  )
  (#set! injection.language "sql")
  (#set! injection.combined "parent"))

; Highlight SQL in `sqlx::query*` and `sqlx::raw_sql` functions
(call_expression
  function: (scoped_identifier
    path: (identifier) @_sqlx
    (#eq? @_sqlx "sqlx")
    name: (identifier) @_query_function)
  (#match? @_query_function "^query.*|raw_sql$")
  arguments: (arguments
    .
    [
      (string_literal
        (string_content) @injection.content)
      (raw_string_literal
        (string_content) @injection.content)
    ])
  (#set! injection.language "sql")
  (#set! injection.combined "parent"))

; What `format_args!` reads: the first string of some macros,
((macro_invocation
  macro: [
    (scoped_identifier name: (_) @_macro)
    (identifier) @_macro
  ]
  (token_tree
    .
    _
    .
    (_ (string_content) @injection.content)))
  (#any-of? @_macro
    ; std
    "print" "println" "eprint" "eprintln" "format" "format_args" "todo" "panic" "unreachable" "unimplemented"
    "compile_error"
    ; anyhow, eyre, miette
    "anyhow" "bail" "eyre" "miette"
    ; indoc, syn
    "formatdoc" "printdoc" "eprintdoc" "format_ident"
    ; iced, ratatui
    "text" "span"
    ; log, tracing
    "crit" "trace" "debug" "info" "warn" "error")
  (#set! injection.language "rust-format-args")
  (#set! injection.include-children)
  (#set! injection.combined "parent"))

; the one after a comma of others: `info!(target: "a", b = 1, "{c}")`,
((macro_invocation
  macro: [
    (scoped_identifier name: (_) @_macro)
    (identifier) @_macro
  ]
  (token_tree
    ","
    .
    (_ (string_content) @injection.content)))
  (#any-of? @_macro
    ; std
    "write" "writeln" "assert" "debug_assert"
    ; anyhow, defmt, indoc
    "ensure" "expect" "unwrap" "writedoc"
    ; ratatui, log, tracing
    "span" "crit" "trace" "debug" "info" "warn" "error")
  (#set! injection.language "rust-format-args")
  (#set! injection.include-children)
  (#set! injection.combined "parent"))

; the third,
((macro_invocation
  macro: [
    (scoped_identifier name: (_) @_macro)
    (identifier) @_macro
  ]
  (token_tree
    ","
    ","
    .
    (_ (string_content) @injection.content)))
  (#any-of? @_macro "assert_eq" "debug_assert_eq" "assert_ne" "debug_assert_ne")
  (#set! injection.language "rust-format-args")
  (#set! injection.include-children)
  (#set! injection.combined "parent"))

; and any string of the `rsx!` of Dioxus.
((macro_invocation
  macro: [
    (scoped_identifier name: (_) @_macro)
    (identifier) @_macro
  ]
  (token_tree) @injection.content)
  (#eq? @_macro "rsx")
  (#set! injection.language "rust-format-args-macro")
  (#set! injection.include-children))

; for some queries (e.g. when you have generic table names) you need to wrap it in `AssertSqlSafe`
; after `format!` so it can overwrite `format!` formatting correctly.
(call_expression
  function: [
    (scoped_identifier
      path: (identifier) @_sqlx
      (#eq? @_sqlx "sqlx")
      name: (identifier) @_AssertSqlSafe)
    (identifier) @_AssertSqlSafe
  ]
  (#eq? @_AssertSqlSafe "AssertSqlSafe")
  arguments: (arguments
    [
      (string_literal
        (string_content) @injection.content)
      (raw_string_literal
        (string_content) @injection.content)
      (macro_invocation
        macro: (identifier) @_format
        (#eq? @_format "format")
        (token_tree
          [
            (string_literal
              (string_content) @injection.content)
            (raw_string_literal
              (string_content) @injection.content)
          ]))
    ])
  (#set! injection.language "sql")
  (#set! injection.combined "parent"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
