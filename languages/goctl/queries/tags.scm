(structType
  (structNameId) @name) @definition.struct

[
  (typeAlias
    (structNameId) @name)
  (typeGroupAlias
    (structNameId) @name)
] @definition.type

(normalField
  (fieldName) @name) @definition.field

(serviceSpec
  (serviceName) @name) @definition.interface

(serviceBody
  (_
    (handlerValue) @name)) @definition.method

(serviceBody
  (_
    (handlerPair
      (handlerValue) @name))) @definition.method
