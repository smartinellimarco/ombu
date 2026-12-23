; From nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

(scope) @namespace

((scoped_identifier
  (scope) @namespace
  (identifier) @constant.builtin.boolean)
  (#eq? @namespace "v:")
  (#any-of? @constant.builtin.boolean "true" "false"))

((scoped_identifier
  (scope) @namespace
  (identifier) @constant.builtin)
  (#eq? @namespace "v:")
  (#any-of? @constant.builtin "null" "none"))

(parameters
  (identifier) @variable.parameter)

(default_parameter
  name: (identifier) @variable.parameter)

(lambda_expression
  (identifier) @variable.parameter
  .
  [
    ","
    "->"
  ])

[
  (option)
  (env_variable)
  (register)
] @variable.builtin

(field_expression
  field: (identifier) @variable.other.member)
(function_declaration
  name: (identifier) @function)

(function_declaration
  name: (scoped_identifier
    (identifier) @function))

(function_declaration
  name: (field_expression
    field: (identifier) @function.method))

(call_expression
  function: (identifier) @function)

(call_expression
  function: (scoped_identifier
    (identifier) @function))

(call_expression
  function: (field_expression
    field: (identifier) @function.method))

(method_expression
  function: (identifier) @function.method)

(method_expression
  function: (scoped_identifier
    (identifier) @function.method))
(command_name) @keyword
((command
  name: (command_name) @keyword
  arguments: (arguments) @constant)
  (#any-of? @keyword "norm" "norma" "normal"))

((command
  name: (command_name) @keyword
  arguments: (arguments) @string)
  (#any-of? @keyword
    "colo" "color" "colors" "colorsc" "colorsch" "colorsche" "colorschem" "colorscheme"))

((command
  name: (command_name) @keyword
  arguments: (arguments) @string.special)
  (#any-of? @keyword
    "scripte" "scripten" "scriptenc" "scriptenco" "scriptencod" "scriptencodi" "scriptencodin"
    "scriptencoding"))

((command
  name: (command_name) @keyword
  arguments: (arguments) @type)
  (#any-of? @keyword "echoh" "echohl"))

((command
  name: (command_name) @keyword
  arguments: (arguments) @string.special.path)
  (#any-of? @keyword
    "e" "ed" "edi" "edit" "ex" "fin" "find" "vi" "vis" "visu" "visua" "visual" "vie" "view" "so"
    "sou" "sour" "sourc" "source" "ru" "run" "runt" "runti" "runtim" "runtime"))
((command
  name: (command_name) @keyword
  arguments: (arguments) @keyword.storage.modifier)
  (#any-of? @keyword "filet" "filety" "filetyp" "filetype" "aug" "augr" "augro" "augrou" "augroup")
  (#any-of? @keyword.storage.modifier
    "on" "off" "detect" "plugin on" "plugin off" "indent on" "indent off" "plugin indent on"
    "plugin indent off" "indent plugin on" "indent plugin off" "END" "End" "end"))
((command
  name: (command_name) @keyword.control.return)
  (#any-of? @keyword.control.return "retu" "retur" "return" "fini" "finis" "finish"))

((command
  name: (command_name) @keyword.control.exception)
  (#any-of? @keyword.control.exception "th" "thr" "thro" "throw"))

((command
  name: (command_name) @keyword.control.repeat)
  (#any-of? @keyword.control.repeat "brea" "break" "con" "cont" "conti" "contin" "continu" "continue"))

(command_statement
  defined: (command_name) @function.macro)

(command_statement
  replacement: (arguments) @string)

(command_attribute
  name: (attribute_name) @variable.other.member)

(command_modifier
  name: (command_name) @keyword.storage.modifier)

(user_command
  name: (command_name) @function.macro)
[
  "if"
  "elseif"
  "else"
  "endif"
] @keyword.control.conditional

[
  "while"
  "endwhile"
  "for"
  "endfor"
  "in"
] @keyword.control.repeat

[
  "try"
  "catch"
  "finally"
  "endtry"
] @keyword.control.exception

[
  "function"
  "endfunction"
] @keyword.function

[
  "augroup"
  "END"
] @keyword

(augroup_name) @namespace

[
  "range"
  "abort"
  "dict"
  "closure"
] @keyword

(heredoc
  (parameter) @keyword)
[
  "clear"
  "default"
  "link"
] @keyword

(hl_group) @type

(hl_key) @variable.other.member

(hl_value) @constant

"NONE" @constant.builtin
[
  "keyword"
  "match"
  "region"
  "cluster"
  "sync"
  "list"
  "include"
  "case"
  "spell"
  "conceal"
  "foldlevel"
  "iskeyword"
  "on"
  "off"
  "enable"
  "manual"
  "reset"
  "fromstart"
  "ccomment"
  "linecont"
  "grouphere"
  "groupthere"
] @keyword

[
  "minlines"
  "maxlines"
  "lines"
  "linebreaks"
] @variable.other.member

(syntax_argument
  name: _ @variable.other.member)

(syntax_region_pattern
  name: _ @variable.other.member)

(keyword) @string

(pattern_offset) @string.special

(filename) @string.special.path

(value) @constant
(map_argument) @constant.builtin

(keycode) @constant.character.escape

(menu_priority) @constant.numeric.integer
(au_event) @constant

(au_pattern) @string.special

(au_option) @keyword.storage.modifier
(option_name) @variable.builtin

(set_value) @string

((set_value) @constant.numeric.integer
  (#match? @constant.numeric.integer "^\\d+$"))

((set_item
  option: (option_name) @variable.builtin
  value: [
    (identifier) @function
    (scoped_identifier
      (identifier) @function)
    (field_expression
      field: (identifier) @function)
  ])
  (#any-of? @variable.builtin
    "tagfunc" "tfu" "completefunc" "cfu" "omnifunc" "ofu" "operatorfunc" "opfunc" "findfunc" "ffu"
    "thesaurusfunc" "tsrfu" "quickfixtextfunc" "qftf"))

[
  (marker_definition)
  (endmarker)
] @label

[
  (bang)
  "%!"
] @punctuation.special

(range) @constant

(pattern) @string.regexp

(replacement) @string

(flags) @constant.character.escape
[
  (string_literal)
  (interpolated_string)
] @string

(heredoc
  (body) @string)

(integer_literal) @constant.numeric.integer

(float_literal) @constant.numeric.float

(blob_literal) @constant.numeric.integer

(literal_key) @variable.other.member

(spread) @punctuation.special
[
  "="
  "+="
  "-="
  "*="
  "/="
  "%="
  ".="
  "..="
  "^="
  "+"
  "-"
  "*"
  "/"
  "%"
  "."
  ".."
  "&&"
  "||"
  "??"
  "!"
  "?"
  "&"
  "&vi"
  "&vim"
  "=="
  "==#"
  "==?"
  "!="
  "!=#"
  "!=?"
  ">"
  ">#"
  ">?"
  ">="
  ">=#"
  ">=?"
  "<"
  "<#"
  "<?"
  "<="
  "<=#"
  "<=?"
  "=~"
  "=~#"
  "=~?"
  "!~"
  "!~#"
  "!~?"
] @operator

(set_item
  ":" @operator)

[
  "is"
  "is#"
  "is?"
  "isnot"
  "isnot#"
  "isnot?"
] @keyword.operator

(ternary_expression
  [
    "?"
    ":"
  ] @operator)
[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "#{"
] @punctuation.bracket

(interpolation
  [
    "{"
    "%{"
    "}"
    "%}"
  ] @punctuation.special)

[
  ","
  ";"
  "|"
] @punctuation.delimiter

(dictionary_entry
  ":" @punctuation.delimiter)

(slice_expression
  ":" @punctuation.delimiter)

(field_expression
  "." @punctuation.delimiter)
"->" @punctuation.delimiter
[
  (comment)
  (line_continuation_comment)
]  @comment

(shebang) @keyword.directive

(comment) @comment.line

(line_continuation_comment) @comment.line

[
  (shebang)
  (vim9_definition)
] @keyword.directive

(call_expression
  function: (identifier) @function.builtin
  (#match? @function.builtin "^[a-z][a-z0-9_]*$"))

(command
  name: (command_name) @keyword.control.import
  (#any-of? @keyword.control.import
    "ru" "run" "runt" "runti" "runtim" "runtime" "so" "sou" "sour" "sourc" "source"))
