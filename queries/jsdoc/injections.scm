; From Helix (MPL-2.0).

((description) @injection.content
  (#set! injection.language "comment"))

((code_block
  (code_block_language) @injection.language
  (code_block_line)+ @injection.content))
