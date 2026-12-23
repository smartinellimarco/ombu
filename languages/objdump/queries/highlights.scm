(path) @string.special.path

(format) @type

; Titles
[
  "Contents of section"
  "Disassembly of section"
  "Dump of assembler code for function"
  "End of assembler dump."
  "file format"
  (title)
] @markup.heading

(section_name) @namespace

(module) @namespace

; Where each thing is
(address) @constant.numeric.integer

(number) @constant.numeric.integer

(symbol_name) @function

(relocation_type) @type

(marker) @keyword.control

(discriminator
  "discriminator" @keyword)

(file_offset
  "File Offset" @keyword)

; What is there
(bytes) @comment

(characters) @string

(bad_instruction) @constant.builtin

(skipped) @comment

; The code it comes from
(source_code) @comment

(comment) @comment.line

(comment
  (number) @constant.numeric.integer)

[
  "("
  ")"
] @punctuation.bracket

(location
  [
    "<"
    ">"
  ] @punctuation.bracket)

[
  ":"
  "`"
] @punctuation.delimiter

(location
  [
    "+"
    "-"
  ] @operator)

(relocation
  [
    "+"
    "-"
  ] @operator)
