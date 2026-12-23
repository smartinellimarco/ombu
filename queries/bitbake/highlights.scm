; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; -------
; Punctuation
; -------

["," "." ":" ";"] @punctuation.delimiter
["(" ")" "[" "]" "{" "}"] @punctuation.bracket
(interpolation
  "{" @punctuation.special
  "}" @punctuation.special)

(format_specifier) @constant.character

(type_conversion) @constant.character

; -------
; Operators
; -------

[
  "-"
  "-="
  "!="
  "*"
  "**"
  "**="
  "*="
  "/"
  "//"
  "//="
  "/="
  "&"
  "&="
  "%"
  "%="
  "^"
  "^="
  "+"
  "->"
  "+="
  "<"
  "<<"
  "<<="
  "<="
  "<>"
  "="
  ":="
  "=="
  ">"
  ">="
  ">>"
  ">>="
  "|"
  "|="
  "~"
  "@="
] @operator

; -------
; Variables
; -------

(python_identifier) @variable

; - Member
(attribute attribute: (python_identifier) @variable.other.member)

; - Parameter
(parameters (python_identifier) @variable.parameter)
(parameters (typed_parameter (python_identifier) @variable.parameter))
(parameters (default_parameter name: (python_identifier) @variable.parameter))
(parameters (typed_default_parameter name: (python_identifier) @variable.parameter))
(parameters
  (list_splat_pattern ; *args
    (python_identifier) @variable.parameter))
(parameters
  (dictionary_splat_pattern ; **kwargs
    (python_identifier) @variable.parameter))

(lambda_parameters
  (python_identifier) @variable.parameter)

(keyword_argument
  name: (python_identifier) @variable.parameter)

