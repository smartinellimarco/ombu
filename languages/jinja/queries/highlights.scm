; inherits: _jinja

((filter_name) @function.builtin
  (#any-of? @function.builtin
    "abs" "attr" "batch" "capitalize" "center" "count" "d" "default" "dictsort" "e" "escape" "filesizeformat" "first"
    "float" "forceescape" "format" "groupby" "indent" "int" "items" "join" "last" "length" "list" "lower" "map" "max"
    "min" "pprint" "random" "reject" "rejectattr" "replace" "reverse" "round" "safe" "select" "selectattr" "slice"
    "sort" "string" "striptags" "sum" "title" "tojson" "trim" "truncate" "unique" "upper" "urlencode" "urlize"
    "wordcount" "wordwrap" "xmlattr"))

((call
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "caller" "cycler" "dict" "joiner" "lipsum" "namespace" "range" "super"))
