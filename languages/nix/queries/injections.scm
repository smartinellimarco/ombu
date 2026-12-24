; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (block_comment)
  (doc_comment)
  (line_comment)
] @injection.content
  (#set! injection.language "comment"))

; The language in a comment before the string: /* lua */ ''...''
(([
  (block_comment)
  (doc_comment)
  (line_comment)
] @injection.language
  .
  [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @injection.language "^/[*] [a-zA-Z0-9_+-]+ [*]/$")
  (#offset! @injection.language 0 3 0 -3)
  (#set! injection.combined "parent"))

(([
  (block_comment)
  (doc_comment)
  (line_comment)
] @injection.language
  .
  [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @injection.language "^# ?[a-z0-9_+-]+$")
  (#offset! @injection.language 0 2 0 0)
  (#set! injection.combined "parent"))

; By the name of the attribute
((binding
  attrpath: (attrpath
    attr: (identifier) @_name
    .)
  expression: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
    (let_expression
      body: (indented_string_expression
        (string_fragment) @injection.content))
    (binary_expression
      (indented_string_expression
        (string_fragment) @injection.content))
  ])
  (#match? @_name "(Phase|^command|^(pre|post)[A-Z]\\w*|[sS]cript|[hH]ook|^startup)$")
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

((binding
  attrpath: (attrpath
    attr: (identifier) @_name
    .)
  expression: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
    (let_expression
      body: (indented_string_expression
        (string_fragment) @injection.content))
    (binary_expression
      (indented_string_expression
        (string_fragment) @injection.content))
  ])
  (#match? @_name "^testScript$")
  (#set! injection.language "python")
  (#set! injection.combined "parent"))

; { type = "lua"; config = "..."; }
((binding_set
  (binding
    attrpath: (attrpath
      (identifier) @_type)
    expression: (string_expression
      (string_fragment) @injection.language))
  (binding
    attrpath: (attrpath
      (identifier) @_config)
    expression: [
      (string_expression
        (string_fragment) @injection.content)
      (indented_string_expression
        (string_fragment) @injection.content)
    ]))
  (#eq? @_type "type")
  (#eq? @_config "config")
  (#any-of? @injection.language "fennel" "lua")
  (#set! injection.combined "parent"))

((binding_set
  (binding
    attrpath: (attrpath
      (identifier) @_config)
    expression: [
      (string_expression
        (string_fragment) @injection.content)
      (indented_string_expression
        (string_fragment) @injection.content)
    ])
  (binding
    attrpath: (attrpath
      (identifier) @_type)
    expression: (string_expression
      (string_fragment) @injection.language)))
  (#eq? @_type "type")
  (#eq? @_config "config")
  (#any-of? @injection.language "fennel" "lua")
  (#set! injection.combined "parent"))

; By the function it is given to
((apply_expression
  function: (_) @_function
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])(match|split)$")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

((apply_expression
  function: (_) @_function
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])fromJSON$")
  (#set! injection.language "json")
  (#set! injection.combined "parent"))

((apply_expression
  function: (_) @_function
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])fromTOML$")
  (#set! injection.language "toml")
  (#set! injection.combined "parent"))

((apply_expression
  function: (_) @_function
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])literalExpression$")
  (#set! injection.language "nix")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (_) @_function)
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])writeShellScript(Bin)?$")
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (apply_expression
      function: (_) @_function))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])runCommand((No)?CC)?(Local)?$")
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

((apply_expression
  function: (_) @_function
  argument: (attrset_expression
    (binding_set
      (binding
        attrpath: (attrpath
          (identifier) @_name)
        expression: [
          (indented_string_expression
            (string_fragment) @injection.content)
          (let_expression
            body: (indented_string_expression
              (string_fragment) @injection.content))
        ]))))
  (#match? @_function "(^|[.])writeShellApplication$")
  (#eq? @_name "text")
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

; pkgs.writers
((apply_expression
  function: [
    (apply_expression
      function: (_) @_function)
    (apply_expression
      function: (apply_expression
        function: (_) @_function))
  ]
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write[BD]ash(Bin)?$")
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

((apply_expression
  function: [
    (apply_expression
      function: (_) @_function)
    (apply_expression
      function: (apply_expression
        function: (_) @_function))
  ]
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])writeC(Bin)?$")
  (#set! injection.language "c")
  (#set! injection.combined "parent"))

((apply_expression
  function: [
    (apply_expression
      function: (_) @_function)
    (apply_expression
      function: (apply_expression
        function: (_) @_function))
  ]
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])writeBabashka(Bin)?$")
  (#set! injection.language "clojure")
  (#set! injection.combined "parent"))

((apply_expression
  function: [
    (apply_expression
      function: (_) @_function)
    (apply_expression
      function: (apply_expression
        function: (_) @_function))
  ]
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])writeFish(Bin)?$")
  (#set! injection.language "fish")
  (#set! injection.combined "parent"))

((apply_expression
  function: [
    (apply_expression
      function: (_) @_function)
    (apply_expression
      function: (apply_expression
        function: (_) @_function))
  ]
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])writeHaskell(Bin)?$")
  (#set! injection.language "haskell")
  (#set! injection.combined "parent"))

((apply_expression
  function: [
    (apply_expression
      function: (_) @_function)
    (apply_expression
      function: (apply_expression
        function: (_) @_function))
  ]
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])writeJS(Bin)?$")
  (#set! injection.language "javascript")
  (#set! injection.combined "parent"))

((apply_expression
  function: [
    (apply_expression
      function: (_) @_function)
    (apply_expression
      function: (apply_expression
        function: (_) @_function))
  ]
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])writeLua(Bin)?$")
  (#set! injection.language "lua")
  (#set! injection.combined "parent"))

((apply_expression
  function: [
    (apply_expression
      function: (_) @_function)
    (apply_expression
      function: (apply_expression
        function: (_) @_function))
  ]
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])writeNginxConfig$")
  (#set! injection.language "nginx")
  (#set! injection.combined "parent"))

((apply_expression
  function: [
    (apply_expression
      function: (_) @_function)
    (apply_expression
      function: (apply_expression
        function: (_) @_function))
  ]
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])writeNim(Bin)?$")
  (#set! injection.language "nim")
  (#set! injection.combined "parent"))

((apply_expression
  function: [
    (apply_expression
      function: (_) @_function)
    (apply_expression
      function: (apply_expression
        function: (_) @_function))
  ]
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])writeNu(Bin)?$")
  (#set! injection.language "nu")
  (#set! injection.combined "parent"))

((apply_expression
  function: [
    (apply_expression
      function: (_) @_function)
    (apply_expression
      function: (apply_expression
        function: (_) @_function))
  ]
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])writePerl(Bin)?$")
  (#set! injection.language "perl")
  (#set! injection.combined "parent"))

((apply_expression
  function: [
    (apply_expression
      function: (_) @_function)
    (apply_expression
      function: (apply_expression
        function: (_) @_function))
  ]
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Python|PyPy)[23]?(Bin)?$")
  (#set! injection.language "python")
  (#set! injection.combined "parent"))

((apply_expression
  function: [
    (apply_expression
      function: (_) @_function)
    (apply_expression
      function: (apply_expression
        function: (_) @_function))
  ]
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])writeRuby(Bin)?$")
  (#set! injection.language "ruby")
  (#set! injection.combined "parent"))

((apply_expression
  function: [
    (apply_expression
      function: (_) @_function)
    (apply_expression
      function: (apply_expression
        function: (_) @_function))
  ]
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])writeRust(Bin)?$")
  (#set! injection.language "rust")
  (#set! injection.combined "parent"))

((apply_expression
  function: [
    (apply_expression
      function: (_) @_function)
    (apply_expression
      function: (apply_expression
        function: (_) @_function))
  ]
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])writeGuile(Bin)?$")
  (#set! injection.language "scheme")
  (#set! injection.combined "parent"))

; By the name of the file it is written to
((apply_expression
  function: (apply_expression
    function: (_) @_function
    argument: (string_expression
      (string_fragment) @_file))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Script(Bin)?|Text(Dir)?)$")
  (#match? @_file "[.](bash|sh)$")
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (_) @_function
    argument: (string_expression
      (string_fragment) @_file))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Script(Bin)?|Text(Dir)?)$")
  (#match? @_file "[.](css)$")
  (#set! injection.language "css")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (_) @_function
    argument: (string_expression
      (string_fragment) @_file))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Script(Bin)?|Text(Dir)?)$")
  (#match? @_file "[.](html?)$")
  (#set! injection.language "html")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (_) @_function
    argument: (string_expression
      (string_fragment) @_file))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Script(Bin)?|Text(Dir)?)$")
  (#match? @_file "[.]([cm]?js)$")
  (#set! injection.language "javascript")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (_) @_function
    argument: (string_expression
      (string_fragment) @_file))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Script(Bin)?|Text(Dir)?)$")
  (#match? @_file "[.](json)$")
  (#set! injection.language "json")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (_) @_function
    argument: (string_expression
      (string_fragment) @_file))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Script(Bin)?|Text(Dir)?)$")
  (#match? @_file "[.](lua)$")
  (#set! injection.language "lua")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (_) @_function
    argument: (string_expression
      (string_fragment) @_file))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Script(Bin)?|Text(Dir)?)$")
  (#match? @_file "[.](md)$")
  (#set! injection.language "markdown")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (_) @_function
    argument: (string_expression
      (string_fragment) @_file))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Script(Bin)?|Text(Dir)?)$")
  (#match? @_file "[.](nix)$")
  (#set! injection.language "nix")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (_) @_function
    argument: (string_expression
      (string_fragment) @_file))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Script(Bin)?|Text(Dir)?)$")
  (#match? @_file "[.](py)$")
  (#set! injection.language "python")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (_) @_function
    argument: (string_expression
      (string_fragment) @_file))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Script(Bin)?|Text(Dir)?)$")
  (#match? @_file "[.](rs)$")
  (#set! injection.language "rust")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (_) @_function
    argument: (string_expression
      (string_fragment) @_file))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Script(Bin)?|Text(Dir)?)$")
  (#match? @_file "[.](sql)$")
  (#set! injection.language "sql")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (_) @_function
    argument: (string_expression
      (string_fragment) @_file))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Script(Bin)?|Text(Dir)?)$")
  (#match? @_file "[.](toml)$")
  (#set! injection.language "toml")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (_) @_function
    argument: (string_expression
      (string_fragment) @_file))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Script(Bin)?|Text(Dir)?)$")
  (#match? @_file "[.]([cm]?ts)$")
  (#set! injection.language "typescript")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (_) @_function
    argument: (string_expression
      (string_fragment) @_file))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Script(Bin)?|Text(Dir)?)$")
  (#match? @_file "[.](xml)$")
  (#set! injection.language "xml")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (_) @_function
    argument: (string_expression
      (string_fragment) @_file))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Script(Bin)?|Text(Dir)?)$")
  (#match? @_file "[.](ya?ml)$")
  (#set! injection.language "yaml")
  (#set! injection.combined "parent"))

((apply_expression
  function: (apply_expression
    function: (_) @_function
    argument: (string_expression
      (string_fragment) @_file))
  argument: [
    (string_expression
      (string_fragment) @injection.content)
    (indented_string_expression
      (string_fragment) @injection.content)
  ])
  (#match? @_function "(^|[.])write(Script(Bin)?|Text(Dir)?)$")
  (#match? @_file "ssh_config$")
  (#set! injection.language "ssh_client_config")
  (#set! injection.combined "parent"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(interpolation) @injection.word
