; The names of the variables, commands and types come from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (braced_variable)
  (splat)
  (variable)
] @variable

((variable) @variable.builtin
  (#match? @variable.builtin "(?i)^(\\$\\$|\\$\\?|\\$\\^|\\$_|\\$args|\\$consolefilename|\\$enabledexperimentalfeatures|\\$error|\\$event|\\$eventargs|\\$eventsubscriber|\\$executioncontext|\\$foreach|\\$home|\\$host|\\$input|\\$iscoreclr|\\$islinux|\\$ismacos|\\$iswindows|\\$lastexitcode|\\$matches|\\$myinvocation|\\$nestedpromptlevel|\\$pid|\\$profile|\\$psboundparameters|\\$pscmdlet|\\$pscommandpath|\\$psculture|\\$psdebugcontext|\\$psedition|\\$pshome|\\$psitem|\\$psscriptroot|\\$pssenderinfo|\\$psuiculture|\\$psversiontable|\\$pwd|\\$sender|\\$shellid|\\$stacktrace|\\$switch|\\$this)$"))

((splat) @variable.builtin
  (#match? @variable.builtin "(?i)^@(args|psboundparameters)$"))

((variable) @variable.builtin
  (#match? @variable.builtin "(?i)^[$]env:"))

((variable) @constant.builtin.boolean
  (#match? @constant.builtin.boolean "(?i)^[$](false|true)$"))

((variable) @constant.builtin
  (#match? @constant.builtin "(?i)^[$]null$"))

(parameter
  name: (_) @variable.parameter)

(property_definition
  name: (_) @variable.other.member)

(member_expression
  member: [
    (identifier)
    (variable)
  ] @variable.other.member)

(hash_entry
  key: (identifier) @variable.other.member)

(attribute_argument
  name: (identifier) @variable.parameter)

; Commands
(command_name) @function

((command_name) @function.builtin
  (#match? @function.builtin "(?i)^(%|\\?|cd|cd\\.\\.|cd\\\\|cd\\~|clear-host|clear-item|clear-itemproperty|cls|compare-object|convert-path|copy-item|copy-itemproperty|echo|export-alias|export-modulemember|find-module|foreach-object|get-alias|get-host|get-item|get-itemproperty|get-itempropertyvalue|get-location|get-module|group-object|help|import-alias|import-module|install-module|invoke-expression|invoke-item|join-path|measure-object|move-item|move-itemproperty|new-alias|new-item|new-itemproperty|new-module|new-modulemanifest|new-object|out-host|out-string|pop-location|prompt|publish-module|push-location|read-host|remove-alias|remove-item|remove-itemproperty|remove-module|rename-item|rename-itemproperty|resolve-path|save-module|select-object|set-alias|set-item|set-itemproperty|set-location|sort-object|split-path|tee-object|test-modulemanifest|test-path|uninstall-module|update-module|update-modulemanifest|where-object|write-host)$"))

; The ones of a workflow, and `data`
((command
  (command_name) @keyword
  (block))
  (#match? @keyword "(?i)^(data|inlinescript|parallel|sequence)$"))

[
  (verbatim_argument)
  (word)
] @string

(command_parameter) @variable.parameter

; Functions
(function_name) @function

(method_definition
  name: (identifier) @function.method)

(class_definition
  name: (type_identifier) @_class
  body: (class_body
    (method_definition
      name: (identifier) @constructor))
  (#eq? @constructor @_class))

(invocation_expression
  member: [
    (identifier)
    (variable)
  ] @function.method)

((invocation_expression
  member: (identifier) @constructor)
  (#match? @constructor "(?i)^new$"))

; Types
(type_identifier) @type

(namespace) @namespace

(assembly_name) @string

((type_name
  .
  (type_identifier) @type.builtin
  .)
  (#match? @type.builtin "(?i)^(actionpreference|aliasinfo|applicationinfo|array|arraylist|bool|boolean|byte|char|cmdletinfo|commandinfo|commandparametersetinfo|commandtypes|confirmimpact|datetime|decimal|dictionary|dictionaryentry|directoryinfo|double|enum|errorrecord|externalscriptinfo|fileattributes|fileinfo|filterinfo|float|functioninfo|hashtable|int|int32|int64|long|math|moduletype|object|parametermetadata|path|pathinfo|pathinfostack|providerinfo|pscredential|pscustomobject|psdriveinfo|psmethod|psmoduleinfo|psobject|psreference|psscriptcmdlet|pstypename|psvariable|ref|regex|regexoptions|scopeditemoptions|scriptblock|sessionstateentryvisibility|single|stack|string|switchparameter|valuetype)$"))

(enum_member
  name: (identifier) @type.enum.variant)

(attribute
  name: (type_name
    (type_identifier) @attribute))

(using_statement
  "namespace"
  (word) @namespace)

; Literals
[
  (here_string)
  (string)
  (verbatim_here_string)
  (verbatim_string)
] @string

(escape_sequence) @constant.character.escape

(sub_expression) @none

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(label) @label

((switch_clause
  condition: (word) @keyword.control.conditional)
  (#match? @keyword.control.conditional "(?i)^default$"))

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^<#"))

((program
  .
  (comment) @keyword.directive)
  (#match? @keyword.directive "^#!"))

((comment) @keyword.directive
  (#match? @keyword.directive "(?i)^#(end)?region\\b|^#requires\\b"))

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

"using" @keyword.control.import

[
  "configuration"
  "filter"
  "function"
  "workflow"
] @keyword.function

[
  "class"
  "enum"
] @keyword.storage.type

[
  "hidden"
  "static"
] @keyword.storage.modifier

[
  "assembly"
  "begin"
  "clean"
  "command"
  "dynamicparam"
  "end"
  "module"
  "namespace"
  "param"
  "process"
  "type"
] @keyword

[
  "base"
  "this"
] @function.builtin

; Signs
[
  (operator)
  (redirection_operator)
  "%="
  "&"
  "&&"
  "*="
  "+="
  "-="
  "/="
  "="
  "??="
  "|"
  "||"
] @operator

(command
  operator: "." @operator)

(ternary_expression
  [
    ":"
    "?"
  ] @operator)

[
  ","
  "."
  "::"
  ";"
  "?."
] @punctuation.delimiter

(class_definition
  ":" @punctuation.delimiter)

(enum_definition
  ":" @punctuation.delimiter)

(method_definition
  ":" @punctuation.delimiter)

(type_name
  "+" @punctuation.delimiter)

[
  "("
  ")"
  "?["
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
  (hash_literal
    "}" @punctuation.special)
  (sub_expression
    ")" @punctuation.special)
]
