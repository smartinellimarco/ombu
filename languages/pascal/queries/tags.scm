(defProc
  header: (declProc
    name: (_) @name)) @definition.function

(declType
  name: (_) @name
  type: (declClass)) @definition.class

(declType
  name: (_) @name
  type: (declIntf)) @definition.interface

(declType
  name: (_) @name
  type: (type
    (declEnum))) @definition.enum

(declConst
  name: (identifier) @name) @definition.constant

(unit
  (moduleName) @name) @definition.module

(program
  (moduleName) @name) @definition.module
