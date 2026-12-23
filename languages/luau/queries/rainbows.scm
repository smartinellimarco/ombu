[
  (anon_fn)
  (arglist "(")
  (attribute "@[")
  (dyntype)
  (exp_wrap)
  (field "[")
  (fn_stmt)
  (fntype "<")
  (indexertype)
  (key "[")
  (littable)
  (local_fn_stmt)
  (namedtype "<")
  (paramtypelist)
  (parattr_param "(")
  (table)
  (tbtype)
  (type_fn_stmt)
  (type_stmt "<")
  (typepack "(")
  (unicode_escape)
  (wraptype)
] @rainbow.scope

[
  "("
  ")"
  "@["
  "["
  "]"
  "{"
  "}"
] @rainbow.bracket

[
  (anon_fn
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (fn_stmt
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (fntype
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (local_fn_stmt
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (namedtype
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (type_stmt
    [
      "<"
      ">"
    ] @rainbow.bracket)
]
