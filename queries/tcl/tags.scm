(procedure
  name: (_) @name) @definition.function

((namespace
  (word_list
    .
    (simple_word) @_what
    .
    (simple_word) @name)) @definition.module
  (#eq? @_what "eval"))
