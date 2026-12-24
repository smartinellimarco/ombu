; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

; Names

(var) @variable

(subquery_name) @variable

(blank_node_label) @label

(blank_node_label
  "_:" @label)

(iri_reference) @string.special.url

(iri_reference
  [
    "<"
    ">"
  ] @string.special.url)

(prefixed_name) @constant

(namespace) @namespace

(namespace
  ":" @punctuation.delimiter)

(property
  .
  (path_element
    (prefixed_name) @variable.other.member))

(property
  .
  (prefixed_name) @variable.other.member)

(property
  .
  (binary_path
    (path_element
      (prefixed_name) @variable.other.member)))

(binary_path
  (path_element
    (prefixed_name) @variable.other.member))

(path_one_in_property_set
  (prefixed_name) @variable.other.member)

; << ?a foaf:knows ?b >>
(reified_triple
  .
  "<<"
  .
  (_)
  .
  (prefixed_name) @variable.other.member)

(triple_term
  .
  "<<("
  .
  (_)
  .
  (prefixed_name) @variable.other.member)

; ?person a foaf:Person
(property
  .
  "a"
  .
  (object_list
    (prefixed_name) @type))

(property
  .
  (path_element
    "a")
  .
  (object_list
    (prefixed_name) @type))

(rdf_literal
  datatype: (prefixed_name) @type)

(function_call
  identifier: (prefixed_name) @function)

; Literals

(string) @string

(echar) @constant.character.escape

(lang_tag) @attribute

(integer) @constant.numeric.integer

[
  (decimal)
  (double)
] @constant.numeric.float

(boolean_literal) @constant.builtin.boolean

"UNDEF" @constant.builtin

; Functions

[
  "ABS"
  "AVG"
  "BNODE"
  "BOUND"
  "CEIL"
  "COALESCE"
  "CONCAT"
  "CONTAINS"
  "COUNT"
  "DATATYPE"
  "DAY"
  "ENCODE_FOR_URI"
  "FLOOR"
  "FOLD"
  "GROUP_CONCAT"
  "HOURS"
  "IF"
  "IRI"
  "LANG"
  "LANGDIR"
  "LANGMATCHES"
  "LCASE"
  "MAX"
  "MD5"
  "MIN"
  "MINUTES"
  "MONTH"
  "NOW"
  "OBJECT"
  "PREDICATE"
  "RAND"
  "REGEX"
  "REPLACE"
  "ROUND"
  "SAMPLE"
  "SECONDS"
  "SHA1"
  "SHA256"
  "SHA384"
  "SHA512"
  "STR"
  "STRAFTER"
  "STRBEFORE"
  "STRDT"
  "STRENDS"
  "STRLANG"
  "STRLANGDIR"
  "STRLEN"
  "STRSTARTS"
  "STRUUID"
  "SUBJECT"
  "SUBSTR"
  "SUM"
  "TIMEZONE"
  "TRIPLE"
  "TZ"
  "UCASE"
  "URI"
  "UUID"
  "YEAR"
  "hasLANG"
  "hasLANGDIR"
  "isBLANK"
  "isIRI"
  "isLITERAL"
  "isNUMERIC"
  "isTRIPLE"
  "isURI"
  "sameTerm"
  "sameValue"
] @function.builtin

; Keywords

[
  "ADD"
  "ALL"
  "AS"
  "ASC"
  "ASK"
  "BIND"
  "BY"
  "CLEAR"
  "CONSTRUCT"
  "COPY"
  "CREATE"
  "DATA"
  "DEFAULT"
  "DELETE"
  "DESC"
  "DESCRIBE"
  "DISTINCT"
  "DROP"
  "FILTER"
  "FROM"
  "GRAPH"
  "GROUP"
  "HAVING"
  "INCLUDE"
  "INSERT"
  "INTO"
  "LATERAL"
  "LIMIT"
  "LOAD"
  "MINUS"
  "MOVE"
  "NAMED"
  "OFFSET"
  "OPTIONAL"
  "ORDER"
  "REDUCED"
  "SELECT"
  "SEPARATOR"
  "SERVICE"
  "SILENT"
  "TO"
  "UNFOLD"
  "UNION"
  "USING"
  "VALUES"
  "WHERE"
  "WITH"
] @keyword

[
  "BASE"
  "PREFIX"
  "VERSION"
] @keyword.storage.type

[
  "EXISTS"
  "IN"
  "NOT"
  "a"
] @keyword.operator

; Signs

[
  "!"
  "!="
  "&&"
  "*"
  "+"
  "-"
  "/"
  "<="
  "="
  ">="
  "^"
  "^^"
  "|"
  "||"
  "~"
  (path_inverse)
  (path_mod)
] @operator

(binary_expression
  [
    "<"
    ">"
  ] @operator)

[
  ","
  "."
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  ")>>"
  "<<"
  "<<("
  ">>"
  "["
  "]"
  "{"
  "{|"
  "|}"
  "}"
  (anon)
  (nil)
] @punctuation.bracket
