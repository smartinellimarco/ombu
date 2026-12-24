; inherits: _jinja
; The names come from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((identifier) @variable.builtin
  (#any-of? @variable.builtin
    "_charset" "_context" "_self" "app" "loop"))

((filter_name) @function.builtin
  (#any-of? @function.builtin
    "abs" "batch" "capitalize" "column" "convert_encoding" "country_name" "currency_name" "currency_symbol" "data_uri"
    "date" "date_modify" "default" "e" "escape" "filter" "find" "first" "format" "format_currency" "format_date"
    "format_datetime" "format_number" "format_time" "html_to_markdown" "inky_to_html" "inline_css" "invoke" "join"
    "json_encode" "keys" "language_name" "last" "length" "locale_name" "lower" "map" "markdown_to_html" "merge"
    "nl2br" "number_format" "plural" "raw" "reduce" "replace" "reverse" "round" "shuffle" "singular" "slice" "slug"
    "sort" "spaceless" "split" "striptags" "timezone_name" "title" "trim" "u" "upper" "url_encode"))

((call
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "attribute" "block" "constant" "country_names" "currency_names" "cycle" "date" "dump" "enum" "enum_cases"
    "html_classes" "html_cva" "include" "language_names" "locale_names" "max" "min" "parent" "random" "range"
    "script_names" "source" "template_from_string" "timezone_names"))

(line_comment) @comment.line
