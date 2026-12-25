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

(identifier) @variable

; - Member
(attribute attribute: (identifier) @variable.other.member)

; - Parameter
(parameters (identifier) @variable.parameter)
(parameters (typed_parameter (identifier) @variable.parameter))
(parameters (default_parameter name: (identifier) @variable.parameter))
(parameters (typed_default_parameter name: (identifier) @variable.parameter))
(parameters
  (list_splat_pattern ; *args
    (identifier) @variable.parameter))
(parameters
  (dictionary_splat_pattern ; **kwargs
    (identifier) @variable.parameter))

(lambda_parameters
  (identifier) @variable.parameter)

(keyword_argument
  name: (identifier) @variable.parameter)

(class_definition
  body: (block
    (assignment
      left: (identifier) @variable.other.member)))

; - Builtin
((identifier) @variable.builtin
 (#any-of? @variable.builtin "self" "cls"))

[
  "async"
  "exec"
  "print"
] @keyword

[
  "class"
  "type"
] @keyword.storage.type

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
  "match"
  "case"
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
[
  "import"
  "lazy"
] @keyword.control.import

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
    (identifier) @namespace))

(import_from_statement
  module_name: (dotted_name
    (identifier) @namespace))

(relative_import
  (dotted_name
    (identifier) @namespace))

(future_import_statement
  "__future__" @namespace)

(import_statement
  name: (aliased_import
    name: (dotted_name
      (identifier) @namespace)
    alias: (identifier) @namespace))

 ; Has to be before types

; -------
; Types
; -------

((identifier) @type
 (#match? @type "^[A-Z]"))

; -------
; Functions
; -------

(function_definition
  name: (identifier) @function)

(class_definition
  body: (block
    [
      (function_definition
        name: (identifier) @function.method)
      (decorated_definition
        (function_definition
          name: (identifier) @function.method))
    ]))

(call
  function: (identifier) @function)

; Methods
(call
  function: (attribute attribute: (identifier) @function.method))

; Builtin functions
((call
  function: (identifier) @function.builtin)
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
  function: (attribute attribute: (identifier) @constructor)
  (#any-of?
    @constructor
    "__new__" "__init__"))

((call
  function: (identifier) @constructor)
 (#any-of?
   @constructor
   "__new__" "__init__"))

(function_definition
  name: (identifier) @constructor
 (#any-of? @constructor "__new__" "__init__"))

(call
  function: (attribute attribute: (identifier) @constructor)
 (#match? @constructor "^[A-Z]"))
(call
  function: (identifier) @constructor
 (#match? @constructor "^[A-Z]"))

; Builtin types
((identifier) @type.builtin ; Has to be after functions due to broad matching
 (#any-of?
   @type.builtin
   "bool" "bytes" "dict" "float" "frozenset" "int" "list" "set" "str" "tuple"))

; Builtin error types
((identifier) @type.builtin ; Has to be after constructors due to broad matching of constructor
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

((identifier) @constant
 (#match? @constant "^_*[A-Z][A-Z\\d_]*$"))

; What is written in the place of a type
((identifier) @type
  (#has-ancestor? @type "type"))

((attribute
  object: (identifier) @namespace)
  (#has-ancestor? @namespace "type"))

((attribute
  attribute: (identifier) @type)
  (#has-ancestor? @type "type"))

(class_definition
  name: (identifier) @type)

(class_definition
  superclasses: (argument_list
    (identifier) @type))

; In `list[T]` the brackets only use it. `(_ name: …)` is the one with a default, that Mojo hasn't.
((type_parameter
  [
    (type
      [
        (identifier) @type.parameter
        (constrained_type
          .
          (type
            (identifier) @type.parameter))
        (splat_type
          (identifier) @type.parameter)
      ])
    (_
      name: (type
        [
          (identifier) @type.parameter
          (constrained_type
            .
            (type
              (identifier) @type.parameter))
          (splat_type
            (identifier) @type.parameter)
        ]))
  ]) @_parameters
  (#has-parent? @_parameters "class_definition" "function_definition"))

(type_alias_statement
  left: (type
    (generic_type
      (type_parameter
        [
          (type
            [
              (identifier) @type.parameter
              (constrained_type
                .
                (type
                  (identifier) @type.parameter))
              (splat_type
                (identifier) @type.parameter)
            ])
          (_
            name: (type
              [
                (identifier) @type.parameter
                (constrained_type
                  .
                  (type
                    (identifier) @type.parameter))
                (splat_type
                  (identifier) @type.parameter)
              ]))
        ]))))

((identifier) @type.builtin
  (#any-of? @type.builtin
    "bool" "bytes" "complex" "dict" "float" "frozenset" "int" "list" "object" "set" "str" "tuple")
  (#has-ancestor? @type.builtin "type")
  (#not-has-parent? @type.builtin "attribute"))

; `for _ in items`
((identifier) @variable.builtin
  (#eq? @variable.builtin "_")
  (#not-has-parent? @variable.builtin "call"))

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

(string) @string

; What documents a module, a class or a function
(module
  .
  (comment)*
  .
  (string) @comment.block.documentation)

(class_definition
  body: (block
    .
    (comment)*
    .
    (string) @comment.block.documentation))

(function_definition
  body: (block
    .
    (comment)*
    .
    (string) @comment.block.documentation))

((type) @type
  (#has-parent? @type "type_alias_statement"))

; `X = TypeVar("X")` / `X = NewType("X", int)`
((assignment
  left: (identifier) @type
  right: (call
    function: (identifier) @_func))
 (#any-of? @_func "TypeVar" "NewType" "ParamSpec" "TypeVarTuple"))

; `X: TypeAlias = ...`
((assignment
  left: (identifier) @type
  type: (type (identifier) @_ann))
 (#eq? @_ann "TypeAlias"))

; Decorators
(decorator
  "@" @attribute)
(decorator
  [
    (identifier) @attribute
    (attribute attribute: (identifier) @attribute)
    (call
      function: [
        (identifier) @attribute
        (attribute attribute: (identifier) @attribute)
      ])
  ])
