; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

(modifier) @constant.builtin

(keysym) @constant

(range) @constant

; `@` is when the key is let go, `~` lets others have it too, and `;` waits for the command
[
  (attribute)
  (command_sync_prefix)
  (operator)
] @operator

(delimiter) @punctuation.delimiter

(punctuation) @punctuation.bracket

(punctuation
  "," @punctuation.delimiter)

"\\\n" @constant.character.escape
