; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Names

(object_reference
  name: (identifier) @type)

(object_reference
  schema: (identifier) @namespace)

(object_reference
  database: (identifier) @namespace)

(create_schema
  (identifier) @namespace)

(cte
  .
  (identifier) @type)

(field
  name: (identifier) @variable.other.member)

(field
  column: (identifier) @variable.other.member)

(column
  (identifier) @variable.other.member)

(column_definition
  name: (identifier) @variable.other.member)

(function_argument
  (identifier) @variable.parameter)

(named_argument
  name: (identifier) @variable.parameter)

(parameter) @variable.parameter

(create_function
  (object_reference
    name: (identifier) @function))

(invocation
  (object_reference
    name: (identifier) @function))

((invocation
  (object_reference
    name: (identifier) @function.builtin
    !schema))
  (#match? @function.builtin
    "^(?i:abs|avg|ceil|coalesce|concat|count|date_trunc|extract|floor|greatest|least|length|lower|max|min|now|nullif|round|row_number|substring|sum|trim|upper)$"))

(function_language
  (identifier) @string.special.symbol)

; Literals

(literal) @string

((literal) @constant.numeric.integer
  (#match? @constant.numeric.integer "^[-+]?[0-9]+$"))

((literal) @constant.numeric.float
  (#match? @constant.numeric.float "^[-+]?([0-9]+\\.[0-9]*|\\.[0-9]+)([eE][-+]?[0-9]+)?$"))

(comment) @comment.line

(marginalia) @comment.block

(dollar_quote) @punctuation.special

[
  (keyword_action)
  (keyword_add)
  (keyword_admin)
  (keyword_after)
  (keyword_all)
  (keyword_alter)
  (keyword_analyze)
  (keyword_any)
  (keyword_as)
  (keyword_attribute)
  (keyword_authorization)
  (keyword_before)
  (keyword_begin)
  (keyword_cache)
  (keyword_cached)
  (keyword_called)
  (keyword_change)
  (keyword_characteristics)
  (keyword_column)
  (keyword_columns)
  (keyword_comment)
  (keyword_commit)
  (keyword_committed)
  (keyword_compression)
  (keyword_compute)
  (keyword_conflict)
  (keyword_connection)
  (keyword_constraint)
  (keyword_constraints)
  (keyword_copy)
  (keyword_create)
  (keyword_cross)
  (keyword_current)
  (keyword_current_role)
  (keyword_current_user)
  (keyword_cycle)
  (keyword_data)
  (keyword_database)
  (keyword_declare)
  (keyword_deferrable)
  (keyword_deferred)
  (keyword_definer)
  (keyword_delete)
  (keyword_delimiter)
  (keyword_disable)
  (keyword_distinct)
  (keyword_drop)
  (keyword_duplicate)
  (keyword_each)
  (keyword_enable)
  (keyword_encoding)
  (keyword_encrypted)
  (keyword_end)
  (keyword_escape)
  (keyword_exclude)
  (keyword_execute)
  (keyword_exists)
  (keyword_explain)
  (keyword_extended)
  (keyword_extension)
  (keyword_fields)
  (keyword_filter)
  (keyword_follows)
  (keyword_for)
  (keyword_force)
  (keyword_force_not_null)
  (keyword_force_null)
  (keyword_force_quote)
  (keyword_foreign)
  (keyword_format)
  (keyword_freeze)
  (keyword_from)
  (keyword_full)
  (keyword_function)
  (keyword_grant)
  (keyword_granted)
  (keyword_group)
  (keyword_groups)
  (keyword_having)
  (keyword_header)
  (keyword_if)
  (keyword_immediate)
  (keyword_include)
  (keyword_increment)
  (keyword_index)
  (keyword_initially)
  (keyword_inner)
  (keyword_inout)
  (keyword_input)
  (keyword_inputformat)
  (keyword_insert)
  (keyword_instead)
  (keyword_into)
  (keyword_invoker)
  (keyword_isolation)
  (keyword_join)
  (keyword_key)
  (keyword_language)
  (keyword_lateral)
  (keyword_left)
  (keyword_level)
  (keyword_limit)
  (keyword_lines)
  (keyword_location)
  (keyword_logged)
  (keyword_main)
  (keyword_maintain)
  (keyword_match)
  (keyword_matched)
  (keyword_merge)
  (keyword_modify)
  (keyword_name)
  (keyword_names)
  (keyword_natural)
  (keyword_new)
  (keyword_no)
  (keyword_none)
  (keyword_of)
  (keyword_off)
  (keyword_offset)
  (keyword_oid)
  (keyword_oids)
  (keyword_old)
  (keyword_only)
  (keyword_optimize)
  (keyword_order)
  (keyword_ordinality)
  (keyword_others)
  (keyword_out)
  (keyword_outer)
  (keyword_outputformat)
  (keyword_over)
  (keyword_overwrite)
  (keyword_owned)
  (keyword_owner)
  (keyword_partition)
  (keyword_partitioned)
  (keyword_password)
  (keyword_permissive)
  (keyword_pivot)
  (keyword_plain)
  (keyword_policy)
  (keyword_precedes)
  (keyword_precision)
  (keyword_primary)
  (keyword_privileges)
  (keyword_procedure)
  (keyword_program)
  (keyword_public)
  (keyword_qualify)
  (keyword_quote)
  (keyword_range)
  (keyword_read)
  (keyword_references)
  (keyword_referencing)
  (keyword_refresh)
  (keyword_regclass)
  (keyword_regnamespace)
  (keyword_regproc)
  (keyword_regtype)
  (keyword_rename)
  (keyword_repeatable)
  (keyword_replace)
  (keyword_reset)
  (keyword_respect)
  (keyword_restart)
  (keyword_restricted)
  (keyword_restrictive)
  (keyword_returning)
  (keyword_returns)
  (keyword_revoke)
  (keyword_rewrite)
  (keyword_right)
  (keyword_role)
  (keyword_rollback)
  (keyword_row)
  (keyword_rows)
  (keyword_schema)
  (keyword_security)
  (keyword_select)
  (keyword_separator)
  (keyword_sequence)
  (keyword_serde)
  (keyword_serializable)
  (keyword_session)
  (keyword_session_user)
  (keyword_set)
  (keyword_setof)
  (keyword_show)
  (keyword_snapshot)
  (keyword_some)
  (keyword_sort)
  (keyword_split)
  (keyword_stable)
  (keyword_start)
  (keyword_statement)
  (keyword_stdin)
  (keyword_storage)
  (keyword_stored)
  (keyword_support)
  (keyword_table)
  (keyword_tables)
  (keyword_tablespace)
  (keyword_tablets)
  (keyword_tblproperties)
  (keyword_ties)
  (keyword_to)
  (keyword_transaction)
  (keyword_trigger)
  (keyword_truncate)
  (keyword_type)
  (keyword_uncached)
  (keyword_uncommitted)
  (keyword_unload)
  (keyword_unpivot)
  (keyword_unsafe)
  (keyword_until)
  (keyword_update)
  (keyword_use)
  (keyword_user)
  (keyword_using)
  (keyword_vacuum)
  (keyword_valid)
  (keyword_value)
  (keyword_values)
  (keyword_variadic)
  (keyword_verbose)
  (keyword_version)
  (keyword_view)
  (keyword_virtual)
  (keyword_where)
  (keyword_window)
  (keyword_with)
  (keyword_within)
  (keyword_without)
  (keyword_write)
  (keyword_zerofill)
  (keyword_zone)
] @keyword

[
  (keyword_always)
  (keyword_asc)
  (keyword_atomic)
  (keyword_auto_increment)
  (keyword_collate)
  (keyword_concurrently)
  (keyword_cost)
  (keyword_current_timestamp)
  (keyword_default)
  (keyword_delimited)
  (keyword_desc)
  (keyword_engine)
  (keyword_escaped)
  (keyword_first)
  (keyword_following)
  (keyword_generated)
  (keyword_identity)
  (keyword_immutable)
  (keyword_last)
  (keyword_leakproof)
  (keyword_nulls)
  (keyword_parallel)
  (keyword_preceding)
  (keyword_replication)
  (keyword_safe)
  (keyword_strict)
  (keyword_terminated)
  (keyword_unsigned)
] @attribute

(keyword_null) @constant.builtin

[
  (keyword_false)
  (keyword_true)
] @constant.builtin.boolean

[
  (keyword_array)
  (keyword_brin)
  (keyword_btree)
  (keyword_cast)
  (keyword_gin)
  (keyword_gist)
  (keyword_hash)
  (keyword_object_id)
  (keyword_spgist)
] @function.builtin

[
  (keyword_case)
  (keyword_else)
  (keyword_then)
  (keyword_when)
] @keyword.control.conditional

(keyword_while) @keyword.control.repeat

(keyword_return) @keyword.control.return

[
  (keyword_and)
  (keyword_between)
  (keyword_by)
  (keyword_do)
  (keyword_except)
  (keyword_in)
  (keyword_intersect)
  (keyword_is)
  (keyword_like)
  (keyword_not)
  (keyword_on)
  (keyword_or)
  (keyword_rlike)
  (keyword_similar)
  (keyword_union)
] @keyword.operator

[
  (keyword_avro)
  (keyword_bin_pack)
  (keyword_cascade)
  (keyword_cascaded)
  (keyword_check)
  (keyword_csv)
  (keyword_delayed)
  (keyword_external)
  (keyword_high_priority)
  (keyword_ignore)
  (keyword_incremental)
  (keyword_jsonfile)
  (keyword_local)
  (keyword_low_priority)
  (keyword_materialized)
  (keyword_maxvalue)
  (keyword_metadata)
  (keyword_minvalue)
  (keyword_noscan)
  (keyword_nothing)
  (keyword_nowait)
  (keyword_option)
  (keyword_orc)
  (keyword_parquet)
  (keyword_rcfile)
  (keyword_recursive)
  (keyword_restrict)
  (keyword_sequencefile)
  (keyword_statistics)
  (keyword_stats)
  (keyword_temp)
  (keyword_temporary)
  (keyword_textfile)
  (keyword_unbounded)
  (keyword_unique)
  (keyword_unlogged)
  (keyword_volatile)
  (keyword_wait)
] @keyword.storage.modifier

[
  (keyword_bigint)
  (keyword_bigserial)
  (keyword_binary)
  (keyword_bit)
  (keyword_boolean)
  (keyword_box2d)
  (keyword_box3d)
  (keyword_bytea)
  (keyword_char)
  (keyword_character)
  (keyword_date)
  (keyword_datetime)
  (keyword_datetime2)
  (keyword_datetimeoffset)
  (keyword_decimal)
  (keyword_double)
  (keyword_enum)
  (keyword_float)
  (keyword_geography)
  (keyword_geometry)
  (keyword_image)
  (keyword_inet)
  (keyword_int)
  (keyword_interval)
  (keyword_json)
  (keyword_jsonb)
  (keyword_mediumint)
  (keyword_money)
  (keyword_nchar)
  (keyword_numeric)
  (keyword_nvarchar)
  (keyword_real)
  (keyword_serial)
  (keyword_smalldatetime)
  (keyword_smallint)
  (keyword_smallmoney)
  (keyword_smallserial)
  (keyword_string)
  (keyword_text)
  (keyword_time)
  (keyword_timestamp)
  (keyword_timestamptz)
  (keyword_tinyint)
  (keyword_uuid)
  (keyword_varbinary)
  (keyword_varchar)
  (keyword_varying)
  (keyword_xml)
] @type.builtin

; Signs

[
  "!="
  "%"
  "*"
  "+"
  "-"
  "/"
  ":="
  "<"
  "<="
  "<>"
  "="
  "=>"
  ">"
  ">="
  "^"
  (op_other)
  (op_unary_other)
] @operator

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

[
  ","
  "."
  ":"
  "::"
  ";"
] @punctuation.delimiter

(all_fields) @operator