; - Builtin
((python_identifier) @variable.builtin
 (#any-of? @variable.builtin "self" "cls"))

[
  "async"
  "exec"
  "print"
] @keyword

[
  "global"
  "nonlocal"
] @keyword.storage.modifier

; Operators
[
  "and"
  "or"
  "not in"
  "in" ; Has to be before loop keywords because "in" is overloaded
  "not"
  "del"
  "is not"
  "is"
] @keyword.operator

; Control
[
  "as"
  "assert"
  "await"
  "from"
  "pass"

  "with"
] @keyword.control

; Conditionals
[
  "if"
  "elif"
  "else"
] @keyword.control.conditional

; Exceptions
[
  "raise"
  "try"
  "except"
  "finally"
] @keyword.control.exception
(raise_statement "from" @keyword.control.exception)

; Functions
[
  "def"
  "lambda"
] @keyword.function

; Import
"import" @keyword.control.import

(import_from_statement
  "from" @keyword.control.import)

(future_import_statement
  "from" @keyword.control.import)

(aliased_import
  "as" @keyword.control.import)

; Loops
[
  "while"
  "for"
  "break"
  "continue"
] @keyword.control.repeat

("in" @keyword.control.repeat
  (#has-parent? @keyword.control.repeat "for_in_clause" "for_in_loop" "for_statement"))

; Return
[
  "return"
  "yield"
] @keyword.control.return
(yield "from" @keyword.control.return)

(import_statement
  name: (dotted_name
    (python_identifier) @namespace))

(import_from_statement
  module_name: (dotted_name
    (python_identifier) @namespace))

(relative_import
  (dotted_name
    (python_identifier) @namespace))

(future_import_statement
  "__future__" @namespace)

(import_statement
  name: (aliased_import
    name: (dotted_name
      (python_identifier) @namespace)
    alias: (python_identifier) @namespace))

 ; Has to be before types

; -------
; Types
; -------

((python_identifier) @type
 (#match? @type "^[A-Z]"))

; -------
; Functions
; -------

(python_function_definition
  name: (python_identifier) @function)

(call
  function: (python_identifier) @function)

; Decorators

; Methods
(call
  function: (attribute attribute: (python_identifier) @function.method))

; Builtin functions
((call
  function: (python_identifier) @function.builtin)
 (#any-of?
   @function.builtin
   "abs" "all" "any" "ascii" "bin" "breakpoint" "bytearray" "callable" "chr"
   "classmethod" "compile" "complex" "delattr" "dir" "divmod" "enumerate"
   "eval" "exec" "filter" "format" "getattr" "globals" "hasattr" "hash" "help"
   "hex" "id" "input" "isinstance" "issubclass" "iter" "len" "locals" "map"
   "max" "memoryview" "min" "next" "object" "oct" "open" "ord" "pow" "print"
   "property" "range" "repr" "reversed" "round" "setattr" "slice" "sorted"
   "staticmethod" "sum" "super" "type" "vars" "zip" "__import__"))

; Constructors
(call
  function: (attribute attribute: (python_identifier) @constructor)
  (#any-of?
    @constructor
    "__new__" "__init__"))

((call
  function: (python_identifier) @constructor)
 (#any-of?
   @constructor
   "__new__" "__init__"))

(python_function_definition
  name: (python_identifier) @constructor
 (#any-of? @constructor "__new__" "__init__"))

(call
  function: (attribute attribute: (python_identifier) @constructor)
 (#match? @constructor "^[A-Z]"))
(call
  function: (python_identifier) @constructor
 (#match? @constructor "^[A-Z]"))

; Builtin types
((python_identifier) @type.builtin ; Has to be after functions due to broad matching
 (#any-of?
   @type.builtin
   "bool" "bytes" "dict" "float" "frozenset" "int" "list" "set" "str" "tuple"))

; Builtin error types
((python_identifier) @type.builtin ; Has to be after constructors due to broad matching of constructor
  (#any-of? @type.builtin
    "BaseException" "Exception" "ArithmeticError" "BufferError" "LookupError"
    "AssertionError" "AttributeError" "EOFError" "FloatingPointError" "GeneratorExit"
    "ImportError" "ModuleNotFoundError" "IndexError" "KeyError" "KeyboardInterrupt"
    "MemoryError" "NameError" "NotImplementedError" "OSError" "OverflowError"
    "RecursionError" "ReferenceError" "RuntimeError" "StopIteration" "StopAsyncIteration"
    "SyntaxError" "IndentationError" "TabError" "SystemError" "SystemExit" "TypeError"
    "UnboundLocalError" "UnicodeError" "UnicodeEncodeError" "UnicodeDecodeError"
    "UnicodeTranslateError" "ValueError" "ZeroDivisionError" "EnvironmentError"
    "IOError" "WindowsError" "BlockingIOError" "ChildProcessError" "ConnectionError"
    "BrokenPipeError" "ConnectionAbortedError" "ConnectionRefusedError"
    "ConnectionResetError" "FileExistsError" "FileNotFoundError" "InterruptedError"
    "IsADirectoryError" "NotADirectoryError" "PermissionError" "ProcessLookupError"
    "TimeoutError" "Warning" "UserWarning" "DeprecationWarning" "PendingDeprecationWarning"
    "SyntaxWarning" "RuntimeWarning" "FutureWarning" "ImportWarning" "UnicodeWarning"
    "BytesWarning" "ResourceWarning"))

; -------
; Constants
; -------

((python_identifier) @constant
 (#match? @constant "^_*[A-Z][A-Z\\d_]*$"))

; What is written in the place of a type
((python_identifier) @type
  (#has-ancestor? @type "type"))

((attribute
  object: (python_identifier) @namespace)
  (#has-ancestor? @namespace "type"))

((attribute
  attribute: (python_identifier) @type)
  (#has-ancestor? @type "type"))

(type_parameter
  (type
    (python_identifier) @type.parameter))

((type
  (python_identifier) @type.builtin)
  (#any-of? @type.builtin
    "bool" "bytes" "complex" "dict" "float" "frozenset" "int" "list" "object" "set" "str" "tuple"))

; `for _ in items`
((python_identifier) @comment.unused
  (#eq? @comment.unused "_")
  (#not-has-parent? @comment.unused "call"))

[
  (none)
  (ellipsis)
] @constant.builtin

(escape_sequence) @constant.character.escape
(escape_interpolation) @constant.character.escape ; the `{{` and `}}` literals in f-strings

[
  (true)
  (false)
] @constant.builtin.boolean

; - Numbers
(integer) @constant.numeric.integer
(float) @constant.numeric.float

(comment) @comment.line

(python_string) @string

; What documents a module, a class or a function

(python_function_definition
  body: (block
    .
    (comment)*
    .
    (expression_statement
      (python_string) @string.documentation)))

((type) @type
  (#has-parent? @type "type_alias_statement"))

; `X = TypeVar("X")` / `X = NewType("X", int)`
((assignment
  left: (python_identifier) @type
  right: (call
    function: (python_identifier) @_func))
 (#any-of? @_func "TypeVar" "NewType" "ParamSpec" "TypeVarTuple"))

; `X: TypeAlias = ...`
((assignment
  left: (python_identifier) @type
  type: (type (python_identifier) @_ann))
 (#eq? @_ann "TypeAlias"))

; Recipes: variables, their overrides (A:append) and their flags (A[doc])
(identifier) @variable

(override) @keyword.storage.modifier

(override
  ":" @punctuation.delimiter)

(overrides_statement
  (identifier) @keyword.storage.modifier)

(flag) @attribute

(string) @string

[
  (inherit_configuration_directive
    "\"" @string)
  (overrides_statement
    "\"" @string)
]

(variable_expansion
  [
    "${"
    "}"
  ] @punctuation.special)

(inline_python
  [
    "${@"
    "}"
  ] @punctuation.special)

[
  "$BB_ENV_PASSTHROUGH"
  "$BB_ENV_PASSTHROUGH_ADDITIONS"
  "INHERIT"
  "OVERRIDES"
] @variable.builtin

[
  "+="
  ".="
  ":="
  "="
  "=+"
  "=."
  "?="
  "??="
] @operator

; Tasks
[
  (anonymous_python_function
    (identifier) @function)
  (function_definition
    (identifier) @function)
]

[
  (addhandler_statement
    (identifier) @function)
  (addtask_statement
    (identifier) @function)
  (deltask_statement
    (identifier) @function)
  (export_functions_statement
    (identifier) @function)
]

"python" @keyword.function

[
  "EXPORT_FUNCTIONS"
  "addhandler"
  "addtask"
  "after"
  "before"
  "deltask"
  "unset"
] @keyword

[
  "export"
  "fakeroot"
  "noexec"
] @keyword.storage.modifier

; Files and classes
[
  "include"
  "inherit"
  "require"
] @keyword.control.import

(inherit_path) @namespace

(include_path) @string.special.path

(line_continuation) @punctuation.special
