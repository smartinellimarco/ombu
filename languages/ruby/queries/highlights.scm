; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; An identifier that is no variable is a call without parentheses
(identifier) @variable

((identifier) @function.method
  (#is-not? local))

; Where one is defined
(assignment
  left: (identifier) @variable)

(operator_assignment
  left: (identifier) @variable)

(left_assignment_list
  (identifier) @variable)

(destructured_left_assignment
  (identifier) @variable)

(rest_assignment
  (identifier) @variable)

(for
  pattern: (identifier) @variable)

(exception_variable
  (identifier) @variable)

(as_pattern
  name: (identifier) @variable)

(keyword_pattern
  value: (identifier) @variable)

(in_clause
  pattern: (identifier) @variable)

(array_pattern
  (identifier) @variable)

(find_pattern
  (identifier) @variable)

(alternative_pattern
  (identifier) @variable)

; Constants and types

(constant) @type

((constant) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]*$"))

((constant) @constant.builtin
  (#any-of? @constant.builtin
    "ARGF" "ARGV" "ENV" "RUBY_ENGINE" "RUBY_PLATFORM" "RUBY_RELEASE_DATE" "RUBY_VERSION" "STDERR" "STDIN"
    "STDOUT" "TOPLEVEL_BINDING"))

(class
  name: (constant) @type)

(module
  name: (constant) @namespace)

(superclass
  (constant) @type)

[
  (encoding)
  (file)
  (line)
] @constant.builtin

((identifier) @constant.builtin
  (#any-of? @constant.builtin "__ENCODING__" "__FILE__" "__LINE__" "__callee__" "__dir__" "__method__"))

; Variables

[
  (class_variable)
  (instance_variable)
] @variable.other.member

(global_variable) @variable.builtin

[
  (self)
  (super)
] @variable.builtin

; Parameters

[
  (forward_argument)
  (forward_parameter)
] @variable.parameter

(method_parameters
  (identifier) @variable.parameter)

(lambda_parameters
  (identifier) @variable.parameter)

(block_parameters
  (identifier) @variable.parameter)

(destructured_parameter
  (identifier) @variable.parameter)

(block_parameter
  name: (identifier) @variable.parameter)

(hash_splat_parameter
  name: (identifier) @variable.parameter)

(keyword_parameter
  name: (identifier) @variable.parameter)

(optional_parameter
  name: (identifier) @variable.parameter)

(splat_parameter
  name: (identifier) @variable.parameter)

; Functions

(method
  name: [
    (constant)
    (identifier)
  ] @function.method)

(singleton_method
  name: [
    (constant)
    (identifier)
  ] @function.method)

(setter
  name: (identifier) @function.method)

(alias
  (identifier) @function.method)

(undef
  (identifier) @function.method)

(call
  method: [
    (constant)
    (identifier)
  ] @function.method)

((call
  !receiver
  method: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "attr" "attr_accessor" "attr_reader" "attr_writer" "binding" "block_given?" "define_method" "extend" "format"
    "include" "lambda" "module_function" "p" "pp" "prepend" "print" "printf" "proc" "puts" "refine" "sprintf"
    "using"))

((identifier) @function.builtin
  (#any-of? @function.builtin "binding" "block_given?" "module_function")
  (#is-not? local))

((identifier) @keyword.storage.modifier
  (#any-of? @keyword.storage.modifier "private" "private_class_method" "private_constant" "protected" "public")
  (#is-not? local))

((identifier) @keyword.control.import
  (#any-of? @keyword.control.import "autoload" "load" "require" "require_relative")
  (#is-not? local))

((identifier) @keyword.control.exception
  (#any-of? @keyword.control.exception "catch" "fail" "raise" "throw")
  (#is-not? local))

((identifier) @keyword.control.repeat
  (#eq? @keyword.control.repeat "loop")
  (#is-not? local))

(call
  receiver: (_)
  method: (identifier) @function.method)

; Literals

[
  (bare_string)
  (character)
  (heredoc_content)
  (string)
  (subshell)
] @string

[
  (heredoc_beginning)
  (heredoc_end)
] @label

[
  (bare_symbol)
  (delimited_symbol)
  (hash_key_symbol)
  (simple_symbol)
] @string.special.symbol

(pair
  key: (hash_key_symbol)
  ":" @punctuation.delimiter)

(pair
  key: (string) @string.special.symbol
  ":" @punctuation.delimiter)

(keyword_parameter
  ":" @punctuation.delimiter)

(keyword_pattern
  ":" @punctuation.delimiter)

(hash_splat_nil
  "nil" @constant.builtin)

(regex) @string.regexp

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

[
  (complex)
  (float)
  (rational)
] @constant.numeric.float

[
  (false)
  (true)
] @constant.builtin.boolean

(nil) @constant.builtin

(interpolation) @none

(interpolation
  [
    "#{"
    "}"
  ] @punctuation.special)

(uninterpreted) @comment

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^=begin"))

((program
  .
  (comment) @keyword.directive)
  (#match? @keyword.directive "^#!"))

((comment) @keyword.directive
  (#match? @keyword.directive "^# *(-\\*- *)?(frozen_string_literal|encoding|coding|typed):"))

; Keywords

[
  "BEGIN"
  "END"
  "alias"
  "begin"
  "do"
  "end"
] @keyword

[
  "class"
  "module"
] @keyword.storage.type

[
  "def"
  "undef"
] @keyword.function

(method
  "end" @keyword.function)

(singleton_method
  "end" @keyword.function)

[
  "return"
  "yield"
] @keyword.control.return

[
  "case"
  "else"
  "elsif"
  "if"
  "then"
  "unless"
  "when"
] @keyword.control.conditional

(in_clause
  "in" @keyword.control.conditional)

(test_pattern
  "in" @keyword.operator)

[
  "break"
  "for"
  "next"
  "redo"
  "retry"
  "until"
  "while"
] @keyword.control.repeat

(in
  "in" @keyword.control.repeat)

[
  "ensure"
  "rescue"
] @keyword.control.exception

[
  "and"
  "defined?"
  "not"
  "or"
] @keyword.operator

; Signs

[
  "!"
  "!="
  "!~"
  "%"
  "%="
  "&"
  "&&"
  "&&="
  "&="
  "*"
  "**"
  "**="
  "*="
  "+"
  "+="
  "-"
  "-="
  "->"
  ".."
  "..."
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "<=>"
  "="
  "=="
  "==="
  "=>"
  "=~"
  ">"
  ">="
  ">>"
  ">>="
  "?"
  "^"
  "^="
  "|"
  "|="
  "||"
  "||="
  "~"
] @operator

(operator) @operator

(conditional
  ":" @operator)

(regex
  "/" @string.regexp)

[
  "&."
  ","
  "."
  "::"
  ";"
] @punctuation.delimiter

[
  "%i("
  "%w("
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(block_parameters
  "|" @punctuation.bracket)

(interpolation
  "}" @punctuation.special)
