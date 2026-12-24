; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (erroneous_end_tag_name)
  (tag_name)
] @tag

; A component of who builds on it
((tag_name) @constructor
  (#match? @constructor "^[A-Z].*[a-z]"))

(doctype) @keyword.directive

(attribute_name) @attribute

[
  (attribute_value)
  (quoted_attribute_value)
] @string

((attribute
  (attribute_name) @_name
  [
    (attribute_value) @markup.link.url
    (quoted_attribute_value
      (attribute_value) @markup.link.url)
  ])
  (#any-of? @_name "action" "href" "src"))

(entity) @constant.character.escape

(comment) @comment.block

; What the tags say of their text

((element
  (start_tag
    (tag_name) @_tag)
  (text) @markup.heading)
  (#eq? @_tag "title"))

((element
  (start_tag
    (tag_name) @_tag)
  (text) @markup.heading.1)
  (#eq? @_tag "h1"))

((element
  (start_tag
    (tag_name) @_tag)
  (text) @markup.heading.2)
  (#eq? @_tag "h2"))

((element
  (start_tag
    (tag_name) @_tag)
  (text) @markup.heading.3)
  (#eq? @_tag "h3"))

((element
  (start_tag
    (tag_name) @_tag)
  (text) @markup.heading.4)
  (#eq? @_tag "h4"))

((element
  (start_tag
    (tag_name) @_tag)
  (text) @markup.heading.5)
  (#eq? @_tag "h5"))

((element
  (start_tag
    (tag_name) @_tag)
  (text) @markup.heading.6)
  (#eq? @_tag "h6"))

((element
  (start_tag
    (tag_name) @_tag)
  (text) @markup.link.text)
  (#eq? @_tag "a"))

((element
  (start_tag
    (tag_name) @_tag)
  (text) @markup.bold)
  (#any-of? @_tag "b" "strong"))

((element
  (start_tag
    (tag_name) @_tag)
  (text) @markup.italic)
  (#any-of? @_tag "em" "i"))

((element
  (start_tag
    (tag_name) @_tag)
  (text) @markup.strikethrough)
  (#any-of? @_tag "del" "s"))

((element
  (start_tag
    (tag_name) @_tag)
  (text) @markup.raw.inline)
  (#any-of? @_tag "code" "kbd"))

((element
  (start_tag
    (tag_name) @_tag)
  (text) @markup.quote)
  (#eq? @_tag "blockquote"))

[
  "<"
  "<!"
  "</"
  ">"
  "/>"
] @punctuation.bracket

"=" @punctuation.delimiter
