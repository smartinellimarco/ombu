; From Helix (MPL-2.0).

[
  (disable_directive
    (_)+ @entry.inside)
  (enable_directive
    (_)+ @entry.inside)
  (extended_analysis_directive
    (_)+ @entry.inside)
  (external_sources_directive
    (_)+ @entry.inside)
  (shell_directive
    (_)+ @entry.inside)
  (source_directive
    (_)+ @entry.inside)
  (source_path_directive
    (_)+ @entry.inside)
] @entry.around

(disable_directive
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
