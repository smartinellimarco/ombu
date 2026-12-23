(puredecl
  fun: (qidentifier) @name) @definition.function

(puredecl
  val: (binder
    (qidentifier) @name)) @definition.constant

(fundecl
  (identifier) @name) @definition.function

(typedecl
  (typeid) @name) @definition.type

(typedecl
  "effect"
  (varid) @name) @definition.interface

(aliasdecl
  (typeid) @name) @definition.type

(constructor
  (conid) @name) @definition.constant

(operation
  (identifier) @name) @definition.method
