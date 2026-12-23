; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (block_def)
  (foreach_loop)
  (function_def)
  (if_condition)
  (macro_def)
  (normal_command)
  (while_loop)
] @indent

; The command that opens a block, before its end is there
(ERROR
  [
    (block_command)
    (foreach_command)
    (function_command)
    (if_command)
    (macro_command)
    (while_command)
  ] @indent @extend)

[
  ")"
  (else_command)
  (elseif_command)
  (endblock_command)
  (endforeach_command)
  (endfunction_command)
  (endif_command)
  (endmacro_command)
  (endwhile_command)
] @outdent

[
  (bracket_argument)
  (bracket_comment)
] @opaque
