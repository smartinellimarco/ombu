([
  (block_comment)
  (comment)
] @injection.content
  (#set! injection.language "comment"))

([
  (raw_text)
  (text)
] @injection.content
  (#set! injection.combined)
  (#set! injection.language "html")
  (#set! injection.written))

; What is written reads as a word: `<a class=$x>`
(document
  [
    (macro_call)
    (reference)
  ] @injection.word)

(block
  [
    (macro_call)
    (reference)
  ] @injection.word)
