; From nvim-treesitter (Apache-2.0).

((apex_code) @injection.content
  (#set! injection.language "apex")
  (#set! injection.combined))

; SOQL_EXECUTE_BEGIN|[12]|Aggregations:0|SELECT Id FROM Account
((event_detail_value) @injection.content
  (#match? @injection.content "^(?i:SELECT)\\s")
  (#set! injection.language "soql"))

((event_detail_value) @injection.content
  (#match? @injection.content "^(\\{\"|\\[[{\"])")
  (#set! injection.language "json"))
