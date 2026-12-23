; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(tag_name) @tag

(erroneous_end_tag_name) @tag

; Components
((tag_name) @type
  (#match? @type "^[A-Z]"))

(tag_name
  (tag_member) @type)

(tag_name
  (tag_namespace) @namespace)

(tag_name
  (tag_local_name) @tag)

(tag_name
  [
    "."
    ":"
  ] @punctuation.delimiter)

(doctype) @keyword.directive

; Attributes, bind:value and on:click|once
(attribute_name) @attribute

(attribute_directive) @keyword

(attribute_identifier) @attribute

(attribute_modifier) @keyword.storage.modifier

(attribute_name
  ":" @punctuation.delimiter)

(attribute_modifiers
  "|" @punctuation.delimiter)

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

(tag_comment
  kind: (line_comment) @comment.line)

(tag_comment
  kind: (block_comment) @comment.block)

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

; Blocks
(snippet_block
  name: (snippet_name) @function)

(snippet_type_parameters) @type

[
  "attach"
  "const"
  "debug"
  "html"
  "render"
] @keyword.directive

[
  "await"
  "key"
  (branch_kind)
] @keyword.control

"snippet" @keyword.function

[
  "else"
  "if"
] @keyword.control.conditional

[
  "as"
  "each"
] @keyword.control.repeat

((branch_kind) @keyword.control.conditional
  (#match? @keyword.control.conditional "^else"))

((branch_kind) @keyword.control.exception
  (#eq? @keyword.control.exception "catch"))

(block_keyword) @keyword.control

((block_keyword) @keyword.control.conditional
  (#eq? @keyword.control.conditional "if"))

((block_keyword) @keyword.control.repeat
  (#eq? @keyword.control.repeat "each"))

((block_keyword) @keyword.function
  (#eq? @keyword.function "snippet"))

(each_block
  (else_clause
    "else" @keyword.control.repeat))

; Signs
[
  ","
  "="
] @punctuation.delimiter

[
  "("
  ")"
  "/>"
  "<!"
  "<"
  "</"
  ">"
] @punctuation.bracket

[
  "{"
  "}"
  (block_close)
  (block_open)
] @punctuation.special
