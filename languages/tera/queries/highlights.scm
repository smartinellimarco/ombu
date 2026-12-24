; inherits: _jinja
; The names come from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((identifier) @variable.builtin
  (#any-of? @variable.builtin
    "__tera_context" "loop" "self"))

((filter_name) @function.builtin
  (#any-of? @function.builtin
    "abs" "addslashes" "as_str" "b64_decode" "b64_encode" "capitalize" "concat" "date" "default" "escape"
    "escape_html" "escape_xml" "filesize_format" "filesizeformat" "filter" "first" "float" "format" "get" "group_by"
    "indent" "int" "join" "json_encode" "keys" "last" "length" "linebreaksbr" "lower" "map" "newlines_to_br" "nth"
    "pairs" "pluralize" "regex_replace" "replace" "reverse" "round" "safe" "slice" "slug" "slugify" "sort" "spaceless"
    "split" "str" "striptags" "title" "trim" "trim_end" "trim_end_matches" "trim_start" "trim_start_matches"
    "truncate" "unique" "upper" "urlencode" "urlencode_strict" "values" "wordcount"))

((test_name) @function.builtin
  (#any-of? @function.builtin
    "array" "bool" "containing" "defined" "divisible_by" "ending" "even" "float" "integer" "iterable" "map" "none"
    "number" "odd" "starting" "string" "undefined"))

((call
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "get_env" "get_random" "now" "range" "super" "throw"))

(front_matter) @markup.raw

; Components
(component_name) @function

(component_definition
  name: (tag_name) @keyword.function)

(component_definition
  name: (tag_name)
  name: (tag_name) @keyword.function)

(type) @type.builtin

(attribute
  (argument_name) @attribute)

(component
  [
    "/>"
    "<"
  ] @punctuation.bracket)

(component_statement
  [
    "</"
    "<"
    ">"
  ] @punctuation.bracket)
