(module
  module_name: (_) @name) @definition.module

(submodule
  submodule_name: (_) @name) @definition.module

(statement
  (statement_keyword
    [
      "container"
      "list"
    ])
  (argument) @name) @definition.struct

(statement
  (statement_keyword
    [
      "anydata"
      "anyxml"
      "choice"
      "leaf"
      "leaf-list"
    ])
  (argument) @name) @definition.field

(statement
  (statement_keyword
    [
      "grouping"
      "typedef"
    ])
  (argument) @name) @definition.type

(statement
  (statement_keyword
    [
      "feature"
      "identity"
    ])
  (argument) @name) @definition.constant

(statement
  (statement_keyword
    [
      "action"
      "notification"
      "rpc"
    ])
  (argument) @name) @definition.function

(statement
  (statement_keyword
    "extension")
  (argument) @name) @definition.macro
