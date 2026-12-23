; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

; ### Name of the request
(request_separator) @punctuation.special

(request_separator
  value: (_) @markup.heading)

; # @name value
(comment
  "@" @attribute
  name: (_) @attribute)

(comment
  value: (_) @string)

(comment
  "=" @operator)

; Requests and responses
(method) @keyword

(target_url) @string.special.url

(http_version) @constant.builtin

(status_code) @constant.numeric.integer

(status_text) @string

(header
  name: (_) @variable.other.member)

(header
  value: (_) @string)

[
  (multipart_form_data)
  (raw_body)
] @string

(path) @string.special.path

; < in.json, > handler.js, >> out.json
[
  (external_body)
  (res_redirect)
] @operator

[
  "<"
  ">"
] @operator

(external_body
  name: (_) @constant.builtin)

; Variables
(variable_declaration
  "@" @punctuation.special)

(variable_declaration
  value: (_) @string)

(variable_declaration
  "=" @operator)

(variable_declaration
  name: (_) @variable)

(variable
  name: (_) @variable)

; {{$timestamp}}
((variable
  name: (_) @variable.builtin)
  (#match? @variable.builtin "^[$]"))

[
  "{%"
  "%}"
  "{{"
  "}}"
] @punctuation.special

(header
  ":" @punctuation.delimiter)

(variable
  argument: (_) @variable.parameter)
