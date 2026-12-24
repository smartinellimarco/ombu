; From Helix (MPL-2.0).

[
  (doctype)
  (erroneous_end_tag)
] @rainbow.scope

([
   (element)
   (script_element)
   (style_element)
 ] @rainbow.scope
 (#set! rainbow.include-children))

; A `>` can be of the text
(doctype
  [
    "<!"
    ">"
  ] @rainbow.bracket)

(start_tag
  [
    "<"
    ">"
  ] @rainbow.bracket)

(self_closing_tag
  [
    "<"
    "/>"
  ] @rainbow.bracket)

(end_tag
  [
    "</"
    ">"
  ] @rainbow.bracket)

(erroneous_end_tag
  [
    "</"
    ">"
  ] @rainbow.bracket)
