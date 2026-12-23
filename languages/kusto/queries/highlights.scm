(comment) @comment.line

(string) @string

; Names

(identifier) @variable

(quoted_identifier
  (string) @variable)

(member_expression
  member: (identifier) @variable.other.member)

(named_expression
  name: (_) @variable.other.member)

(names
  (identifier) @variable.other.member)

(column
  name: (_) @variable.other.member)

(wildcard) @variable.other.member

(operator
  name: [
    "parse"
    "parse-where"
  ]
  "with"
  (identifier) @variable.other.member)

(operator
  column: (identifier) @variable.other.member)

(arguments
  (named_expression
    name: (_) @variable.parameter))

(clause
  "with"
  (named_expression
    name: (_) @variable.parameter))

(parameter
  name: (_) @variable.parameter)

(set_statement
  name: (_) @variable.builtin)

(alias_statement
  name: (_) @namespace)

; Tables

([
  (source_file
    (identifier) @type)
  (block
    (identifier) @type)
  (pipeline
    .
    (identifier) @type)
  (command
    "<|"
    (identifier) @type)
  (operator
    name: [
      "join"
      "lookup"
      "union"
    ]
    (identifier) @type)
  (operator
    name: [
      "join"
      "lookup"
      "union"
    ]
    (parenthesized_query
      (identifier) @type))
  (clause
    "in"
    (identifier) @type)
]
  (#is-not? local))

(source_file
  (quoted_identifier
    (string) @type))

(pipeline
  .
  (quoted_identifier
    (string) @type))

(operator
  name: "union"
  (wildcard) @type)

(clause
  "in"
  (wildcard) @type)

((member_expression
  object: (call) @_database
  member: (_) @type)
  (#match? @_database "\\bdatabase\\([^()]*\\)$"))

; Functions

(call
  function: (identifier) @function)

(call
  function: (member_expression
    member: (identifier) @function))

(let_statement
  name: (_) @function
  value: (function))

(pattern_statement
  name: (_) @function)

((call
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "abs" "ago" "any" "arg_max" "arg_min" "around" "array_concat" "array_iff" "array_index_of" "array_length"
    "array_slice" "array_sort_asc" "array_sort_desc" "array_split" "array_sum" "assert" "autocluster" "avg" "avgif"
    "bag_has_key" "bag_keys" "bag_merge" "bag_pack" "bag_remove_keys" "bag_unpack" "bag_zip" "base64_decode_tostring"
    "base64_encode_tostring" "basket" "bin" "bin_at" "bin_auto" "case" "ceiling" "cluster" "coalesce"
    "column_ifexists" "columnifexists" "count" "count_distinct" "countif" "countof" "database" "datetime"
    "datetime_add" "datetime_diff" "datetime_local_to_utc" "datetime_part" "datetime_utc_to_local" "dayofmonth"
    "dayofweek" "dayofyear" "dcount" "dcount_hll" "dcountif" "decimal" "diffpatterns" "endofday" "endofmonth"
    "endofweek" "endofyear" "exp" "extent_id" "extract" "extract_all" "extract_json" "floor" "format_bytes"
    "format_datetime" "format_ipv4" "format_timespan" "geo_distance_2points" "geo_info_from_ip_address"
    "getschema" "getyear" "guid" "has_any_index" "has_any_ipv4" "has_any_ipv4_prefix" "has_ipv4" "hash" "hash_md5"
    "hash_sha1" "hash_sha256" "hll" "hll_merge" "hourofday" "iff" "iif" "indexof" "ingestion_time" "int" "ipv4_compare"
    "ipv4_is_in_any_range" "ipv4_is_in_range" "ipv4_is_match" "ipv4_is_private" "ipv4_lookup" "ipv6_compare"
    "ipv6_is_match" "isascii" "isempty" "isfinite" "isinf" "isnan" "isnotempty" "isnotnull" "isnull" "isutf8"
    "jaccard_index" "log" "log10" "log2" "long" "make_bag" "make_bag_if" "make_datetime" "make_list" "make_list_if"
    "make_set" "make_set_if" "make_string" "make_timespan" "materialize" "materialized_view" "max" "max_of" "maxif"
    "merge_tdigest" "min" "min_of" "minif" "monthofyear" "narrow" "new_guid" "next" "now" "pack" "pack_all"
    "pack_array" "pack_dictionary" "parse_command_line" "parse_csv" "parse_ipv4" "parse_ipv4_mask" "parse_ipv6"
    "parse_json" "parse_path" "parse_url" "parse_urlquery" "parse_user_agent" "parse_version" "parse_xml" "percentile"
    "percentiles" "pivot" "pow" "prev" "rand" "range" "real" "repeat" "replace" "replace_regex" "replace_string"
    "replace_strings" "reverse" "round" "row_cumsum" "row_number" "row_rank_dense" "row_window_session" "sequence_detect"
    "series_decompose" "series_decompose_anomalies" "series_fill_const" "series_fill_linear" "series_fit_line"
    "series_stats" "session_count" "set_difference" "set_has_element" "set_intersect" "set_union" "sign" "split" "sqrt"
    "startofday" "startofmonth" "startofweek" "startofyear" "stdev" "stdevif" "strcat" "strcat_array" "strcat_delim"
    "strcmp" "string_size" "strlen" "strrep" "substring" "sum" "sumif" "table" "take_any" "take_anyif" "tdigest"
    "time" "timespan" "tobool" "toboolean" "todatetime" "todecimal" "todouble" "todynamic" "toguid" "tohex" "toint"
    "tolong" "tolower" "toreal" "toscalar" "tostring" "totable" "totimespan" "toupper" "translate" "treepath" "trim"
    "trim_end" "trim_start" "unicode_codepoints_from_string" "unixtime_microseconds_todatetime"
    "unixtime_milliseconds_todatetime" "unixtime_seconds_todatetime" "url_decode" "url_encode" "url_encode_component"
    "variance" "varianceif" "week_of_year" "welch_test" "workspace" "zip" "zlib_decompress_from_base64_string")
  (#is-not? local))

((call
  function: (member_expression
    member: (identifier) @function.builtin))
  (#any-of? @function.builtin "database" "materialized_view" "table"))

((call
  function: (identifier) @keyword.operator)
  (#eq? @keyword.operator "not"))

[
  "datatable"
  "external_data"
  "externaldata"
  "typeof"
] @function.builtin

[
  (type)
  "dynamic"
] @type.builtin

; Settings

(setting_name) @variable.parameter

(setting
  value: (identifier) @constant.builtin)

((setting
  name: (setting_name) @_name
  value: (identifier) @variable.other.member)
  (#match? @_name "^with"))

(operator
  chart: (identifier) @constant.builtin)

; Literals

(escape_sequence) @constant.character.escape

(pair
  key: (string) @variable.other.member)

(integer) @constant.numeric.integer

(float) @constant.numeric.float

[
  (literal_text)
  (timespan)
] @constant.numeric

(boolean) @constant.builtin.boolean

(null) @constant.builtin

((literal_text) @constant.builtin
  (#eq? @constant.builtin "null"))

((literal_text) @constant.builtin.boolean
  (#match? @constant.builtin.boolean "^(?i:true|false)$"))

; Commands

(command_name) @keyword.directive

(directive) @keyword.directive

(data) @string

(word) @variable

(command
  (word) @variable.parameter
  .
  "=")

(command_group
  (word) @variable.parameter
  .
  "=")

(command_group
  (word) @variable.other.member
  .
  ":")

((word) @keyword
  (#any-of? @keyword
    "admins" "as" "async" "caching" "column" "columns" "continuous-export" "csv" "database" "databases" "details"
    "encoding" "extents" "external" "from" "function" "functions" "ifexists" "ifnotexists" "ingestion" "ingestors" "into"
    "json" "mapping" "mappings" "materialized" "merge" "monitors" "on" "operations" "over" "policy" "principals"
    "queries" "retention" "roles" "schema" "streamingingestion" "table" "tables" "to" "unrestrictedviewers" "update"
    "users" "version" "view" "viewers" "views" "with"))

((command
  (word) @_table
  .
  (word) @type)
  (#any-of? @_table "table" "tables" "view")
  (#not-any-of? @type "as" "details" "ingestion" "on" "policy" "with"))

((command
  (word) @_function
  .
  (word) @function)
  (#any-of? @_function "function" "functions")
  (#not-any-of? @function "with"))

(command
  (word) @function
  .
  (command_group)
  .
  (block))

; Keywords

[
  "alias"
  "database"
  "declare"
  "entity_group"
  "let"
  "pattern"
  "query_parameters"
  "view"
] @keyword.storage.type

[
  "access"
  "inline"
  "restrict"
  "script"
  "set"
] @keyword.directive

(operator
  name: _ @keyword)

[
  "as"
  "asc"
  "by"
  "default"
  "desc"
  "edges"
  "first"
  "from"
  "granny-asc"
  "granny-desc"
  "last"
  "limit"
  "nodes"
  "nulls"
  "of"
  "on"
  "optional"
  "order"
  "others"
  "partition"
  "partitioned-by"
  "project"
  "step"
  "to"
  "where"
  "with"
] @keyword

[
  "!between"
  "!contains"
  "!contains_cs"
  "!endswith"
  "!endswith_cs"
  "!has"
  "!has_cs"
  "!hasprefix"
  "!hasprefix_cs"
  "!hassuffix"
  "!hassuffix_cs"
  "!in"
  "!in~"
  "!startswith"
  "!startswith_cs"
  "and"
  "between"
  "contains"
  "contains_cs"
  "endswith"
  "endswith_cs"
  "has"
  "has_all"
  "has_any"
  "has_cs"
  "hasprefix"
  "hasprefix_cs"
  "hassuffix"
  "hassuffix_cs"
  "in"
  "in~"
  "like"
  "matches"
  "notcontains"
  "notlike"
  "or"
  "regex"
  "startswith"
  "startswith_cs"
] @keyword.operator

; Signs

[
  "!="
  "!~"
  "%"
  "*"
  "+"
  "-"
  "--"
  "-->"
  "-["
  "/"
  "<"
  "<--"
  "<-["
  "<="
  "<>"
  "<|"
  "="
  "=="
  "=>"
  "=~"
  ">"
  ">="
  "]-"
  "]->"
  "|"
  (star)
] @operator

[
  ","
  "."
  ".."
  ":"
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
