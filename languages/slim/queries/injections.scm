((front_matter) @injection.content
  (#set! injection.language "yaml"))

((comment_text) @injection.content
  (#set! injection.language "comment"))

((ruby) @injection.content
  (#set! injection.language "ruby"))

((html) @injection.content
  (#set! injection.combined)
  (#set! injection.language "html"))

((embedded
  (engine) @injection.language
  (engine_text) @injection.content)
  (#not-any-of? @injection.language "builder" "nokogiri" "opal")
  (#set! injection.combined "parent"))

((embedded
  (engine) @_engine
  (engine_text) @injection.content)
  (#any-of? @_engine "builder" "nokogiri" "opal")
  (#set! injection.language "ruby"))

; script alert(1)
((tag
  (tag_name) @_name
  (text) @injection.content)
  (#eq? @_name "script")
  (#set! injection.combined "parent")
  (#set! injection.language "javascript"))

((attribute
  (attribute_name) @_name
  (quoted_attribute_value
    (attribute_value) @injection.content))
  (#eq? @_name "style")
  (#set! injection.combined "parent")
  (#set! injection.language "css"))

; The attributes of Vue and Alpine, and the ones of the page
((attribute
  (attribute_name) @_name
  (quoted_attribute_value
    (attribute_value) @injection.content))
  (#match? @_name "^(on[a-z]+|hx-on[:-].+|x-(bind|data|effect|for|html|id|if|init|intersect|model|on|show|text|trap)([.:].*)?|v-(bind|else-if|html|if|model|on|show|text)([.:].*)?|[@:][a-z].*)$")
  (#set! injection.combined "parent")
  (#set! injection.language "javascript"))

; What is put in reads as a word
(interpolation) @injection.word
