(soql_query_body) @local.scope

; FROM Contact c
(storage_alias
  (storage_identifier)
  (identifier) @local.definition.variable)

(field_identifier
  (dotted_identifier
    .
    (identifier) @local.reference))

(field_list
  (dotted_identifier
    .
    (identifier) @local.reference))

(storage_identifier
  (dotted_identifier
    .
    (identifier) @local.reference))
