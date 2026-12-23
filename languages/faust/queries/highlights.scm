; From nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @variable.builtin
  (#any-of? @variable.builtin "effect" "process"))

; Definitions
(function_definition
  name: (identifier) @function)

(function_definition
  (arguments
    (identifier) @variable.parameter))

(rule
  (arguments
    (identifier) @variable.parameter))

(parameters
  (identifier) @variable.parameter)

(iteration
  current_iter: (identifier) @variable.parameter)

(global_metadata
  key: (identifier) @attribute)

(function_metadata
  function_name: (identifier) @function
  key: (identifier) @attribute)

; Calls
(function_call
  callee: (identifier) @function)

; os.osc(440)
(access
  environment: (identifier) @namespace
  definition: (identifier) @variable.other.member)

(function_call
  callee: (access
    definition: (identifier) @function))

(function_name) @function

(negate_id
  "-" @operator)

; What the language brings
[
  "abs"
  "acos"
  "asin"
  "assertbounds"
  "atan"
  "atan2"
  "attach"
  "button"
  "ceil"
  "checkbox"
  "control"
  "cos"
  "enable"
  "exp"
  "float"
  "floor"
  "fmod"
  "highest"
  "inputs"
  "int"
  "log"
  "log10"
  "lowest"
  "max"
  "min"
  "outputs"
  "pow"
  "prefix"
  "rdtable"
  "remainder"
  "rint"
  "round"
  "route"
  "rwtable"
  "select2"
  "select3"
  "sin"
  "soundfile"
  "sqrt"
  "tan"
  (hbargraph_type)
  (hgroup_type)
  (hslider_type)
  (mem)
  (nentry_type)
  (tgroup_type)
  (vbargraph_type)
  (vgroup_type)
  (vslider_type)
] @function.builtin

[
  (cut)
  (wire)
] @variable.builtin

[
  (any_type)
  (float_type)
  (int_type)
] @type.builtin

[
  (double_precision)
  (fixed_point_precision)
  (quad_precision)
  (single_precision)
] @keyword.storage.modifier

; Keywords
[
  (par)
  (prod)
  (seq)
  (sum)
] @keyword.control.repeat

[
  "import"
  (component
    "component")
  (library
    "library")
] @keyword.control.import

"case" @keyword.control.conditional

"\\" @keyword.function

[
  "declare"
  "environment"
  "fconstant"
  "ffunction"
  "fvariable"
  "letrec"
  "waveform"
  "where"
  "with"
] @keyword

(xor) @keyword.operator

; Signs
[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

[
  "="
  "=>"
  "->"
  (add)
  (and)
  (delay)
  (div)
  (eq)
  (ge)
  (gt)
  (le)
  (lshift)
  (lt)
  (mod)
  (mult)
  (neq)
  (one_sample_delay)
  (or)
  (pow)
  (rshift)
  (sub)
] @operator

(unary_number
  [
    "+"
    "-"
  ] @operator)

(merge
  [
    "+>"
    ":>"
  ] @operator)

(parallel
  "," @operator)

(recinition
  "'" @operator)

(recursive
  "~" @operator)

(sequential
  ":" @operator)

(split
  "<:" @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

; Values
(int) @constant.numeric.integer

(real) @constant.numeric.float

[
  (fstring)
  (string)
] @string

(_
  filename: (string) @string.special.path)

(_
  include_file: _ @string.special.path)

(_
  library_file: _ @string.special.path)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

; <mdoc> with the text of the manual of the program
(documentation) @comment.block.documentation

[
  "/>"
  "</diagram>"
  "</equation>"
  "</mdoc>"
  "</metadata>"
  "<diagram>"
  "<equation>"
  "<listing"
  "<mdoc>"
  "<metadata>"
  (doc_notice)
] @tag

(doc_attribute
  (key) @attribute)

(doc_attribute
  (value) @string)
