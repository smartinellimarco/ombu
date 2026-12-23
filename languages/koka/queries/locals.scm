[
  (block)
  (fnexpr)
  (fundecl)
  (matchrule)
  (puredecl)
] @local.scope

(pparameter
  (pattern
    (identifier
      (varid) @local.definition.variable.parameter)))

(decl
  val: (pattern
    (identifier
      (varid) @local.definition.variable)))

(decl
  var: (binder
    (qidentifier
      (identifier
        (varid) @local.definition.variable))))

(name
  (qidentifier
    (identifier
      (varid) @local.reference)))
