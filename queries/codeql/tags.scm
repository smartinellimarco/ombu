(module
  name: (moduleName) @name) @definition.module

(dataclass
  name: (className) @name) @definition.class

(datatype
  name: (className) @name) @definition.type

(datatypeBranch
  name: (className) @name) @definition.constant

(classlessPredicate
  name: (predicateName) @name) @definition.function

(memberPredicate
  name: (predicateName) @name) @definition.method

(charpred
  (className) @name) @definition.constructor
