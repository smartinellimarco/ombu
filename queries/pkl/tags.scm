(moduleClause
  (qualifiedIdentifier) @name) @definition.module

(clazz
  (identifier) @name) @definition.class

(typeAlias
  (identifier) @name) @definition.type

(module
  (classMethod
    (methodHeader
      (identifier) @name)) @definition.function)

(classBody
  (classMethod
    (methodHeader
      (identifier) @name)) @definition.method)

(objectMethod
  (methodHeader
    (identifier) @name)) @definition.method

(classBody
  (classProperty
    (identifier) @name) @definition.field)

(module
  (classProperty
    (identifier) @name) @definition.variable)
