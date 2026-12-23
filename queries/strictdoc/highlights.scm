; From Helix (MPL-2.0).

; The parts of a document
[
  "[/SECTION]"
  "[DOCUMENT]"
  "[DOCUMENT_FROM_FILE]"
  "[GRAMMAR]"
  "[SECTION]"
] @markup.heading

[
  (sdoc_composite_node_closing)
  (sdoc_composite_node_opening)
  (sdoc_node_opening)
] @markup.heading

; Fields
[
  "AUTO_LEVELS"
  "CLASSIFICATION"
  "DATE"
  "DEFAULT_VIEW"
  "ELEMENTS"
  "ENABLE_MID"
  "FIELDS"
  "FILE"
  "FORMAT"
  "FUNCTION"
  "HIDDEN_TAGS"
  "HUMAN_TITLE"
  "ID"
  "IMPORT_FROM_FILE"
  "IS_COMPOSITE"
  "LAYOUT"
  "LEVEL"
  "LINE_RANGE"
  "MARKUP"
  "METADATA"
  "MID"
  "NAME"
  "NODE_IN_TOC"
  "OBJECT_TYPE"
  "OPTIONS"
  "PLACEMENT"
  "PREFIX"
  "PROPERTIES"
  "RELATIONS"
  "RELATIONS:"
  "REQUIRED"
  "REQUIREMENT_IN_TOC"
  "REQUIREMENT_STYLE"
  "REQ_PREFIX"
  "ROLE"
  "ROOT"
  "TAG"
  "TAGS"
  "TITLE"
  "TYPE"
  "UID"
  "VALUE"
  "VERSION"
  "VIEWS"
  "VIEW_STYLE"
  "VISIBLE_FIELDS"
] @variable.other.member

(field_name) @variable.other.member

(document_custom_metadata_key) @variable.other.member

(grammar_field_title
  title: (field_name) @label)

; Values
[
  (date)
  (file_path)
  (single_line_string)
] @string

(source_file
  title: (single_line_string) @markup.heading)

(section_body
  title: (single_line_string) @markup.heading)

[
  (req_reference_value_id)
  (uid_string)
] @string.special.symbol

[
  (requirement_type)
  (role_id)
] @type

(grammar_element
  requirement_type: (requirement_type) @type)

[
  (auto_levels_choice)
  (boolean_choice)
] @constant.builtin.boolean

[
  "Off"
  "On"
] @constant.builtin.boolean

[
  (layout_choice)
  (markup_choice)
  (style_choice)
] @constant.builtin

[
  "Child"
  "Default"
  "File"
  "Inline"
  "MultipleChoice"
  "Narrative"
  "Parent"
  "Plain"
  "Simple"
  "SingleChoice"
  "String"
  "Table"
  "Tag"
  "Zebra"
] @constant.builtin

(choice_option) @type.enum.variant

; Text
[
  (multiline_closing_token)
  (multiline_opening_token)
] @punctuation.special

(anchor) @label

(inline_link) @markup.link.url

[
  ","
  ":"
] @punctuation.delimiter

"-" @markup.list.unnumbered
