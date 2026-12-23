(word) @string

(field_name) @variable.other.member

(section_type) @keyword.storage.type

(section
  name: (word) @type)

[
  "elif"
  "else"
  "if"
] @keyword.control.conditional

; Values

(text) @string

(string) @string

(escape_sequence) @constant.character.escape

(option) @variable.parameter

(url) @string.special.url

(number) @constant.numeric.integer

(version) @constant.numeric.float

; os(windows), impl(ghc >= 9.0), flag(dev)

(call
  function: (identifier) @function.builtin)

(call
  (word) @constant)

(boolean) @constant.builtin.boolean

; Packages, modules and what has a list of names

((field
  name: (field_name) @_name
  value: (value
    (word) @namespace))
  (#match? @_name
    "(?i)^(autogen-modules|exposed-modules|exposed|other-modules|reexported-modules|signatures|virtual-modules)$"))

((field
  name: (field_name) @_name
  value: (value
    .
    (word) @namespace))
  (#match? @_name "(?i)^(build-depends|build-tool-depends|build-tools|constraints|mixins|pkgconfig-depends|setup-depends)$"))

((field
  name: (field_name) @_name
  value: (value
    (sign) @_comma
    .
    (word) @namespace))
  (#match? @_name "(?i)^(build-depends|build-tool-depends|build-tools|constraints|mixins|pkgconfig-depends|setup-depends)$")
  (#eq? @_comma ","))

((field
  name: (field_name) @_name
  value: (value
    (word) @constant.builtin))
  (#match? @_name
    "(?i)^(build-type|default-extensions|default-language|extensions|license|other-extensions|other-languages|type)$"))

((field
  name: (field_name) @_name
  value: (value
    (word) @type))
  (#eq? @_name "import"))

((field
  name: (field_name) @_name
  value: (value
    (word) @constant.builtin.boolean))
  (#match? @constant.builtin.boolean "(?i)^(false|true)$"))

((field
  name: (field_name) @_name
  value: (value
    (word) @string.special.path))
  (#match? @_name
    "(?i)(^(asm|c|cmm|cxx|js)-sources|-(dir|dirs|file|files|includes)|^(includes|main-is|packages|optional-packages|extra-packages|subdir))$"))

; Signs

[
  ":"
  (sign)
] @punctuation.delimiter

((sign) @operator
  (#not-any-of? @operator "," ":" "(" ")" "{" "}"))

[
  "!"
  "&&"
  "||"
] @operator

[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

((sign) @punctuation.bracket
  (#any-of? @punctuation.bracket "(" ")" "{" "}"))

(comment) @comment.line
