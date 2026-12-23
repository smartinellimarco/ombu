; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; class and enum have no node: they are what is left of the statement
[
  (class_statement)
  (enum_statement)
] @keyword.storage.type

[
  (class_method_definition)
  (class_property_definition)
  (enum_member)
] @none

[
  (braced_variable)
  (variable)
] @variable

((variable) @variable.builtin
  (#match? @variable.builtin "(?i)^(\\$\\$|\\$\\?|\\$\\^|\\$_|\\$args|\\$consolefilename|\\$enabledexperimentalfeatures|\\$error|\\$event|\\$eventargs|\\$eventsubscriber|\\$executioncontext|\\$foreach|\\$home|\\$host|\\$input|\\$iscoreclr|\\$islinux|\\$ismacos|\\$iswindows|\\$lastexitcode|\\$matches|\\$myinvocation|\\$nestedpromptlevel|\\$pid|\\$profile|\\$psboundparameters|\\$pscmdlet|\\$pscommandpath|\\$psculture|\\$psdebugcontext|\\$psedition|\\$pshome|\\$psitem|\\$psscriptroot|\\$pssenderinfo|\\$psuiculture|\\$psversiontable|\\$pwd|\\$sender|\\$shellid|\\$stacktrace|\\$switch|\\$this)$"
))

((variable) @variable.builtin
  (#match? @variable.builtin "(?i)^[$]env:"))

((variable) @constant.builtin.boolean
  (#match? @constant.builtin.boolean "(?i)^[$](false|true)$"))

((variable) @constant.builtin
  (#match? @constant.builtin "(?i)^[$]null$"))

[
  (class_method_parameter
    (variable) @variable.parameter)
  (script_parameter
    (variable) @variable.parameter)
]

(class_property_definition
  (variable) @variable.other.member)

(member_access
  (member_name
    [
      (simple_name)
      (variable)
    ] @variable.other.member))

(key_expression
  (simple_name) @variable.other.member)

(data_name
  (simple_name) @variable)

; Commands
[
  (command_name)
  (path_command_name_token)
] @function

((command_name) @function.builtin
  (#match? @function.builtin "(?i)^(%|\\?|cd|cd\\.\\.|cd\\\\|cd\\~|clear-host|clear-item|clear-itemproperty|cls|compare-object|convert-path|copy-item|copy-itemproperty|echo|export-alias|export-modulemember|find-module|foreach-object|get-alias|get-host|get-item|get-itemproperty|get-itempropertyvalue|get-location|get-module|group-object|help|import-alias|import-module|install-module|invoke-expression|invoke-item|join-path|measure-object|move-item|move-itemproperty|new-alias|new-item|new-itemproperty|new-module|new-modulemanifest|new-object|out-host|out-string|pop-location|prompt|publish-module|push-location|read-host|remove-alias|remove-item|remove-itemproperty|remove-module|rename-item|rename-itemproperty|resolve-path|save-module|select-object|set-alias|set-item|set-itemproperty|set-location|sort-object|split-path|tee-object|test-modulemanifest|test-path|uninstall-module|update-module|update-modulemanifest|where-object|write-host)$"
))

; 1..10 in a foreach reads as a command
((command_name) @constant.numeric.integer
  (#match? @constant.numeric.integer "^[0-9]+[.][.][0-9]+$"))

(generic_token) @string

[
  (command_parameter)
  (foreach_parameter)
  (switch_parameter)
] @variable.parameter

; Functions
(function_name) @function

(class_method_definition
  (simple_name) @function.method)

(class_statement
  (simple_name) @_class
  (class_method_definition
    (simple_name) @constructor)
  (#eq? @constructor @_class))

(invokation_expression
  (member_name
    (simple_name) @function.method))

((invokation_expression
  (member_name
    (simple_name) @constructor))
  (#match? @constructor "(?i)^new$"))

; Types
(type_identifier) @type

(type_name
  (type_name
    (type_identifier) @namespace)
  (type_identifier))

((type_name
  .
  (type_identifier) @type.builtin
  .)
  (#match? @type.builtin "(?i)^(actionpreference|aliasinfo|applicationinfo|array|arraylist|bool|boolean|byte|char|cmdletinfo|commandinfo|commandparametersetinfo|commandtypes|confirmimpact|datetime|decimal|dictionary|dictionaryentry|directoryinfo|double|enum|errorrecord|externalscriptinfo|fileattributes|fileinfo|filterinfo|float|functioninfo|hashtable|int|int32|int64|long|math|moduletype|object|parametermetadata|path|pathinfo|pathinfostack|providerinfo|pscredential|pscustomobject|psdriveinfo|psmethod|psmoduleinfo|psobject|psreference|psscriptcmdlet|pstypename|psvariable|ref|regex|regexoptions|scopeditemoptions|scriptblock|sessionstateentryvisibility|single|stack|string|switchparameter|valuetype)$"
))

(class_statement
  (simple_name) @type)

(enum_statement
  (simple_name) @type)

(enum_member
  (simple_name) @type.enum.variant)

(attribute_name
  (type_spec
    (type_name
      (type_identifier) @attribute)))

(attribute_argument
  (simple_name) @variable.parameter)

; Literals
[
  (string_literal)
  (switch_clause_condition)
] @string

((switch_clause_condition) @keyword.control.conditional
  (#match? @keyword.control.conditional "(?i)^default$"))

(sub_expression) @none

(integer_literal) @constant.numeric.integer

(real_literal) @constant.numeric.float

(label) @label

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^<#"))

((program
  .
  (comment) @keyword.directive)
  (#match? @keyword.directive "^#!"))

((comment) @keyword.directive
  (#match? @keyword.directive "(?i)^#requires\\b"))

; Keywords
[
  "else"
  "elseif"
  "if"
  "switch"
] @keyword.control.conditional

[
  "break"
  "continue"
  "do"
  "for"
  "foreach"
  "in"
  "until"
  "while"
] @keyword.control.repeat

[
  "exit"
  "return"
] @keyword.control.return

[
  "catch"
  "finally"
  "throw"
  "trap"
  "try"
] @keyword.control.exception

[
  "filter"
  "function"
  "workflow"
] @keyword.function

(class_attribute) @keyword.storage.modifier

[
  (block_name)
  "begin"
  "data"
  "dynamicparam"
  "end"
  "inlinescript"
  "parallel"
  "param"
  "process"
  "sequence"
] @keyword

; Signs
[
  (assignement_operator)
  (background_operator)
  (command_invokation_operator)
  (comparison_operator)
  (file_redirection_operator)
  (format_operator)
  (merging_redirection_operator)
] @operator

[
  "!"
  "%"
  "&&"
  "*"
  "+"
  "++"
  "-"
  "--"
  "-and"
  "-band"
  "-bnot"
  "-bor"
  "-bxor"
  "-join"
  "-not"
  "-or"
  "-split"
  "-xor"
  ".."
  "/"
  "="
  "\\"
  "|"
  "||"
] @operator

[
  (empty_statement)
  ","
  "."
  ":"
  "::"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  "$("
  "@("
  "@{"
] @punctuation.special

[
  (array_expression
    ")" @punctuation.special)
  (hash_literal_expression
    "}" @punctuation.special)
  (sub_expression
    ")" @punctuation.special)
]
