((list
  .
  (symbol) @_define
  .
  (symbol) @name) @definition.class
  (#any-of? @_define "defwidget" "defwindow"))

((list
  .
  (symbol) @_define
  (symbol) @name) @definition.constant
  (#any-of? @_define "deflisten" "defpoll" "defvar"))
