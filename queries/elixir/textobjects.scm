; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((call
  target: (identifier) @_def
  (do_block) @function.inside) @function.around
  (#any-of? @_def "def" "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))

((call
  target: (identifier) @_def
  (arguments
    (keywords
      (pair
        value: (_) @function.inside)))) @function.around
  (#any-of? @_def "def" "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))

((call
  target: (identifier) @_def
  (arguments
    [
      (call)
      (identifier)
    ]
    .)
  .) @function.around
  (#any-of? @_def "def" "defdelegate" "defguard" "defguardp" "defmacro" "defmacrop" "defn" "defnp" "defp"))

(anonymous_function
  (stab_clause
    right: (body) @function.inside)) @function.around

((call
  target: (identifier) @_def
  (do_block) @class.inside) @class.around
  (#any-of? @_def "defimpl" "defmodule" "defprotocol"))

((call
  target: (identifier) @_def
  (do_block) @test.inside) @test.around
  (#any-of? @_def "describe" "test"))

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(map_content
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(keywords
  ((pair
    value: (_) @entry.inside) @entry.around
    .
    ","? @entry.around))

(stab_clause
  right: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
