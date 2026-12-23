; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(element
  (content) @xml-element.inside) @xml-element.around

(Attribute
  (AttValue) @entry.inside) @entry.around

(Comment) @comment.inside @comment.around
