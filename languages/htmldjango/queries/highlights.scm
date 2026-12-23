; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(variable_name) @variable

((variable_name) @variable.builtin
  (#match? @variable.builtin "^(block|forloop|request|user|messages|perms|csrf_token)(\\.|$)"))

(unpaired_statement
  (variable
    (variable_name) @variable.parameter)
  .
  "=")

; Filters
(filter_name) @function

((filter_name) @function.builtin
  (#any-of? @function.builtin "add"
    "addslashes" "capfirst" "center" "cut" "date" "default" "default_if_none" "dictsort" "dictsortreversed"
    "divisibleby" "escape" "escapejs" "escapeseq" "filesizeformat" "first" "floatformat" "force_escape"
    "get_digit" "iriencode" "join" "json_script" "last" "length" "linebreaks" "linebreaksbr" "linenumbers"
    "ljust" "lower" "make_list" "phone2numeric" "pluralize" "pprint" "random" "rjust" "safe" "safeseq"
    "slice" "slugify" "stringformat" "striptags" "time" "timesince" "timeuntil" "title" "truncatechars"
    "truncatechars_html" "truncatewords" "truncatewords_html" "unordered_list" "upper" "urlencode" "urlize"
    "urlizetrunc" "wordcount" "wordwrap" "yesno"))

(filter_argument) @variable

(filter
  [
    "\""
    "'"
  ] @string
  .
  (filter_argument) @string
  .
  [
    "\""
    "'"
  ] @string)

((filter_argument) @constant.numeric.integer
  (#match? @constant.numeric.integer "^[0-9]+$"))

((filter_argument) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "False" "True"))

(string) @string

; Tags: those a library brings are functions
(tag_name) @function

((tag_name) @keyword
  (#any-of? @keyword "autoescape"
    "block" "blocktrans" "blocktranslate" "csrf_token" "cycle" "debug" "endautoescape" "endblock"
    "endblocktrans" "endblocktranslate" "endfilter" "endlanguage" "endlocalize" "endspaceless" "endwith"
    "filter" "firstof" "language" "localize" "lorem" "now" "plural" "querystring" "regroup" "resetcycle"
    "spaceless" "templatetag" "trans" "translate" "url" "widthratio" "with"))

((tag_name) @keyword.control.conditional
  (#any-of? @keyword.control.conditional "elif"
    "else" "endif" "endifchanged" "endifequal" "endifnotequal" "if" "ifchanged" "ifequal" "ifnotequal"))

((tag_name) @keyword.control.repeat
  (#any-of? @keyword.control.repeat "empty" "endfor" "for"))

((tag_name) @keyword.control.import
  (#any-of? @keyword.control.import "extends" "include" "load"))

((tag_name) @keyword.directive
  (#any-of? @keyword.directive "endverbatim" "verbatim"))

((paired_statement
  .
  "{%"
  .
  (tag_name) @_tag
  .
  (variable
    (variable_name) @label))
  (#eq? @_tag "block"))

((unpaired_statement
  (tag_name) @_tag
  (variable
    (variable_name) @namespace))
  (#eq? @_tag "load"))

((unpaired_statement
  (tag_name) @_tag
  .
  (string) @string.special.path)
  (#any-of? @_tag "extends" "include"))

(keyword) @keyword

(keyword_operator) @keyword.operator

; Literals and signs
(number) @constant.numeric.integer

(boolean) @constant.builtin.boolean

[
  (operator)
  "="
  "|"
] @operator

[
  ","
  ":"
] @punctuation.delimiter

[
  (end_paired_statement)
  "%}"
  "{%"
  "{{"
  "}}"
] @punctuation.special

[
  (paired_comment)
  (unpaired_comment)
] @comment.block
