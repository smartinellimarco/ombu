(comment) @comment.line

(option
  name: (name) @variable.other.member)

; Values

(word) @constant.builtin

(string) @string

(number) @constant.numeric.integer

(key) @constant.numeric

(url) @string.special.url

((option
  name: (name) @_name
  value: (word) @string.special.url)
  (#eq? @_name "keyserver"))

(modifier) @keyword.storage.modifier

(quote) @punctuation.delimiter

((option
  name: (name) @_name
  value: [
    (string)
    (word)
  ] @string.special.path)
  (#match? @_name "(^(output|keyring|primary-keyring|trustdb-name)|-(file|path|program))$"))

((option
  name: (name) @_name
  value: (word) @string)
  (#any-of? @_name
    "comment" "default-recipient" "encrypt-to" "hidden-encrypt-to" "hidden-recipient" "local-user"
    "photo-viewer" "recipient" "sender" "set-filename" "try-secret-key"))

; group name=key key
((option
  name: (name) @_name
  .
  value: (word) @label)
  (#any-of? @_name "group" "ungroup"))

; timeout=10 no-include-revoked
((option
  name: (name) @_name
  value: (word) @variable.parameter)
  (#match? @_name "-options$"))

((word) @variable.parameter
  .
  (operator) @_equal
  .
  [
    (number)
    (string)
    (word) @string
  ]
  (#eq? @_equal "="))

((option
  name: (name) @_name
  value: (word) @variable.other.member)
  (#match? @_name "-filter$"))

((option
  name: (name) @_name
  value: (operator) @_sign
  .
  value: (word) @string)
  (#match? @_name "-filter$")
  (#any-of? @_sign "=~" "!~"))

; uid =~ Alfa && key_size -ge 2
((word) @operator
  (#match? @operator "^-(eq|ne|lt|le|gt|ge|z|n|c|t)$"))

(operator) @operator

((operator) @punctuation.delimiter
  (#eq? @punctuation.delimiter ","))
