; From Helix (MPL-2.0).

((evaluation_block
  (prompt_line
    (expression) @injection.content)+)
  (#set! injection.language "elixir"))

((result) @injection.content
  (#not-match? @injection.content "^[*][*] [(]")
  (#set! injection.language "elixir"))
