(decl_def
  unquoted_name: (cmd_identifier) @name) @definition.function

(decl_def
  quoted_name: (val_string) @name) @definition.function

(decl_alias
  unquoted_name: (cmd_identifier) @name) @definition.function

(decl_module
  unquoted_name: (cmd_identifier) @name) @definition.module

(stmt_const
  (identifier) @name) @definition.constant
