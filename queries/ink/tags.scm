(knot_block
  (knot
    !function
    name: (_) @name)) @definition.section

(knot_block
  (knot
    function: _
    name: (_) @name)) @definition.function

(stitch_block
  (stitch
    name: (_) @name)) @definition.section

(global
  name: (_) @name) @definition.constant

(list
  name: (_) @name) @definition.type

(external
  name: (_) @name) @definition.function
