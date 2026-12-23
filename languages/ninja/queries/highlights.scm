; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

; Variables. What a rule and a pool are told has a fixed name, and a build may tell it again.
(let
  name: (identifier) @variable)

(expansion
  (identifier) @variable)

((expansion
  (identifier) @variable.builtin)
  (#any-of? @variable.builtin "in" "in_newline" "out"))

(manifest
  ((let
    name: (identifier) @variable.builtin)
    (#any-of? @variable.builtin "builddir" "ninja_required_version")))

[
  (pool
    (body
      (let
        name: (identifier) @variable.other.member)))
  (rule
    (body
      (let
        name: (identifier) @variable.other.member)))
]

(build
  (body
    ((let
      name: (identifier) @variable.other.member)
      (#any-of? @variable.other.member "command"
        "depfile" "deps" "description" "dyndep" "generator" "msvc_deps_prefix" "pool" "restat" "rspfile"
        "rspfile_content"))))

; Values
(text) @string

((text) @constant.numeric.integer
  (#match? @constant.numeric.integer "^\\s*[0-9]+\\s*$"))

((let
  name: (identifier) @_name
  value: (text) @constant.numeric.float)
  (#eq? @_name "ninja_required_version"))

((let
  name: (identifier) @_name
  value: (text) @string.special.path)
  (#any-of? @_name "builddir" "depfile" "dyndep" "rspfile"))

((let
  name: (identifier) @_name
  value: (text) @constant.builtin)
  (#eq? @_name "deps")
  (#match? @constant.builtin "^\\s*(gcc|msvc)\\s*$"))

(path) @string.special.path

[
  (quote)
  (split)
] @constant.character.escape

; Rules and pools
(rule
  name: (identifier) @function)

(build
  rule: (identifier) @function)

((build
  rule: (identifier) @function.builtin)
  (#eq? @function.builtin "phony"))

(pool
  name: (identifier) @type)

((let
  name: (identifier) @_name
  value: (text) @type)
  (#eq? @_name "pool"))

((let
  name: (identifier) @_name
  value: (text) @type.builtin)
  (#eq? @_name "pool")
  (#match? @type.builtin "^\\s*console\\s*$"))

; Keywords
[
  "build"
  "default"
] @keyword

"rule" @keyword.function

"pool" @keyword.storage.type

[
  "include"
  "subninja"
] @keyword.control.import

; Signs
[
  "="
  "|"
  "|@"
  "||"
] @operator

":" @punctuation.delimiter

(expansion
  [
    "$"
    "{"
    "}"
  ] @punctuation.special)
