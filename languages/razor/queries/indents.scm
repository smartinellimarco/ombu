; inherits: html,c-sharp

(razor_section_body) @indent

(razor_attribute_value) @indent

[
  (html_comment)
  (razor_comment)
] @opaque

; <input type="a"
;        name="b"
([
  (self_closing_tag
    (tag_name) @_name
    .
    (attribute) @anchor)
  (start_tag
    (tag_name) @_name
    .
    (attribute) @anchor)
] @align
  (#same-line? @_name @anchor))
