; inherits: c-sharp

([
  (element)
  (erroneous_end_tag)
  (razor_line)
  (script_element)
  (style_element)
] @rainbow.scope
  (#set! rainbow.include-children))

[
  (doctype)
  (razor_section_body)
] @rainbow.scope

(doctype
  [
    "<!"
    ">"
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

(self_closing_tag
  [
    "<"
    "/>"
  ] @rainbow.bracket)

(start_tag
  [
    "<"
    ">"
  ] @rainbow.bracket)
