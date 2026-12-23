; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; -doc "..."
((wild_attribute
  name: (attr_name
    name: (atom) @_name)
  value: (string) @injection.content)
  (#any-of? @_name "doc" "moduledoc")
  (#set! injection.language "markdown")
  (#offset! @injection.content 0 1 0 -1))

; %% @doc
((comment) @injection.content
  (#match? @injection.content "^% @")
  (#set! injection.language "edoc")
  (#offset! @injection.content 0 2 0 1))

((comment) @injection.content
  (#match? @injection.content "^%% @")
  (#set! injection.language "edoc")
  (#offset! @injection.content 0 3 0 1))

((comment) @injection.content
  (#match? @injection.content "^%%% @")
  (#set! injection.language "edoc")
  (#offset! @injection.content 0 4 0 1))
