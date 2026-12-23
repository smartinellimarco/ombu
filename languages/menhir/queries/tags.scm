(old_rule
  .
  (flags)?
  .
  (symbol) @name) @definition.function

(new_rule
  "let"
  .
  (lid) @name) @definition.function

(terminal_alias_attrs
  (uid) @name) @definition.constant
