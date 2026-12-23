((section
  type: (section_type) @_type
  name: (word) @name) @definition.module
  (#not-any-of? @_type "flag" "common"))

((section
  type: (section_type) @_type
  .
  name: (word) @name) @definition.constant
  (#any-of? @_type "flag" "common"))

(section
  type: (section_type) @name
  .
  body: (_)) @definition.module
