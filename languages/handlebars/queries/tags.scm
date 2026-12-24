; {{#*inline "a"}}
((block_start
  (call_expression
    function: (identifier) @_inline
    argument: (string) @name)) @definition.function
  (#eq? @_inline "inline"))
