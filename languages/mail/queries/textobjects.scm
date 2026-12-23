; From Helix (MPL-2.0).

(mailbox) @entry.inside

(header_email
  (mailbox) @entry.around
  .
  (mailbox_sep)? @entry.around)

(header_other
  (header_unstructured) @entry.inside) @entry.around

(header_subject
  (subject) @entry.inside) @entry.around

(quote_group) @comment.inside @comment.around
