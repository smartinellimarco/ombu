((call
  target: (identifier) @_def
  (arguments
    (alias) @name)) @definition.module
  (#any-of? @_def "defmodule" "defprotocol"))

((call
  target: (identifier) @_def
  (arguments
    [
      (identifier) @name
      (call
        target: (identifier) @name)
      (binary_operator
        left: (call
          target: (identifier) @name)
        operator: "when")
    ])) @definition.function
  (#any-of? @_def "def" "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))
