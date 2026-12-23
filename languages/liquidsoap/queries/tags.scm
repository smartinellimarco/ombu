(def
  defined: (var) @name
  arguments: (_)) @definition.function

(def
  defined: (subfield) @name
  arguments: (_)) @definition.function

((def
  defined: (var) @name
  .
  "="? .
  (definition)) @definition.variable
  (#has-parent? @definition.variable "source_file"))

(source_file
  (let
    defined: (var) @name) @definition.variable)

(source_file
  (binding
    defined: (var) @name) @definition.variable)
