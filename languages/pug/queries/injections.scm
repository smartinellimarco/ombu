; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((javascript) @injection.content
  (#set! injection.language "javascript"))

(unbuffered_code
  (javascript)+ @injection.content
  (#set! injection.combined "parent")
  (#set! injection.language "javascript"))

; `- if (a) {`, what the page has in it, and `- }`
(unbuffered_code
  "-" @_open
  (javascript) @injection.content
  (#same-line? @_open @injection.content)
  (#match? @injection.content "^\\}|[({\\[]\\s*$")
  (#set! injection.combined)
  (#set! injection.language "javascript"))

; `{{ a.b }}` is of Vue or Angular, and `{{a 'b'}}` of Meteor
(_
  (mustache) @injection.content
  (#match? @injection.content "^\\{\\{([#/>!{]|else|_['\" ]|\\s*[\\w.$]+\\s+[\\w.$'\"]|[^\\[]*\\.\\[)")
  (#set! injection.language "handlebars")
  (#set! injection.combined "parent"))

((mustache) @injection.content
  (#not-match? @injection.content "^\\{\\{([#/>!{]|else|_['\" ]|\\s*[\\w.$]+\\s+[\\w.$'\"]|[^\\[]*\\.\\[)")
  (#offset! @injection.content 0 2 0 -2)
  (#set! injection.language "javascript"))

((helper) @injection.content
  (#set! injection.language "handlebars-only"))

; What a text has of HTML
([
  (html
    (content) @injection.content)
  (nested_tag
    (content) @injection.content)
  (pipe
    (content) @injection.content)
  (tag
    (content) @injection.content)
  (text_block
    (content) @injection.content)
]
  (#set! injection.combined "parent")
  (#set! injection.language "html"))

; The text of a script and of a style
((tag
  (tag_name) @_name
  (text_block
    (content) @injection.content))
  (#eq? @_name "script")
  (#set! injection.combined "parent")
  (#set! injection.language "javascript"))

((tag
  (tag_name) @_name
  (text_block
    (content) @injection.content))
  (#eq? @_name "style")
  (#set! injection.combined "parent")
  (#set! injection.language "css"))

((filter
  (filter_name) @injection.language
  (content) @injection.content)
  (#not-eq? @injection.language "markdown-it")
  (#set! injection.combined "parent"))

((filter
  (filter_name) @_name
  (content) @injection.content)
  (#eq? @_name "markdown-it")
  (#set! injection.combined "parent")
  (#set! injection.language "markdown"))

; The attributes of HTML and of Vue
((attribute
  (attribute_name) @_name
  (quoted_attribute_value
    (attribute_value) @injection.content))
  (#eq? @_name "style")
  (#not-match? @injection.content "[{]")
  (#set! injection.language "css"))

((attribute_value) @injection.content
  (#match? @injection.content "[{][{][^}+*(?|&]*[}][}]")
  (#set! injection.language "handlebars"))

((attribute
  (attribute_name) @_name
  (quoted_attribute_value
    (attribute_value) @injection.content))
  (#match? @_name "^([:@(\\[*]|v-|on[a-z]+$|x-(bind|data|effect|for|html|id|if|init|intersect|model|on|show|text|trap)([.:]|$))")
  (#set! injection.language "javascript"))

; What is put in reads as a word
(interpolation) @injection.word
