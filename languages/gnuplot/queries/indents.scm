[
  (cmd_do)
  (cmd_fit)
  (cmd_if)
  (cmd_plot)
  (cmd_splot)
  (cmd_while)
  (multiplot_block)
] @indent

[
  ")"
  "}"
] @outdent

(def_datablock) @opaque

; What is left open
(ERROR
  "cmd" @opener) @indent @extend
