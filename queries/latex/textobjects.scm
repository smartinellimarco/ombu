; From Helix (MPL-2.0).

[
  (asy_environment)
  (asydef_environment)
  (generic_environment)
  (listing_environment)
  (luacode_environment)
  (math_environment)
  (minted_environment)
  (pycode_environment)
  (sageblock_environment)
  (sagesilent_environment)
  (verbatim_environment)
] @function.around

(generic_environment
  begin: (_)
  (_)+ @function.inside
  end: (_))

(math_environment
  begin: (_)
  (_)+ @function.inside
  end: (_))

[
  (part)
  (chapter)
  (section)
  (subsection)
  (subsubsection)
  (paragraph)
  (subparagraph)
] @class.around

(enum_item) @entry.around

(generic_command
  arg: (curly_group
    (_)+ @parameter.inside) @parameter.around)

[
  (block_comment)
  (line_comment)
] @comment.inside

(line_comment)+ @comment.around

[
  (block_comment)
  (comment_environment)
] @comment.around
