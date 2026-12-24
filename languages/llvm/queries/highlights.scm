; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (global_var)
  (local_var)
] @variable

(function_header
  (argument_list
    (argument
      (value
        (var
          (local_var) @variable.parameter)))))

; Types
(type) @type

(type_keyword) @type.builtin

(global_type
  (local_var) @type)

(type
  (local_var) @type)

; Functions
(function_header
  name: _ @function)

(_
  callee: (value
    (var
      (global_var) @function)))

; What an instruction does
(_
  inst_name: _ @keyword.operator)

[
  "catch"
  "filter"
] @keyword.control.exception

(_
  inst_name: [
    "br"
    "callbr"
    "indirectbr"
    "switch"
  ] @keyword.control)

(_
  inst_name: "ret" @keyword.control.return)

(_
  inst_name: [
    "catchpad"
    "catchret"
    "catchswitch"
    "cleanuppad"
    "cleanupret"
    "landingpad"
    "resume"
  ] @keyword.control.exception)

(instruction_atomicrmw
  (atomic_bin_op_keyword) @keyword.operator)

[
  "atomic"
  "inalloca"
  "musttail"
  "notail"
  "tail"
  "to"
  "weak"
  "nneg"
  "nonnull"
  "nuw"
  "nsw"
  "exact"
  "disjoint"
  "unwind"
  "from"
  "cleanup"
  "swifterror"
  "volatile"
  "elementwise"
  "inbounds"
  "nusw"
  "samesign"
  "inrange"
  (fast_math)
  (fcmp_cond)
  (icmp_cond)
] @keyword.storage.modifier

; Declarations
[
  "declare"
  "define"
] @keyword.function

[
  "alias"
  "attributes"
  "comdat"
  "constant"
  "global"
  "ifunc"
  "type"
  "uselistorder"
  "uselistorder_bb"
] @keyword.storage.type

[
  "any"
  "asm"
  "datalayout"
  "distinct"
  "exactmatch"
  "largest"
  "module"
  "nodeduplicate"
  "samesize"
  "source_filename"
  "target"
  "triple"
] @keyword.directive

[
  "addrspace"
  "align"
  "alignstack"
  "blockaddress"
  "externally_initialized"
  "initialexec"
  "inteldialect"
  "localdynamic"
  "localexec"
  "no_cfi"
  "section"
  "sideeffect"
  "syncscope"
  "thread_local"
  "unwind"
  "vscale"
  "within"
  (atomic_ordering)
  (calling_conv)
  (dll_storage_class)
  (dso_local)
  (linkage_aux)
  (unnamed_addr)
  (visibility)
] @keyword.storage.modifier

[
  (attr_ref)
  (attribute_name)
  (attribute_value)
] @attribute

(comdat_ref) @label

[
  (metadata_name)
  (metadata_ref)
] @label

(specialized_md
  .
  (metadata_ref) @type
  .
  "(")

(specialized_md_value) @variable.other.member

(specialized_md
  (specialized_md_value) @punctuation.delimiter
  (#any-of? @punctuation.delimiter "," ":"))

; The blocks, and what goes to them
(label) @label

((type_and_value
  (type
    (type_keyword) @_type)
  (value
    (var
      (local_var) @label)))
  (#eq? @_type "label"))

(instruction_phi
  (local_var) @label)

; Literals
[
  (cstring)
  (string)
] @string

(number) @constant.numeric.integer

(float) @constant.numeric.float

[
  "false"
  "true"
] @constant.builtin.boolean

[
  "none"
  "null"
  "poison"
  "undef"
  "zeroinitializer"
] @constant.builtin

[
  "="
  "|"
  "x"
  "*"
  "..."
  "!"
] @operator

[
  ","
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "<"
  "<{"
  ">"
  "["
  "]"
  "{"
  "}"
  "}>"
] @punctuation.bracket

(comment) @comment.line
