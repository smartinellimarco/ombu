; inherits: html,c-sharp

((block) @indent
  (#has-parent? @indent "razor_statement"))

([
  (razor_block
    (block
      "{" @outdent) @indent)
  (razor_code
    (declaration_list
      "{" @outdent) @indent)
] @anchor)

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

; What comes after a case is still in it, until something leaves it
(switch_section) @extend

(switch_section
  [
    (break_statement)
    (continue_statement)
    (goto_statement)
    (return_statement)
    (throw_statement)
  ] .) @extend.prevent-once

; What is left open
(ERROR
  "<" @opener) @indent @extend

((ERROR
  "<" @opener
  .
  (tag_name)
  .
  [
    (attribute)
    (attribute_name)
  ] @anchor) @align @extend
  (#same-line? @opener @anchor))

(ERROR
  (raw_text) @indent @extend .)
