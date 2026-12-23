; From Helix (MPL-2.0).

[
  (header_field)
  (header_field_email)
  (header_field_subject)
] @keyword

[
  (email_delimiter)
  (header_separator)
  (mailbox_sep)
] @punctuation.delimiter

(subject) @markup.heading

(header_unstructured) @string

[
  (atom)
  (quoted_string)
] @variable

(email_address) @markup.link.url

; What was said before
(quote_contents) @markup.quote

(quote_marker) @punctuation.special

(body_signature_separator) @punctuation.special

(body_signature) @comment.block
