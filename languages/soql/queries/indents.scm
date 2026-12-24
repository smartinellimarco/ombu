; inherits: _soql

; What is left open
(ERROR
  "TYPEOF" @opener) @indent @extend

(ERROR
  [
    "AND"
    "FROM"
    "GROUP_BY"
    "HAVING"
    "OR"
    "ORDER_BY"
    "SELECT"
    "WHERE"
  ] @indent @extend)
