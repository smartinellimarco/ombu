; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Members and parameters
(attrpath
  (identifier) @variable.other.member)

(inherited_attrs
  attr: (identifier) @variable.other.member)

(function_expression
  universal: (identifier) @variable.parameter)

(formal
  name: (identifier) @variable.parameter)

; Functions
(binding
  attrpath: (attrpath
    attr: (identifier) @function
    .)
  expression: (function_expression))

(apply_expression
  function: [
    (variable_expression
      (identifier) @function)
    (select_expression
      attrpath: (attrpath
        attr: (identifier) @function
        .))
  ])

; The functions of nixpkgs that take another function: `map f`, `forEach a f`, `groupBy' a b f`
((apply_expression
  function: [
    (variable_expression
      (identifier) @_higher)
    (select_expression
      attrpath: (attrpath
        attr: (identifier) @_higher
        .))
  ]
  argument: [
    (variable_expression
      (identifier) @function)
    (select_expression
      attrpath: (attrpath
        attr: (identifier) @function
        .))
  ])
  (#any-of? @_higher "all"
    "any" "collect" "compareLists" "composeExtensions" "concatImapStrings" "concatMap" "concatMapAttrs"
    "concatMapStrings" "converge" "count" "crossLists" "extends" "filter" "filterAttrs"
    "filterAttrsRecursive" "filterSource" "findFirst" "findFirstIndex" "findSingle" "fix" "fix'" "flip"
    "fold" "foldAttrs" "foldl" "foldl'" "foldlAttrs" "foldr" "functionArgs" "genList" "groupBy" "groupBy'"
    "ifilter0" "imap0" "imap1" "makeExtensible" "makeOverridable" "makeScope" "makeScopeWithSplicing" "map"
    "mapAttrs" "mapAttrs'" "mapAttrsRecursive" "mapAttrsRecursiveCond" "mapAttrsToList"
    "mapAttrsToListRecursive" "mapAttrsToListRecursiveCond" "mapCartesianProduct" "mapCrossIndex"
    "mapDerivationAttrset" "mapNullable" "mirrorFunctionArgs" "mkAliasAndWrapDefinitions"
    "optionDescriptionPhrase" "partition" "recursiveUpdateUntil" "setFunctionArgs" "sort" "sortOn"
    "splitByAndCompare" "splitStringBy" "stringAsChars" "toposort" "traceValFn" "traceValSeqFn"
    "traceValSeqNFn" "updateName" "zipAttrsWith" "zipListsWith"))

((apply_expression
  function: (apply_expression
    function: [
      (variable_expression
        (identifier) @_higher)
      (select_expression
        attrpath: (attrpath
          attr: (identifier) @_higher
          .))
    ])
  argument: [
    (variable_expression
      (identifier) @function)
    (select_expression
      attrpath: (attrpath
        attr: (identifier) @function
        .))
  ])
  (#any-of? @_higher "addCheck"
    "coercedTo" "composeExtensions" "concatImapStringsSep" "concatMapAttrsStringSep" "concatMapStringsSep"
    "extends" "forEach" "genAttrs" "genAttrs'" "listDfs" "makeExtensibleWithCustomName" "makeScope"
    "makeScopeWithSplicing" "mapAttrsRecursiveCond" "mapAttrsToListRecursiveCond" "mirrorFunctionArgs"
    "mkDerivedConfig" "overrideDerivation" "splitByAndCompare" "zipAttrsWithNames"))

((apply_expression
  function: (apply_expression
    function: (apply_expression
      function: [
        (variable_expression
          (identifier) @_higher)
        (select_expression
          attrpath: (attrpath
            attr: (identifier) @_higher
            .))
      ]))
  argument: [
    (variable_expression
      (identifier) @function)
    (select_expression
      attrpath: (attrpath
        attr: (identifier) @function
        .))
  ])
  (#any-of? @_higher "groupBy'"
    "mkChangedOptionModule" "mkMergedOptionModule" "splitByAndCompare" "traceFnSeqN"))

(binary_expression
  operator: "|>"
  right: [
    (variable_expression
      (identifier) @function)
    (select_expression
      attrpath: (attrpath
        attr: (identifier) @function
        .))
  ])

