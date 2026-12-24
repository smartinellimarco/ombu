; inherits: _jinja

((filter_name) @function.builtin
  (#any-of? @function.builtin
    "abs" "batch" "capitalize" "center" "default" "dictsort" "dump" "e" "escape" "first" "float" "forceescape"
    "groupby" "indent" "int" "join" "last" "length" "list" "lower" "nl2br" "random" "reject" "rejectattr" "replace"
    "reverse" "round" "safe" "select" "selectattr" "slice" "sort" "string" "striptags" "sum" "title" "trim" "truncate"
    "upper" "urlencode" "urlize" "wordcount"))

((call
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "caller" "cycler" "joiner" "range" "super"))

(front_matter) @markup.raw
