((block_directive
  name: (name) @_name
  .
  (_) @name) @definition.class
  (#any-of? @_name "match" "upstream"))

(location_directive
  path: (_) @name) @definition.function

(map_directive
  (variable) @name
  .
  (map_block)) @definition.constant