(binary_expression
  left: [
    (variable_expression
      (identifier) @function)
    (select_expression
      attrpath: (attrpath
        attr: (identifier) @function
        .))
  ]
  operator: "<|")

; Built in
((select_expression
  expression: (variable_expression
    name: (identifier) @_builtins)
  attrpath: (attrpath
    attr: (identifier) @function.builtin))
  (#eq? @_builtins "builtins"))

((variable_expression
  (identifier) @function.builtin)
  (#any-of? @function.builtin "__add"
    "__addDrvOutputDependencies" "__addErrorContext" "__all" "__any" "__appendContext" "__attrNames"
    "__attrValues" "__bitAnd" "__bitOr" "__bitXor" "__catAttrs" "__ceil" "__compareVersions"
    "__concatLists" "__concatMap" "__concatStringsSep" "__convertHash" "__deepSeq" "__div" "__elem"
    "__elemAt" "__fetchurl" "__filter" "__filterSource" "__findFile" "__flakeRefToString" "__floor"
    "__foldl'" "__fromJSON" "__functionArgs" "__genList" "__genericClosure" "__getAttr" "__getContext"
    "__getEnv" "__getFlake" "__groupBy" "__hasAttr" "__hasContext" "__hashFile" "__hashString" "__head"
    "__intersectAttrs" "__isAttrs" "__isBool" "__isFloat" "__isFunction" "__isInt" "__isList" "__isPath"
    "__isString" "__length" "__lessThan" "__listToAttrs" "__mapAttrs" "__match" "__mul" "__parseDrvName"
    "__parseFlakeRef" "__partition" "__path" "__pathExists" "__readDir" "__readFile" "__readFileType"
    "__replaceStrings" "__seq" "__sort" "__split" "__splitVersion" "__storePath" "__stringLength" "__sub"
    "__substring" "__tail" "__toFile" "__toJSON" "__toPath" "__toXML" "__trace" "__traceVerbose"
    "__tryEval" "__typeOf" "__unsafeDiscardOutputDependency" "__unsafeDiscardStringContext"
    "__unsafeGetAttrPos" "__warn" "__zipAttrsWith" "baseNameOf" "break" "derivation" "derivationStrict"
    "dirOf" "fetchGit" "fetchMercurial" "fetchTarball" "fetchTree" "fromTOML" "isNull" "map" "placeholder"
    "removeAttrs" "scopedImport" "toString"))

((variable_expression
  (identifier) @constant.builtin)
  (#any-of? @constant.builtin "__curPos"
    "__currentSystem" "__currentTime" "__langVersion" "__nixPath" "__nixVersion" "__storeDir" "builtins"
    "null"))

((variable_expression
  (identifier) @constant.builtin.boolean)
  (#any-of? @constant.builtin.boolean "false" "true"))

((variable_expression
  (identifier) @keyword.control.import)
  (#eq? @keyword.control.import "import"))

((variable_expression
  (identifier) @keyword.control.exception)
  (#any-of? @keyword.control.exception "abort" "throw"))

; Literals
[
  (string_expression)
  (indented_string_expression)
] @string

[
  (dollar_escape)
  (escape_sequence)
] @constant.character.escape

[
  (hpath_expression)
  (path_expression)
  (spath_expression)
] @string.special.path

(uri_expression) @string.special.url

(integer_expression) @constant.numeric.integer

(float_expression) @constant.numeric.float

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

(doc_comment) @comment.block.documentation

; Keywords
[
  "in"
  "let"
  "with"
] @keyword

"rec" @keyword.storage.modifier

"or" @keyword.operator

[
  "else"
  "if"
  "then"
] @keyword.control.conditional

"assert" @keyword.control.exception

"inherit" @keyword.control.import

; Signs
[
  "!"
  "!="
  "&&"
  "*"
  "+"
  "++"
  "-"
  "->"
  "/"
  "//"
  "<"
  "<="
  "<|"
  "="
  "=="
  ">"
  ">="
  "?"
  "@"
  "|>"
  "||"
  (ellipses)
] @operator

[
  ","
  "."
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

(interpolation
  [
    "${"
    "}"
  ] @punctuation.special)
