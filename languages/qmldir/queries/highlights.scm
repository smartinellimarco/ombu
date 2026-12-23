; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

(unit) @string

((unit) @string.special.path
  (#match? @string.special.path "[./]"))

; MyType 1.0 MyType.qml
(command
  (identifier) @type)

((command
  (keyword) @_keyword
  .
  (unit) @type)
  (#any-of? @_keyword "classname" "internal" "singleton"))

((command
  (keyword) @_keyword
  .
  (unit) @namespace)
  (#any-of? @_keyword "depends" "module"))

((command
  (identifier) @_keyword
  .
  (unit) @namespace)
  (#eq? @_keyword "import"))

((command
  .
  (_) @_modifier
  .
  (unit) @_import
  .
  (unit) @namespace)
  (#any-of? @_modifier "default" "optional")
  (#eq? @_import "import"))

; Versions
(number) @constant.numeric.integer

(float) @constant.numeric.float

((unit) @constant.builtin
  (#eq? @constant.builtin "auto"))

; Keywords. The grammar doesn't know the newer ones, nor what goes after `optional`.
(keyword) @keyword

((keyword) @keyword.storage.type
  (#eq? @keyword.storage.type "module"))

((keyword) @keyword.storage.modifier
  (#any-of? @keyword.storage.modifier "internal" "optional" "singleton"))

((keyword) @keyword.control.import
  (#eq? @keyword.control.import "depends"))

((command
  .
  (identifier) @keyword.storage.modifier)
  (#any-of? @keyword.storage.modifier "default" "static" "system"))

((command
  .
  (identifier) @keyword.control.import)
  (#eq? @keyword.control.import "import"))

((command
  .
  (_) @_modifier
  .
  (unit) @keyword)
  (#eq? @_modifier "optional")
  (#eq? @keyword "plugin"))

((command
  .
  (_) @_modifier
  .
  (unit) @keyword.control.import)
  (#any-of? @_modifier "default" "optional")
  (#eq? @keyword.control.import "import"))
