; From nvim-treesitter (Apache-2.0).

[
  (aggregate)
  (charpred)
  (classlessPredicate)
  (dataclass)
  (datatypeBranch)
  (memberPredicate)
  (module)
  (quantified)
  (select)
] @local.scope

(varDecl
  (varName
    (simpleId) @local.definition.variable.parameter))

(field
  (varDecl
    (varName
      (simpleId) @local.definition.variable.other.member)))

(variable
  (varName
    (simpleId) @local.reference))
