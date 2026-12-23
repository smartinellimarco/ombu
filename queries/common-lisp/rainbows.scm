; From Helix (MPL-2.0).

[
  (list_lit "(")
  (vec_lit "#")
  (defun)
  (loop_macro)
  (complex_num_lit)
  (read_cond_lit "(")
  (splicing_read_cond_lit "(")
] @rainbow.scope

(vec_lit "#" @rainbow.bracket)
["(" ")"] @rainbow.bracket
