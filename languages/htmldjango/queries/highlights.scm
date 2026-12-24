; inherits: _jinja
; The names come from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((identifier) @variable.builtin
  (#any-of? @variable.builtin
    "block" "csrf_token" "forloop" "messages" "perms" "request" "user"))

((filter_name) @function.builtin
  (#any-of? @function.builtin
    "add" "addslashes" "capfirst" "center" "cut" "date" "default" "default_if_none" "dictsort" "dictsortreversed"
    "divisibleby" "escape" "escapejs" "escapeseq" "filesizeformat" "first" "floatformat" "force_escape" "get_digit"
    "iriencode" "join" "json_script" "last" "length" "linebreaks" "linebreaksbr" "linenumbers" "ljust" "lower"
    "make_list" "phone2numeric" "pluralize" "pprint" "random" "rjust" "safe" "safeseq" "slice" "slugify"
    "stringformat" "striptags" "time" "timesince" "timeuntil" "title" "truncatechars" "truncatechars_html"
    "truncatewords" "truncatewords_html" "unordered_list" "upper" "urlencode" "urlize" "urlizetrunc" "wordcount"
    "wordwrap" "yesno"))

; {% load static %}
((tag
  name: (tag_name) @_tag
  (identifier) @namespace)
  (#eq? @_tag "load")
  (#not-eq? @namespace "from"))
