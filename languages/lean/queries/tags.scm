(declaration
  [
    "abbrev"
    "def"
    "instance"
    "lemma"
    "opaque"
    "theorem"
  ]
  .
  [
    (identifier) @name
    (universes
      .
      (identifier) @name)
  ]) @definition.function

(declaration
  "axiom"
  .
  [
    (identifier) @name
    (universes
      .
      (identifier) @name)
  ]) @definition.constant

(structure
  "structure"
  .
  [
    (identifier) @name
    (universes
      .
      (identifier) @name)
  ]) @definition.struct

(structure
  "class"
  .
  [
    (identifier) @name
    (universes
      .
      (identifier) @name)
  ]) @definition.interface

(inductive
  [
    "coinductive"
    "inductive"
  ]
  .
  [
    (identifier) @name
    (universes
      .
      (identifier) @name)
  ]) @definition.type

(constructor
  "|"
  .
  (identifier) @name) @definition.constant

(structure
  (fields
    (field
      (identifier) @name) @definition.field))

((command
  name: (command_name) @_name
  .
  (term
    (identifier) @name)) @definition.module
  (#eq? @_name "namespace"))
