; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Commands
(command_name) @function

(_
  command: _ @function)

((command_name) @constant.character.escape
  (#match? @constant.character.escape "^\\\\[^a-zA-Z@]"))

(generic_command
  (command_name) @keyword.control.conditional
  (#match? @keyword.control.conditional "^\\\\(if[a-zA-Z@]*|else|fi|or)$"))

(escaped_character) @constant.character.escape

(math_delimiter
  left_command: _ @function
  left_delimiter: _ @punctuation.bracket
  right_command: _ @function
  right_delimiter: _ @punctuation.bracket)

(key_value_pair
  key: (_) @variable.parameter)

(placeholder) @variable.parameter

(argc) @constant.numeric.integer

(value_literal) @constant.numeric.integer

; Definitions
[
  (new_command_definition
    command: _ @keyword.function)
  (old_command_definition
    command: _ @keyword.function)
  (let_command_definition
    command: _ @keyword.function)
  (paired_delimiter_definition
    command: _ @keyword.function)
]

[
  (acronym_definition
    command: _ @keyword.storage.type)
  (color_definition
    command: _ @keyword.storage.type)
  (color_set_definition
    command: _ @keyword.storage.type)
  (environment_definition
    command: _ @keyword.storage.type)
  (glossary_entry_definition
    command: _ @keyword.storage.type)
  (theorem_definition
    command: _ @keyword.storage.type)
  (counter_declaration
    command: _ @keyword.storage.type)
]

(environment_definition
  name: (curly_group_text
    (_) @label))

(theorem_definition
  name: (curly_group_text_list
    (_) @label))

(_
  counter: (curly_group_word
    (word) @variable))

(_
  supercounter: (_
    (word) @variable))

[
  (color_definition
    name: (curly_group_text
      (_) @constant))
  (color_reference
    name: (curly_group_text
      (_) @constant))
]

[
  (acronym_definition
    name: (curly_group_text
      (_) @label))
  (glossary_entry_definition
    name: (curly_group_text
      (_) @label))
]

; Environments
(begin
  command: _ @keyword
  name: (curly_group_text
    (_) @label))

(end
  command: _ @keyword
  name: (curly_group_text
    (_) @label))

; Sections
(title_declaration
  command: _ @markup.heading.marker
  text: (curly_group
    (_) @markup.heading.1))

(title_declaration
  options: (brack_group
    (_) @markup.heading.1))

(part
  command: _ @markup.heading.marker
  text: (curly_group
    (_) @markup.heading.2))

(part
  toc: (brack_group
    (_) @markup.heading.2))

(chapter
  command: _ @markup.heading.marker
  text: (curly_group
    (_) @markup.heading.2))

(chapter
  toc: (brack_group
    (_) @markup.heading.2))

(section
  command: _ @markup.heading.marker
  text: (curly_group
    (_) @markup.heading.3))

(section
  toc: (brack_group
    (_) @markup.heading.3))

(subsection
  command: _ @markup.heading.marker
  text: (curly_group
    (_) @markup.heading.4))

(subsection
  toc: (brack_group
    (_) @markup.heading.4))

(subsubsection
  command: _ @markup.heading.marker
  text: (curly_group
    (_) @markup.heading.5))

(subsubsection
  toc: (brack_group
    (_) @markup.heading.5))

(paragraph
  command: _ @markup.heading.marker
  text: (curly_group
    (_) @markup.heading.6))

(paragraph
  toc: (brack_group
    (_) @markup.heading.6))

(subparagraph
  command: _ @markup.heading.marker
  text: (curly_group
    (_) @markup.heading.6))

(subparagraph
  toc: (brack_group
    (_) @markup.heading.6))

(author_declaration
  command: _ @markup.heading.marker)

(generic_environment
  (begin
    name: (curly_group_text
      (_) @_name))
  .
  (curly_group
    (_) @markup.heading)
  (#eq? @_name "frame"))

((generic_command
  command: (command_name) @_name
  arg: (curly_group
    (_) @markup.heading))
  (#any-of? @_name "\\framesubtitle" "\\frametitle"))

"\\item" @markup.list.unnumbered

(generic_environment
  begin: (begin
    name: (curly_group_text
      (_) @_name))
  (enum_item
    "\\item" @markup.list.numbered)
  (#eq? @_name "enumerate"))

; Text
((generic_command
  command: (command_name) @_name
  arg: (curly_group
    (_) @markup.italic))
  (#any-of? @_name "\\emph" "\\mathit" "\\textit" "\\textsl"))

((generic_command
  command: (command_name) @_name
  arg: (curly_group
    (_) @markup.bold))
  (#any-of? @_name "\\mathbf" "\\textbf"))

((generic_command
  command: (command_name) @_name
  arg: (curly_group
    (_) @markup.raw.inline))
  (#any-of? @_name "\\lstinline" "\\mathtt" "\\texttt" "\\verb"))

; Links
(label_definition
  name: (curly_group_label
    (_) @label))

[
  (label_number
    name: (curly_group_label
      (_) @label))
  (label_reference
    names: (curly_group_label_list
      (_) @markup.link.label))
  (label_reference_range
    from: (curly_group_label
      (_) @markup.link.label))
  (label_reference_range
    to: (curly_group_label
      (_) @markup.link.label))
  (citation
    keys: (curly_group_text_list
      (_) @markup.link.label))
  (acronym_reference
    name: (curly_group_text
      (_) @markup.link.label))
  (glossary_entry_reference
    name: (curly_group_text
      (_) @markup.link.label))
]

(hyperlink
  uri: (curly_group_uri
    (_) @markup.link.url))

(hyperlink
  label: (curly_group
    (_) @markup.link.text))

; Files and packages
(class_include
  command: _ @keyword.control.import
  path: (curly_group_path
    (path) @namespace))

(package_include
  command: _ @keyword.control.import
  paths: (curly_group_path_list
    (path) @namespace))

(tikz_library_import
  command: _ @keyword.control.import
  paths: (curly_group_path_list
    (path) @namespace))

(bibstyle_include
  command: _ @keyword.control.import
  path: (curly_group_path
    (path) @string.special.path))

(bibtex_include
  command: _ @keyword.control.import
  paths: (curly_group_path_list
    (path) @string.special.path))

(graphics_include
  command: _ @keyword.control.import
  path: (curly_group_path
    (path) @string.special.path))

(inkscape_include
  command: _ @keyword.control.import
  path: (curly_group_path
    (path) @string.special.path))

(latex_include
  command: _ @keyword.control.import
  path: (curly_group_path
    (path) @string.special.path))

(svg_include
  command: _ @keyword.control.import
  path: (curly_group_path
    (path) @string.special.path))

(verbatim_include
  command: _ @keyword.control.import
  path: (curly_group_path
    (path) @string.special.path))

(import_include
  command: _ @keyword.control.import
  directory: (curly_group_path
    (path) @string.special.path)
  file: (curly_group_path
    (path) @string.special.path))

(biblatex_include
  "\\addbibresource" @keyword.control.import
  glob: (curly_group_glob_pattern
    (_) @string.special.path))

; Formulas
[
  "$"
  "$$"
  "\\("
  "\\)"
  "\\["
  "\\]"
] @punctuation.special

[
  (operator)
  "="
  "^"
  "_"
] @operator

(delimiter) @punctuation.delimiter

; `math-operator` is one name
(begin
  name: (curly_group_text
    (text
      (operator) @label)))

(end
  name: (curly_group_text
    (text
      (operator) @label)))

"," @punctuation.delimiter

[
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

; Taken as it is written
(verbatim_environment
  verbatim: (comment) @markup.raw.block)

(source_code) @markup.raw.block

; Comments
(line_comment) @comment.line

[
  (block_comment)
  (comment_environment
    comment: (comment))
] @comment.block

((line_comment) @keyword.directive
  (#match? @keyword.directive "^%(&| *!T[eE]X)"))
