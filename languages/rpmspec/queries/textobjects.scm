[
  (build_scriptlet
    (script_block) @function.inside)
  (check_scriptlet
    (script_block) @function.inside)
  (install_scriptlet
    (script_block) @function.inside)
  (prep_scriptlet
    (script_block) @function.inside)
  (runtime_scriptlet
    (script_block) @function.inside)
] @function.around

[
  (description)
  (files)
  (package)
] @class.around

(changelog_entry) @entry.around

(preamble_tag
  value: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
