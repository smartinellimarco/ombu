; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (defProc)
  (exceptionHandler)
  (lambda)
] @local.scope

(defProc
  header: (declProc
    args: (declArgs
      (declArg
        name: (identifier) @local.definition.variable.parameter))))

(lambda
  args: (declArgs
    (declArg
      name: (identifier) @local.definition.variable.parameter)))

(defProc
  local: (declVars
    (declVar
      name: (identifier) @local.definition.variable)))

(exceptionHandler
  variable: (identifier) @local.definition.variable)

(identifier) @local.reference

(exprDot
  rhs: (identifier) @_)

(exprCall
  entity: (identifier) @_)

(typeref
  (identifier) @_)
