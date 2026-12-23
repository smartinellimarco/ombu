; From Helix (MPL-2.0).

[
  (set_lit)
  (ns_map_lit)
  (read_cond_lit)
  (splicing_read_cond_lit)
  (list_lit)
  (map_lit)
  (vec_lit)
  (anon_fn_lit)
] @rainbow.scope

[
  "(" ")"
  "{" "}"
  "[" "]"
] @rainbow.bracket

(set_lit "#" @rainbow.bracket)
(anon_fn_lit "#" @rainbow.bracket)
(ns_map_lit "#" @rainbow.bracket)
