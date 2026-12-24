; A name says nothing of itself, so its color is of where it is. The words that open no clause are names
; to the grammar too: which ones are of the language is said here, at the end.

(identifier) @variable

(quoted_identifier) @variable

; `"%a"` can't be a name
((quoted_identifier) @string
  (#match? @string "^\"[^\"]*[^\\w .$\"-]"))

; Tables

(qualified_name
  [
    (identifier)
    (quoted_identifier)
  ] @type
  .
  ".")

(qualified_name
  "."
  .
  [
    (identifier)
    (quoted_identifier)
  ] @variable.other.member)

(qualified_name
  (qualified_name
    .
    [
      (identifier)
      (quoted_identifier)
    ] @namespace))

(qualified_name
  (qualified_name
    "."
    .
    [
      (identifier)
      (quoted_identifier)
    ] @type))

(field
  [
    (identifier)
    (quoted_identifier)
  ] @variable.other.member)

[
  (create_index
    table: (_) @type)
  (create_table
    name: (_) @type)
  (create_view
    name: (_) @type)
  (from_clause
    (term
      [
        (identifier)
        (quoted_identifier)
      ] @type))
  (insert_clause
    table: (_) @type)
  (insert_clause
    alias: (_) @type)
  (join_clause
    (term
      [
        (identifier)
        (quoted_identifier)
      ] @type))
  (merge_clause
    (term
      [
        (identifier)
        (quoted_identifier)
      ] @type))
  (update_clause
    (term
      [
        (identifier)
        (quoted_identifier)
      ] @type))
  (common_table
    name: (_) @type)
]

[
  (create_index
    table: (qualified_name
      (_) @namespace
      .
      "."
      (_) @type))
  (create_table
    name: (qualified_name
      (_) @namespace
      .
      "."
      (_) @type))
  (create_view
    name: (qualified_name
      (_) @namespace
      .
      "."
      (_) @type))
  (from_clause
    (term
      (qualified_name
        (_) @namespace
        .
        "."
        (_) @type)))
  (insert_clause
    table: (qualified_name
      (_) @namespace
      .
      "."
      (_) @type))
  (join_clause
    (term
      (qualified_name
        (_) @namespace
        .
        "."
        (_) @type)))
  (merge_clause
    (term
      (qualified_name
        (_) @namespace
        .
        "."
        (_) @type)))
  (update_clause
    (term
      (qualified_name
        (_) @namespace
        .
        "."
        (_) @type)))
]

(using_clause
  .
  "using"
  .
  (term
    .
    [
      (identifier)
      (quoted_identifier)
    ] @type))

("references"
  .
  [
    (identifier) @type
    (quoted_identifier) @type
    (call
      name: (_) @type)
    (qualified_name
      (_) @namespace
      "."
      (_) @type)
  ])

(alter_statement
  "table"
  name: [
    (identifier) @type
    (quoted_identifier) @type
    (qualified_name
      (_) @namespace
      "."
      (_) @type)
  ])

(drop_statement
  [
    "table"
    "view"
  ]
  name: [
    (identifier) @type
    (quoted_identifier) @type
    (qualified_name
      (_) @namespace
      "."
      (_) @type)
  ])

; `EXTRACT(year FROM a)`
(arguments
  .
  "("
  .
  (term)
  .
  (from_clause
    (term
      .
      (identifier) @variable)))

(utility_statement
  "on"
  .
  [
    (identifier) @type
    (quoted_identifier) @type
    (qualified_name
      (_) @namespace
      "."
      (_) @type)
  ])

(copy_statement
  .
  "copy"
  .
  [
    (identifier) @type
    (quoted_identifier) @type
    (qualified_name
      (_) @namespace
      "."
      (_) @type)
  ])

; Columns

(column_definition
  name: (_) @variable.other.member)

(insert_clause
  columns: (group
    (term
      .
      [
        (identifier)
        (quoted_identifier)
      ] @variable.other.member)))

(common_table
  columns: (group
    (term
      .
      [
        (identifier)
        (quoted_identifier)
      ] @variable.other.member)))

((alter_statement
  (identifier) @_column
  .
  [
    (identifier)
    (quoted_identifier)
  ] @variable.other.member)
  (#match? @_column "^(?i:column)$"))

(set_clause
  (term
    .
    [
      (identifier)
      (quoted_identifier)
    ] @variable.other.member
    .
    (operator)))

; `"a"` is a name in the standard and a text in MySQL and BigQuery: it's a text where a name is rare
((term
  (operator) @_is
  .
  (quoted_identifier) @string)
  (#any-of? @_is "=" "!=" "<>")
  (#match? @string "^\""))

((term
  [
    (keyword)
    "like"
  ] @_in
  .
  [
    (group
      (term
        (quoted_identifier) @string))
    (quoted_identifier) @string
  ])
  (#match? @_in "^(?i:in|like|ilike)$")
  (#match? @string "^\""))

(values_clause
  (term
    (group
      (term
        .
        (quoted_identifier) @string
        .)))
  (#match? @string "^\""))

; Functions

(call
  name: [
    (identifier) @function
    (quoted_identifier) @function
    (qualified_name
      (_) @namespace
      "."
      (_) @function)
  ])

(call
  name: (qualified_name
    (qualified_name
      "."
      (_) @namespace)))

((call
  name: (identifier) @function.builtin)
  (#match? @function.builtin
    "^(?i:abs|acos|any_value|approx_count_distinct|array_agg|array_length|array_to_string|ascii|asin|atan|atan2|avg|bit_and|bit_or|bool_and|bool_or|btrim|cast|cbrt|ceil|ceiling|char_length|character_length|charindex|chr|coalesce|collect_list|collect_set|concat|concat_ws|convert|corr|cos|cot|count|count_if|countif|cume_dist|curdate|current_date|current_setting|current_time|current_timestamp|currval|curtime|date_add|date_diff|date_format|date_part|date_sub|date_trunc|dateadd|datediff|datefromparts|datename|datepart|datetime_trunc|day|dayofmonth|dayofweek|decode|degrees|dense_rank|div|error_line|error_message|error_number|error_procedure|error_severity|error_state|every|exp|explode|extract|extractvalue|first_value|flatten|floor|format|format_date|from_unixtime|gen_random_uuid|generate_series|getdate|getutcdate|greatest|group_concat|grouping|hash|hex|hour|if|iff|ifnull|iif|in_range|initcap|instr|isdate|isjson|isnull|isnumeric|json_agg|json_array|json_arrayagg|json_build_array|json_build_object|json_extract|json_extract_path_text|json_object|json_object_agg|json_objectagg|json_query|json_table|json_value|jsonb_agg|jsonb_array_elements|jsonb_build_object|jsonb_object_agg|jsonb_set|lag|last_insert_id|last_value|lcase|lead|least|left|len|length|list_agg|listagg|ln|localtime|localtimestamp|locate|log|log10|log2|lower|lpad|ltrim|max|md5|median|min|minute|mod|mode|month|newid|newsequentialid|nextval|now|nth_value|ntile|nullif|nvl|nvl2|object_id|object_name|openjson|openquery|openrowset|openxml|overlay|parse_json|patindex|percent_rank|percentile_cont|percentile_disc|pg_get_serial_sequence|pi|pivot|position|pow|power|quarter|quotename|radians|rand|random|rank|regexp_contains|regexp_extract|regexp_like|regexp_matches|regexp_replace|regexp_substr|regr_slope|repeat|replace|replicate|reverse|right|round|row_number|row_to_json|rpad|rtrim|safe_cast|safe_divide|schema_name|scope_identity|second|setval|sha1|sha2|sign|sin|split|split_part|sqrt|std|stddev|stddev_pop|stddev_samp|str|str_to_date|strftime|string_agg|string_split|string_to_array|strpos|stuff|subdate|substr|substring|sum|suser_sname|sys_guid|sysdatetime|tan|timestampdiff|to_char|to_date|to_hex|to_json|to_jsonb|to_number|to_timestamp|to_tsquery|to_tsvector|translate|trim|trunc|truncate|try_cast|try_convert|ucase|unhex|unistr|unix_timestamp|unnest|upper|user_name|utc_timestamp|uuid|uuid_generate_v4|var_pop|var_samp|variance|week|weekday|width_bucket|year)$"))

([
  (create_routine
    name: [
      (identifier) @function
      (quoted_identifier) @function
      (qualified_name
        (_) @namespace
        "."
        (_) @function)
    ])
  (routine
    name: (_) @function)
  (block
    name: (_) @function)
])

((command
  .
  [
    (keyword)
    "execute"
  ] @_run
  .
  (term
    (operator)?
    .
    [
      (identifier) @function
      (quoted_identifier) @function
      (qualified_name
        (_) @namespace
        "."
        (_) @function)
    ]))
  (#match? @_run "^(?i:call|exec|execute|perform)$"))

(parameter
  .
  (identifier) @variable.parameter)

(parameter
  .
  (keyword)
  .
  (identifier) @variable.parameter)

(variable) @variable

(create_routine
  (variable) @variable.parameter)

(parameter
  .
  (variable) @variable.parameter)

((variable) @variable.builtin
  (#match? @variable.builtin "^@@"))

(placeholder) @variable.parameter

; Types

(column_definition
  name: (_)
  .
  [
    (identifier) @type
    (call
      name: (identifier) @type)
    (qualified_name
      (_) @namespace
      "."
      (_) @type)
  ])

(declaration
  name: (_)
  .
  (keyword)?
  .
  [
    (identifier) @type
    (call
      name: (identifier) @type)
  ])

(parameter
  [
    (identifier)
    (variable)
  ]
  .
  (keyword)?
  .
  [
    (identifier) @type
    (call
      name: (identifier) @type)
  ])

(create_statement
  (keyword) @_type
  name: [
    (identifier) @type
    (quoted_identifier) @type
    (qualified_name
      (_) @namespace
      "."
      (_) @type)
  ]
  (#match? @_type "^(?i:type|domain)$"))

((create_statement
  (keyword) @_schema
  name: (_) @namespace)
  (#match? @_schema "^(?i:database|schema)$"))

((create_routine
  (identifier) @_returns
  .
  [
    (identifier) @type
    (call
      name: (identifier) @type)
    (qualified_name
      (_) @namespace
      "."
      (_) @type)
  ])
  (#match? @_returns "^(?i:returns|setof)$"))

("return"
  .
  (identifier) @type)

((term
  (operator) @_cast
  .
  [
    (identifier) @type
    (call
      name: (identifier) @type)
    (qualified_name
      (_) @namespace
      "."
      (_) @type)
  ])
  (#eq? @_cast "::"))

((call
  name: (identifier) @_cast
  arguments: (arguments
    (term
      "as"
      .
      [
        (identifier) @type
        (call
          name: (identifier) @type)
        (qualified_name
          (_) @namespace
          "."
          (_) @type)
      ])))
  (#match? @_cast "^(?i:cast|safe_cast|try_cast|xmlserialize)$"))

; Where a type goes, the ones that every dialect has
([
  (alter_statement
    [
      (identifier) @type.builtin
      (call
        name: (identifier) @type.builtin)
    ])
  (column_definition
    [
      (identifier) @type.builtin
      (call
        name: (identifier) @type.builtin)
    ])
  (create_routine
    [
      (identifier) @type.builtin
      (call
        name: (identifier) @type.builtin)
    ])
  (create_statement
    [
      (identifier) @type.builtin
      (call
        name: (identifier) @type.builtin)
    ])
  (declaration
    [
      (identifier) @type.builtin
      (call
        name: (identifier) @type.builtin)
    ])
  (parameter
    [
      (identifier) @type.builtin
      (call
        name: (identifier) @type.builtin)
    ])
  (routine
    [
      (identifier) @type.builtin
      (call
        name: (identifier) @type.builtin)
    ])
  (term
    [
      "as"
      (operator)
      (variable)
    ]
    .
    [
      (identifier) @type.builtin
      (call
        name: (identifier) @type.builtin)
    ])
  (command
    (term
      (identifier)
      .
      [
        (identifier) @type.builtin
        (call
          name: (identifier) @type.builtin)
      ]))
]
  (#match? @type.builtin
    "^(?i:array|bfile|bigint|bigserial|binary|binary_double|binary_float|bit|blob|bool|boolean|box|bytea|byteint|bytes|char|character|cidr|circle|clob|cursor|date|daterange|datetime|datetime2|datetimeoffset|dec|decimal|double|enum|fixed|fixedstring|float|float32|float4|float64|float8|geography|geometry|hierarchyid|hstore|image|inet|int|int128|int16|int2|int256|int32|int4|int4range|int64|int8|int8range|integer|interval|json|jsonb|line|list|long|longblob|longtext|lowcardinality|lseg|macaddr|map|medium|mediumblob|mediumint|mediumtext|money|name|nchar|nclob|ntext|nullable|number|numeric|numrange|nvarchar|nvarchar2|object|oid|path|pls_integer|point|polygon|precision|raw|real|record|regclass|regproc|regrole|regtype|rowid|rowversion|serial|serial4|serial8|signed|smalldatetime|smallint|smallmoney|smallserial|sql_variant|string|struct|super|sysname|text|time|timestamp|timestamp_ltz|timestamp_ntz|timestamp_tz|timestamptz|timetz|tinyblob|tinyint|tinytext|tsquery|tsrange|tstzrange|tsvector|tuple|uint128|uint16|uint256|uint32|uint64|uint8|uniqueidentifier|unsigned|urowid|uuid|varbinary|varbit|varchar|varchar2|variant|varying|vector|void|xml|xmltype|year|zone)$"))

((call
  name: (identifier) @type.builtin)
  (#match? @type.builtin
    "^(?i:bit|char|character|decimal|fixedstring|nchar|number|numeric|nvarchar|nvarchar2|varbinary|varbit|varchar|varchar2|varying)$"))

; `DATE '2020-01-01'` and `INTERVAL 1 DAY`
((term
  (identifier) @type.builtin
  .
  (string))
  (#match? @type.builtin
    "^(?i:bytes|date|datetime|interval|json|jsonb|numeric|point|time|timestamp|timestamptz|uuid)$"))

((term
  (identifier) @type.builtin
  .
  (_)
  .
  (identifier) @keyword)
  (#match? @type.builtin "^(?i:interval)$")
  (#match? @keyword
    "^(?i:day|days|hour|hours|microsecond|millisecond|minute|minutes|month|months|quarter|second|seconds|week|weeks|year|years)$"))

(column_definition
  name: (_) @variable.other.member)

(declaration
  name: (_) @variable)

((parameter
  .
  (identifier) @variable.parameter
  .
  [
    (identifier)
    (call)
    (keyword)
  ])
  (#not-match? @variable.parameter "^(?i:in|inout|out|variadic)$"))

; `OUT a int` in PostgreSQL, and `a OUT NUMBER` in Oracle
((parameter
  .
  (identifier) @keyword
  .
  (identifier) @variable.parameter)
  (#match? @keyword "^(?i:inout|out|variadic)$"))

((parameter
  (identifier) @keyword)
  (#match? @keyword "^(?i:inout|nocopy|out|readonly|variadic)$"))

; What a handler takes
(exception_handler
  (term
    (identifier) @type))

; Literals

(null) @constant.builtin

(boolean) @constant.builtin.boolean

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^[0-9_]*(\\.([^.]|$)|[0-9]+[eE])"))

[
  (copy_data)
  (string)
] @string

(dollar_tag) @punctuation.special

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/"))

(meta_command) @keyword.directive

(label) @label

; Words

[
  "all"
  "alter"
  "as"
  "begin atomic"
  "begin"
  "body"
  "by name"
  "cluster by"
  "comment on"
  "commit"
  "concurrently"
  "copy"
  "declare global temporary"
  "declare local temporary"
  "declare"
  "create"
  "cycle"
  "default values"
  "delete"
  "deny"
  "desc"
  "distinct"
  "distribute by"
  "do also"
  "do instead"
  "do"
  "drop"
  "end"
  "event"
  "except"
  "execute"
  "explain"
  "fetch"
  "for"
  "from"
  "function"
  "go"
  "grant"
  "group by"
  "having"
  "if exists"
  "if not exists"
  "index"
  "insert"
  "intersect"
  "into"
  "join"
  "limit"
  "materialized"
  "merge"
  "minus"
  "nothing"
  "offset"
  "on conflict"
  "on duplicate key"
  "on"
  "only"
  "option"
  "order by"
  "output"
  "package"
  "partition by"
  "partition"
  "prewhere"
  "proc"
  "procedure"
  "qualify"
  "recursive"
  "references"
  "replace table"
  "replace using"
  "replace"
  "returning"
  "revoke"
  "rollback"
  "savepoint"
  "search breadth first by"
  "search depth first by"
  "security label"
  "select"
  "set"
  "sort by"
  "start transaction"
  "stdin"
  "table"
  "trigger"
  "truncate"
  "union"
  "update statistics"
  "update"
  "use"
  "using key"
  "using"
  "values"
  "view"
  "where"
  "window"
  "with cascaded check option"
  "with check option"
  "with local check option"
  "with no data"
  "with no schema binding"
  "with read only"
  "with"
  (keyword)
] @keyword

[
  "is distinct from"
  "is not distinct from"
  "is"
  "like"
  "not"
  "or"
] @keyword.operator

((keyword) @keyword.operator
  (#match? @keyword.operator "^(?i:and|any|between|escape|exists|ilike|in|some)$"))

[
  "case"
  "else if"
  "else"
  "elseif"
  "elsif"
  "end case"
  "end if"
  "if"
  "then"
  "when"
] @keyword.control.conditional

(case_expression
  "end" @keyword.control.conditional)

(if_statement
  "end" @keyword.control.conditional)

[
  "end for"
  "end loop"
  "end repeat"
  "end while"
  "loop"
  "repeat"
  "until"
  "while"
] @keyword.control.repeat

(for_statement
  [
    "do"
    "for"
  ] @keyword.control.repeat)

(while_statement
  "do" @keyword.control.repeat)

((command
  .
  (keyword) @keyword.control.repeat)
  (#match? @keyword.control.repeat "^(?i:break|continue|exit)$"))

[
  "return query"
  "return"
] @keyword.control.return

(create_routine
  "return" @keyword)

(routine
  "return" @keyword)


[
  "begin catch"
  "begin try"
  "end catch"
  "end try"
  "exception"
] @keyword.control.exception

(exception_handler
  [
    "then"
    "when"
  ] @keyword.control.exception)

((command
  .
  (keyword) @keyword.control.exception)
  (#match? @keyword.control.exception "^(?i:raise|raiserror|throw)$"))

((identifier) @function.builtin
  (#match? @function.builtin
    "^(?i:current_catalog|current_date|current_path|current_role|current_schema|current_time|current_timestamp|current_user|localtime|localtimestamp|rowid|rownum|session_user|sysdate|system_user|systimestamp)$"))

((term
  (identifier) @keyword)
  (#match? @keyword
    "^(?i:filter|following|glob|isnull|lateral|nolock|notnull|nulls|ordinality|preceding|readpast|regexp|rlike|rowlock|separator|similar|tablesample|tablock|tablockx|tabular|terminated|unbounded|updlock|within)$"))

((command
  .
  (keyword) @_raise
  .
  (term
    .
    (identifier) @keyword))
  (#match? @_raise "^(?i:raise)$")
  (#match? @keyword "^(?i:debug|exception|info|log|notice|sqlstate|warning)$"))

((term
  (_)
  .
  (identifier) @keyword)
  (#match? @keyword
    "^(?i:asof|cube|current|exclude|first|groups|ignore|last|locked|matched|matching|next|no|nocase|nowait|of|others|overlaps|percent|pivot|range|respect|rollup|row|rows|sets|skip|ties|to|unpivot)$"))

((term
  .
  (identifier) @keyword
  .
  (keyword))
  (#match? @keyword "^(?i:groups|range|rows)$"))

((term
  (identifier) @keyword
  .
  (identifier) @keyword
  .
  (identifier) @keyword)
  (#match? @keyword "^(?i:at|local|time|zone)$"))

((for_clause
  (term
    .
    (identifier) @keyword))
  (#match? @keyword "^(?i:json|key|no|share|system_time|xml)$"))

((select_clause
  "select"
  .
  (term
    .
    (identifier) @keyword
    .
    [
      (group)
      (number)
      (variable)
    ]))
  (#match? @keyword "^(?i:top)$"))

((limit_clause
  (term
    (identifier) @keyword))
  (#match? @keyword "^(?i:first|next|only|row|rows)$"))

((set_clause
  .
  "set"
  .
  (term
    .
    (identifier) @keyword
    .
    (_)))
  (#match? @keyword "^(?i:global|local|names|role|session|transaction)$"))

((when_clause
  (term
    (identifier) @keyword))
  (#match? @keyword "^(?i:matched|source|target)$"))

; `DATE_TRUNC(a, MONTH)`
((arguments
  (term
    .
    (identifier) @constant.builtin
    .))
  (#match? @constant.builtin
    "^(?:YEAR|QUARTER|MONTH|WEEK|ISOWEEK|DAY|DAYOFWEEK|DAYOFYEAR|HOUR|MINUTE|SECOND|MILLISECOND|MICROSECOND|NANOSECOND)$"))

; Two names in a row where a statement starts: the first one is a command, as in `ANALYZE a`
(command
  !word
  .
  (term
    .
    (identifier) @keyword
    .
    [
      (identifier)
      (number)
      (qualified_name)
      (quoted_identifier)
      (string)
    ]))

(command
  !word
  .
  (term
    .
    (identifier) @function
    .)
  .)

((command
  !word
  (term
    .
    (identifier)
    (identifier) @keyword))
  (#match? @keyword
    "^(?i:abort|absent|access|account|action|activate|add|admin|after|aggregate|algorithm|all|alter|always|analyze|append|application|as_of|assembly|assignment|at|attach|attribute|audit|authentication|authid|authorization|auto|auto_increment|autoextend|autoincrement|before|begin|bernoulli|binding|body|brin|btree|buckets|by|byte|cache|called|capacity|cascade|cascaded|case_insensitive|cast|catalog|change|change_tracking|character|characteristics|characterset|charset|check|checkpoint|choices|cipher|class|clear|clone|cluster|clustered|collection|column|columns|columnstore|comment|commit|committed|completion|compress|compression|compute|concurrently|configuration|conflict|connect|connection|connector|consistent|constraints|contains|content|convert|cost|create|createdb|credential|cross|csv|current|cycle|data|database|databases|day|dbproperties|deallocate|deallocate_unused|deferrable|deferred|defined|definer|definition|delay|delayed|delayed_durability|delimited|delimiter|delta|dependent|depends|detach|deterministic|dictionary|directory|disable|disabled|distkey|distributed|diststyle|drop|dynamic|each|enable|enabled|encode|encoding|encrypted|encryption|end|ends|enforced|engine|error|errors|escaped|event|events|every|evolution|except|exchange|exclusive|executed|expect|expire|explicit|extended|extent|external|failed|failed_login_attempts|family|field|fields|file|fileformat|filegroup|files|fillfactor|filter|finalize|first|float_format|flush|following|follows|for|force|foreign|format|formats|freeze|full|fulltext|function|functions|generated|gin|gist|global|grant|granted|granularity|group|groups|handler|hash|header|heap|hidden|high|high_priority|holder|hour|id_generation|identified|identity|if|ignore|immediate|immutable|implicit|import|include|including|increment|index|indexes|inherit|inherits|initial|initially|initrans|inline|inner|inout|inpath|inplace|input|inputformat|insert_method|install|instance|instead|integration|invisible|invoker|isolation|items|jar|join|keep|key|key_block_size|keyring|keys|kill|last|lateral|layout|leading|leakproof|least|level|library|lifetime|lines|list|live|load|local|locally|location|lock|locked|log|logged|logging|login|low|low_priority|managed|map|mapping|masked|masking|master|match|materialized|max_queries_per_hour|max_rows|max_updates_per_hour|maxextents|maxsize|maxtrans|maxvalue|member|memory|merges|method|min_rows|minextents|minute|minvalue|mode|model|modify|monitoring|month|move|msck|multiset|name|names|native|natural|never|next|no|noaudit|nocache|nocase|nocheck|nocompress|nocopy|nocreatedb|nocreaterole|nocycle|nologging|nologin|nomaxvalue|nominvalue|nonclustered|none|noorder|noparallel|noprecision|norely|nosuperuser|nothing|notification|notify|novalidate|nowait|null|nulls|object|of|off|offline|old|online|only|operator|optimize|option|optional|optionally|options|orc|order|ordered|organization|others|out|outputformat|overriding|overwrite|owned|owner|ownership|pack_keys|package|parallel|parallel_enable|parquet|parser|partial|partition|partitioned|partitions|password|password_lock_time|pctfree|pctincrease|pctused|period|permanent|permissive|persisted|persistent|pipe|pipelined|plain|plan|plans|policies|policy|pragma|precedes|prepare|preserve|primary|prior|private|privileges|procedural|procedure|procedures|profile|project|projection|protection|provider|public|purge|query|quota|quote|random|range|read|readonly|reads|rebuild|recover|recursive|recyclebin|reference|references|referencing|refresh|reindex|relational|release|reload|rely|remove|rename|reorganize|repair|repeatable|replica|replicated|replication|reservation|reset|resource|respect|restart|restrict|restricted|restrictive|result|result_cache|resume|returned|returns|reuse|reverse|revoked|role|roles|rollback|rollup|rotate|routine|routines|row|row_access|row_format|rowformat|rows|rule|safe|sample|savepoint|scale|schedule|schema|schemabinding|schemas|scope|search|second|secondary|secret|secure|security|segment|self|separator|sequence|sequences|serde|serdeproperties|serializable|server|service|session|setof|settings|shard|share|shared|sharing|show|signed|simple|skip|snapshot|sort|sorted|sortkey|source|spatial|specific|split|sql|sqlstate|srid|ssl|stable|stage|start|starts|statement|statistics|stats_auto_recalc|stats_sample_pages|stop|storage|store|stored|stream|streaming|strict|subject|subpartition|substitutable|superuser|support|suspend|swap|switch|sync|system|system_time|table|table_type|tables|tablespace|tag|task|tblproperties|temp|template|temporary|terminated|textfile|textimage_on|ties|tls|to|transaction|transactional|transform|transient|transition|trigger|triggers|truncated|trusted|ttl|type|types|uid|unbounded|uncommitted|under|undrop|union|unlimited|unlock|unlogged|unsafe|unset|until|usage|usage_mode|usefor|user|users|using|vacuum|valid|validate|validation|validator|value|variable|variadic|varray|varrays|version|versioning|view|views|virtual|visible|volatile|volume|warehouse|widget|window|with|without|work|wrapper|write|x509|xlock|year|yes|zerofill)$"))

((command
  .
  [
    (keyword)
    "desc"
    "truncate"
    "use"
  ] @_command
  .
  (term
    (identifier) @keyword))
  (#match? @_command "^(?i:desc|describe|show|truncate|use)$")
  (#match? @keyword
    "^(?i:abort|absent|access|account|action|activate|add|admin|after|aggregate|algorithm|all|alter|always|analyze|append|application|as_of|assembly|assignment|at|attach|attribute|audit|authentication|authid|authorization|auto|auto_increment|autoextend|autoincrement|before|begin|bernoulli|binding|body|brin|btree|buckets|by|byte|cache|called|capacity|cascade|cascaded|case_insensitive|cast|catalog|change|change_tracking|character|characteristics|characterset|charset|check|checkpoint|choices|cipher|class|clear|clone|cluster|clustered|collection|column|columns|columnstore|comment|commit|committed|completion|compress|compression|compute|concurrently|configuration|conflict|connect|connection|connector|consistent|constraints|contains|content|convert|cost|create|createdb|credential|cross|csv|current|cycle|data|database|databases|day|dbproperties|deallocate|deallocate_unused|deferrable|deferred|defined|definer|definition|delay|delayed|delayed_durability|delimited|delimiter|delta|dependent|depends|detach|deterministic|dictionary|directory|disable|disabled|distkey|distributed|diststyle|drop|dynamic|each|enable|enabled|encode|encoding|encrypted|encryption|end|ends|enforced|engine|error|errors|escaped|event|events|every|evolution|except|exchange|exclusive|executed|expect|expire|explicit|extended|extent|external|failed|failed_login_attempts|family|field|fields|file|fileformat|filegroup|files|fillfactor|filter|finalize|first|float_format|flush|following|follows|for|force|foreign|format|formats|freeze|full|fulltext|function|functions|generated|gin|gist|global|grant|granted|granularity|group|groups|handler|hash|header|heap|hidden|high|high_priority|holder|hour|id_generation|identified|identity|if|ignore|immediate|immutable|implicit|import|include|including|increment|index|indexes|inherit|inherits|initial|initially|initrans|inline|inner|inout|inpath|inplace|input|inputformat|insert_method|install|instance|instead|integration|invisible|invoker|isolation|items|jar|join|keep|key|key_block_size|keyring|keys|kill|last|lateral|layout|leading|leakproof|least|level|library|lifetime|lines|list|live|load|local|locally|location|lock|locked|log|logged|logging|login|low|low_priority|managed|map|mapping|masked|masking|master|match|materialized|max_queries_per_hour|max_rows|max_updates_per_hour|maxextents|maxsize|maxtrans|maxvalue|member|memory|merges|method|min_rows|minextents|minute|minvalue|mode|model|modify|monitoring|month|move|msck|multiset|name|names|native|natural|never|next|no|noaudit|nocache|nocase|nocheck|nocompress|nocopy|nocreatedb|nocreaterole|nocycle|nologging|nologin|nomaxvalue|nominvalue|nonclustered|none|noorder|noparallel|noprecision|norely|nosuperuser|nothing|notification|notify|novalidate|nowait|null|nulls|object|of|off|offline|old|online|only|operator|optimize|option|optional|optionally|options|orc|order|ordered|organization|others|out|outputformat|overriding|overwrite|owned|owner|ownership|pack_keys|package|parallel|parallel_enable|parquet|parser|partial|partition|partitioned|partitions|password|password_lock_time|pctfree|pctincrease|pctused|period|permanent|permissive|persisted|persistent|pipe|pipelined|plain|plan|plans|policies|policy|pragma|precedes|prepare|preserve|primary|prior|private|privileges|procedural|procedure|procedures|profile|project|projection|protection|provider|public|purge|query|quota|quote|random|range|read|readonly|reads|rebuild|recover|recursive|recyclebin|reference|references|referencing|refresh|reindex|relational|release|reload|rely|remove|rename|reorganize|repair|repeatable|replica|replicated|replication|reservation|reset|resource|respect|restart|restrict|restricted|restrictive|result|result_cache|resume|returned|returns|reuse|reverse|revoked|role|roles|rollback|rollup|rotate|routine|routines|row|row_access|row_format|rowformat|rows|rule|safe|sample|savepoint|scale|schedule|schema|schemabinding|schemas|scope|search|second|secondary|secret|secure|security|segment|self|separator|sequence|sequences|serde|serdeproperties|serializable|server|service|session|setof|settings|shard|share|shared|sharing|show|signed|simple|skip|snapshot|sort|sorted|sortkey|source|spatial|specific|split|sql|sqlstate|srid|ssl|stable|stage|start|starts|statement|statistics|stats_auto_recalc|stats_sample_pages|stop|storage|store|stored|stream|streaming|strict|subject|subpartition|substitutable|superuser|support|suspend|swap|switch|sync|system|system_time|table|table_type|tables|tablespace|tag|task|tblproperties|temp|template|temporary|terminated|textfile|textimage_on|ties|tls|to|transaction|transactional|transform|transient|transition|trigger|triggers|truncated|trusted|ttl|type|types|uid|unbounded|uncommitted|under|undrop|union|unlimited|unlock|unlogged|unsafe|unset|until|usage|usage_mode|usefor|user|users|using|vacuum|valid|validate|validation|validator|value|variable|variadic|varray|varrays|version|versioning|view|views|virtual|visible|volatile|volume|warehouse|widget|window|with|without|work|wrapper|write|x509|xlock|year|yes|zerofill)$"))

((set_clause
  .
  "set"
  .
  (term
    .
    (identifier) @_what
    (identifier) @keyword))
  (#match? @_what "^(?i:global|local|session|transaction)$")
  (#match? @keyword
    "^(?i:abort|absent|access|account|action|activate|add|admin|after|aggregate|algorithm|all|alter|always|analyze|append|application|as_of|assembly|assignment|at|attach|attribute|audit|authentication|authid|authorization|auto|auto_increment|autoextend|autoincrement|before|begin|bernoulli|binding|body|brin|btree|buckets|by|byte|cache|called|capacity|cascade|cascaded|case_insensitive|cast|catalog|change|change_tracking|character|characteristics|characterset|charset|check|checkpoint|choices|cipher|class|clear|clone|cluster|clustered|collection|column|columns|columnstore|comment|commit|committed|completion|compress|compression|compute|concurrently|configuration|conflict|connect|connection|connector|consistent|constraints|contains|content|convert|cost|create|createdb|credential|cross|csv|current|cycle|data|database|databases|day|dbproperties|deallocate|deallocate_unused|deferrable|deferred|defined|definer|definition|delay|delayed|delayed_durability|delimited|delimiter|delta|dependent|depends|detach|deterministic|dictionary|directory|disable|disabled|distkey|distributed|diststyle|drop|dynamic|each|enable|enabled|encode|encoding|encrypted|encryption|end|ends|enforced|engine|error|errors|escaped|event|events|every|evolution|except|exchange|exclusive|executed|expect|expire|explicit|extended|extent|external|failed|failed_login_attempts|family|field|fields|file|fileformat|filegroup|files|fillfactor|filter|finalize|first|float_format|flush|following|follows|for|force|foreign|format|formats|freeze|full|fulltext|function|functions|generated|gin|gist|global|grant|granted|granularity|group|groups|handler|hash|header|heap|hidden|high|high_priority|holder|hour|id_generation|identified|identity|if|ignore|immediate|immutable|implicit|import|include|including|increment|index|indexes|inherit|inherits|initial|initially|initrans|inline|inner|inout|inpath|inplace|input|inputformat|insert_method|install|instance|instead|integration|invisible|invoker|isolation|items|jar|join|keep|key|key_block_size|keyring|keys|kill|last|lateral|layout|leading|leakproof|least|level|library|lifetime|lines|list|live|load|local|locally|location|lock|locked|log|logged|logging|login|low|low_priority|managed|map|mapping|masked|masking|master|match|materialized|max_queries_per_hour|max_rows|max_updates_per_hour|maxextents|maxsize|maxtrans|maxvalue|member|memory|merges|method|min_rows|minextents|minute|minvalue|mode|model|modify|monitoring|month|move|msck|multiset|name|names|native|natural|never|next|no|noaudit|nocache|nocase|nocheck|nocompress|nocopy|nocreatedb|nocreaterole|nocycle|nologging|nologin|nomaxvalue|nominvalue|nonclustered|none|noorder|noparallel|noprecision|norely|nosuperuser|nothing|notification|notify|novalidate|nowait|null|nulls|object|of|off|offline|old|online|only|operator|optimize|option|optional|optionally|options|orc|order|ordered|organization|others|out|outputformat|overriding|overwrite|owned|owner|ownership|pack_keys|package|parallel|parallel_enable|parquet|parser|partial|partition|partitioned|partitions|password|password_lock_time|pctfree|pctincrease|pctused|period|permanent|permissive|persisted|persistent|pipe|pipelined|plain|plan|plans|policies|policy|pragma|precedes|prepare|preserve|primary|prior|private|privileges|procedural|procedure|procedures|profile|project|projection|protection|provider|public|purge|query|quota|quote|random|range|read|readonly|reads|rebuild|recover|recursive|recyclebin|reference|references|referencing|refresh|reindex|relational|release|reload|rely|remove|rename|reorganize|repair|repeatable|replica|replicated|replication|reservation|reset|resource|respect|restart|restrict|restricted|restrictive|result|result_cache|resume|returned|returns|reuse|reverse|revoked|role|roles|rollback|rollup|rotate|routine|routines|row|row_access|row_format|rowformat|rows|rule|safe|sample|savepoint|scale|schedule|schema|schemabinding|schemas|scope|search|second|secondary|secret|secure|security|segment|self|separator|sequence|sequences|serde|serdeproperties|serializable|server|service|session|setof|settings|shard|share|shared|sharing|show|signed|simple|skip|snapshot|sort|sorted|sortkey|source|spatial|specific|split|sql|sqlstate|srid|ssl|stable|stage|start|starts|statement|statistics|stats_auto_recalc|stats_sample_pages|stop|storage|store|stored|stream|streaming|strict|subject|subpartition|substitutable|superuser|support|suspend|swap|switch|sync|system|system_time|table|table_type|tables|tablespace|tag|task|tblproperties|temp|template|temporary|terminated|textfile|textimage_on|ties|tls|to|transaction|transactional|transform|transient|transition|trigger|triggers|truncated|trusted|ttl|type|types|uid|unbounded|uncommitted|under|undrop|union|unlimited|unlock|unlogged|unsafe|unset|until|usage|usage_mode|usefor|user|users|using|vacuum|valid|validate|validation|validator|value|variable|variadic|varray|varrays|version|versioning|view|views|virtual|visible|volatile|volume|warehouse|widget|window|with|without|work|wrapper|write|x509|xlock|year|yes|zerofill)$"))

; In a definition nearly any name is a word of the language
([
  (alter_statement
    (identifier) @keyword)
  (constraint
    (identifier) @keyword)
  (column_definition
    (identifier) @keyword)
  (copy_statement
    (identifier) @keyword)
  (create_index
    (identifier) @keyword)
  (create_routine
    (identifier) @keyword)
  (create_statement
    (identifier) @keyword)
  (create_table
    (identifier) @keyword)
  (create_view
    (identifier) @keyword)
  (declaration
    (identifier) @keyword)
  (drop_statement
    (identifier) @keyword)
  (explain_clause
    (identifier) @keyword)
  (insert_clause
    (identifier) @keyword)
  (routine
    (identifier) @keyword)
  (transaction
    (identifier) @keyword)
  (utility_statement
    (identifier) @keyword)
]
  (#match? @keyword
    "^(?i:abort|absent|access|account|action|activate|add|admin|after|aggregate|algorithm|all|alter|always|analyze|append|application|as_of|assembly|assignment|at|attach|attribute|audit|authentication|authid|authorization|auto|auto_increment|autoextend|autoincrement|before|begin|bernoulli|binding|body|brin|btree|buckets|by|byte|cache|called|capacity|cascade|cascaded|case_insensitive|cast|catalog|change|change_tracking|character|characteristics|characterset|charset|check|checkpoint|choices|cipher|class|clear|clone|cluster|clustered|collection|column|columns|columnstore|comment|commit|committed|completion|compress|compression|compute|concurrently|configuration|conflict|connect|connection|connector|consistent|constraints|contains|content|convert|cost|create|createdb|credential|cross|csv|current|cycle|data|database|databases|day|dbproperties|deallocate|deallocate_unused|deferrable|deferred|defined|definer|definition|delay|delayed|delayed_durability|delimited|delimiter|delta|dependent|depends|detach|deterministic|dictionary|directory|disable|disabled|distkey|distributed|diststyle|drop|dynamic|each|enable|enabled|encode|encoding|encrypted|encryption|end|ends|enforced|engine|error|errors|escaped|event|events|every|evolution|except|exchange|exclusive|executed|expect|expire|explicit|extended|extent|external|failed|failed_login_attempts|family|field|fields|file|fileformat|filegroup|files|fillfactor|filter|finalize|first|float_format|flush|following|follows|for|force|foreign|format|formats|freeze|full|fulltext|function|functions|generated|gin|gist|global|grant|granted|granularity|group|groups|handler|hash|header|heap|hidden|high|high_priority|holder|hour|id_generation|identified|identity|if|ignore|immediate|immutable|implicit|import|include|including|increment|index|indexes|inherit|inherits|initial|initially|initrans|inline|inner|inout|inpath|inplace|input|inputformat|insert_method|install|instance|instead|integration|invisible|invoker|isolation|items|jar|join|keep|key|key_block_size|keyring|keys|kill|last|lateral|layout|leading|leakproof|least|level|library|lifetime|lines|list|live|load|local|locally|location|lock|locked|log|logged|logging|login|low|low_priority|managed|map|mapping|masked|masking|master|match|materialized|max_queries_per_hour|max_rows|max_updates_per_hour|maxextents|maxsize|maxtrans|maxvalue|member|memory|merges|method|min_rows|minextents|minute|minvalue|mode|model|modify|monitoring|month|move|msck|multiset|name|names|native|natural|never|next|no|noaudit|nocache|nocase|nocheck|nocompress|nocopy|nocreatedb|nocreaterole|nocycle|nologging|nologin|nomaxvalue|nominvalue|nonclustered|none|noorder|noparallel|noprecision|norely|nosuperuser|nothing|notification|notify|novalidate|nowait|null|nulls|object|of|off|offline|old|online|only|operator|optimize|option|optional|optionally|options|orc|order|ordered|organization|others|out|outputformat|overriding|overwrite|owned|owner|ownership|pack_keys|package|parallel|parallel_enable|parquet|parser|partial|partition|partitioned|partitions|password|password_lock_time|pctfree|pctincrease|pctused|period|permanent|permissive|persisted|persistent|pipe|pipelined|plain|plan|plans|policies|policy|pragma|precedes|prepare|preserve|primary|prior|private|privileges|procedural|procedure|procedures|profile|project|projection|protection|provider|public|purge|query|quota|quote|random|range|read|readonly|reads|rebuild|recover|recursive|recyclebin|reference|references|referencing|refresh|reindex|relational|release|reload|rely|remove|rename|reorganize|repair|repeatable|replica|replicated|replication|reservation|reset|resource|respect|restart|restrict|restricted|restrictive|result|result_cache|resume|returned|returns|reuse|reverse|revoked|role|roles|rollback|rollup|rotate|routine|routines|row|row_access|row_format|rowformat|rows|rule|safe|sample|savepoint|scale|schedule|schema|schemabinding|schemas|scope|search|second|secondary|secret|secure|security|segment|self|separator|sequence|sequences|serde|serdeproperties|serializable|server|service|session|setof|settings|shard|share|shared|sharing|show|signed|simple|skip|snapshot|sort|sorted|sortkey|source|spatial|specific|split|sql|sqlstate|srid|ssl|stable|stage|start|starts|statement|statistics|stats_auto_recalc|stats_sample_pages|stop|storage|store|stored|stream|streaming|strict|subject|subpartition|substitutable|superuser|support|suspend|swap|switch|sync|system|system_time|table|table_type|tables|tablespace|tag|task|tblproperties|temp|template|temporary|terminated|textfile|textimage_on|ties|tls|to|transaction|transactional|transform|transient|transition|trigger|triggers|truncated|trusted|ttl|type|types|uid|unbounded|uncommitted|under|undrop|union|unlimited|unlock|unlogged|unsafe|unset|until|usage|usage_mode|usefor|user|users|using|vacuum|valid|validate|validation|validator|value|variable|variadic|varray|varrays|version|versioning|view|views|virtual|visible|volatile|volume|warehouse|widget|window|with|without|work|wrapper|write|x509|xlock|year|yes|zerofill)$"))

((create_routine
  (identifier) @keyword
  .
  (identifier) @string.special.symbol)
  (#match? @keyword "^(?i:language)$"))

(create_table
  name: (identifier) @type)

(create_view
  name: (identifier) @type)

(create_routine
  name: (identifier) @function)

(column_definition
  name: (_) @variable.other.member)

(declaration
  name: (_) @variable)

; `KEY a (b)` of MySQL
((column_definition
  name: (identifier) @keyword)
  (#match? @keyword "^(?i:fulltext|index|key|period|primary|projection|spatial)$"))

(column_definition
  name: (identifier) @variable.other.member
  .
  [
    (identifier) @type.builtin
    (call
      name: (identifier) @type.builtin)
  ]
  (#match? @type.builtin
    "^(?i:array|bfile|bigint|bigserial|binary|binary_double|binary_float|bit|blob|bool|boolean|box|bytea|byteint|bytes|char|character|cidr|circle|clob|cursor|date|daterange|datetime|datetime2|datetimeoffset|dec|decimal|double|enum|fixed|fixedstring|float|float32|float4|float64|float8|geography|geometry|hierarchyid|hstore|image|inet|int|int128|int16|int2|int256|int32|int4|int4range|int64|int8|int8range|integer|interval|json|jsonb|line|list|long|longblob|longtext|lowcardinality|lseg|macaddr|map|medium|mediumblob|mediumint|mediumtext|money|name|nchar|nclob|ntext|nullable|number|numeric|numrange|nvarchar|nvarchar2|object|oid|path|pls_integer|point|polygon|precision|raw|real|record|regclass|regproc|regrole|regtype|rowid|rowversion|serial|serial4|serial8|signed|smalldatetime|smallint|smallmoney|smallserial|sql_variant|string|struct|super|sysname|text|time|timestamp|timestamp_ltz|timestamp_ntz|timestamp_tz|timestamptz|timetz|tinyblob|tinyint|tinytext|tsquery|tsrange|tstzrange|tsvector|tuple|uint128|uint16|uint256|uint32|uint64|uint8|uniqueidentifier|unsigned|urowid|uuid|varbinary|varbit|varchar|varchar2|variant|varying|vector|void|xml|xmltype|year|zone)$"))

; Signs

(operator) @operator

(call
  arguments: (arguments
    (term
      (operator) @operator)))

(qualified_name
  "*" @operator)

(field
  "*" @operator)

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(batch_end
  "/" @punctuation.delimiter)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
