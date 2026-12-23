; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (anonymous_function)
  (stab_clause)
] @local.scope

((call
  target: (identifier) @_def) @local.scope
  (#any-of? @_def "def" "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))

(stab_clause
  left: (arguments
    (identifier) @local.definition.variable.parameter))

(stab_clause
  left: (binary_operator
    left: (arguments
      (identifier) @local.definition.variable.parameter)))

((call
  target: (identifier) @_def
  (arguments
    (call
      (arguments
        (identifier) @local.definition.variable.parameter))))
  (#any-of? @_def "def" "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))

((call
  target: (identifier) @_def
  (arguments
    (binary_operator
      left: (call
        (arguments
          (identifier) @local.definition.variable.parameter))
      operator: "when")))
  (#any-of? @_def "def" "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))

((call
  target: (identifier) @_def
  (arguments
    (call
      (arguments
        (binary_operator
          left: (identifier) @local.definition.variable.parameter
          operator: "\\\\")))))
  (#any-of? @_def "def" "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))

(binary_operator
  left: (identifier) @local.definition.variable
  operator: "=")

(binary_operator
  left: (tuple
    (identifier) @local.definition.variable)
  operator: "=")

(identifier) @local.reference

(call
  target: (identifier) @_)

(dot
  right: (identifier) @_)

(unary_operator
  operator: "@"
  operand: (identifier) @_)
