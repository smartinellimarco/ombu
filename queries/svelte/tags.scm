; From Helix (MPL-2.0).

(snippet_block
  name: (snippet_name) @name) @definition.function

((element
  (start_tag
    (tag_name) @_tag)
  (text) @name) @definition.section
  (#any-of? @_tag "h1" "h2" "h3" "h4" "h5" "h6"))
