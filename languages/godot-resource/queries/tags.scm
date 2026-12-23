; From Helix (MPL-2.0).

((section
  (identifier) @_section
  (attribute
    (identifier) @_name
    (string) @name)) @definition.struct
  (#eq? @_section "node")
  (#eq? @_name "name"))

((section
  (identifier) @name) @definition.section
  (#not-eq? @name "node"))
