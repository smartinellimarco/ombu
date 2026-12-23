(sym_lit) @variable

; `*out*`, `%1`
((sym_lit) @variable.builtin
  (#match? @variable.builtin "^(\\*.+\\*|\\*[123e]|%([0-9]+|&)?)$"))

((sym_lit) @operator
  (#any-of? @operator "&"))

; Types and modules
((sym_lit
  name: (sym_name) @_name) @type
  (#match? @_name "^([a-z]+\\.)*[A-Z]\\w*\\.?$"))

(sym_lit
  namespace: (sym_ns) @namespace)

(meta_lit
  value: (sym_lit) @type)

(tagged_or_ctor_lit
  marker: "#" @function.macro
  tag: (sym_lit) @function.macro)

; Literals
(kwd_lit) @string.special.symbol

(str_lit) @string

(regex_lit) @string.regexp

(char_lit) @constant.character

(num_lit) @constant.numeric

(bool_lit) @constant.builtin.boolean

(nil_lit) @constant.builtin

(comment) @comment.line

(dis_expr) @comment.block

; Functions
(list_lit
  .
  (sym_lit
    name: (sym_name) @function))

(anon_fn_lit
  .
  (sym_lit
    name: (sym_name) @function))

((list_lit
  .
  (sym_lit) @function.method)
  (#match? @function.method "^\\.[^-.]"))

((list_lit
  .
  (sym_lit) @constructor)
  (#match? @constructor "\\w\\.$"))

((sym_lit) @variable.other.member
  (#match? @variable.other.member "^\\.-"))

(list_lit
  .
  (sym_lit) @function.builtin
  (#match? @function.builtin "^(clojure\\.core/)?(\\*|\\*'|\\+|\\+'|\\-|\\-'|\\->ArrayChunk|\\->Eduction|\\->Vec|\\->VecNode|\\->VecSeq|\\-cache\\-protocol\\-fn|\\-reset\\-methods|/|<|<=|=|==|>|>=|PrintWriter\\-on|StackTraceElement\\->vec|Throwable\\->map|accessor|aclone|add\\-classpath|add\\-tap|add\\-watch|agent|agent\\-error|agent\\-errors|aget|alength|alias|all\\-ns|alter|alter\\-meta!|alter\\-var\\-root|ancestors|any\\?|apply|array\\-map|aset|aset\\-boolean|aset\\-byte|aset\\-char|aset\\-double|aset\\-float|aset\\-int|aset\\-long|aset\\-short|assoc|assoc!|assoc\\-in|associative\\?|atom|await|await\\-for|await1|bases|bean|bigdec|bigint|biginteger|bit\\-and|bit\\-and\\-not|bit\\-clear|bit\\-flip|bit\\-not|bit\\-or|bit\\-set|bit\\-shift\\-left|bit\\-shift\\-right|bit\\-test|bit\\-xor|boolean|boolean\\-array|boolean\\?|booleans|bound\\-fn\\*|bound\\?|bounded\\-count|butlast|byte|byte\\-array|bytes|bytes\\?|cast|cat|char|char\\-array|char\\-escape\\-string|char\\-name\\-string|char\\?|chars|chunk|chunk\\-append|chunk\\-buffer|chunk\\-cons|chunk\\-first|chunk\\-next|chunk\\-rest|chunked\\-seq\\?|class|class\\?|clear\\-agent\\-errors|clojure\\-version|coll\\?|commute|comp|comparator|compare|compare\\-and\\-set!|compile|complement|completing|concat|conj|conj!|cons|constantly|construct\\-proxy|contains\\?|count|counted\\?|create\\-ns|create\\-struct|cycle|dec|dec'|decimal\\?|dedupe|default\\-data\\-readers|delay\\?|deliver|denominator|deref|derive|descendants|destructure|disj|disj!|dissoc|dissoc!|distinct|distinct\\?|doall|dorun|double|double\\-array|double\\?|doubles|drop|drop\\-last|drop\\-while|eduction|empty|empty\\?|ensure|ensure\\-reduced|enumeration\\-seq|error\\-handler|error\\-mode|eval|even\\?|every\\-pred|every\\?|ex\\-cause|ex\\-data|ex\\-info|ex\\-message|extend|extenders|extends\\?|false\\?|ffirst|file\\-seq|filter|filterv|find|find\\-keyword|find\\-ns|find\\-protocol\\-impl|find\\-protocol\\-method|find\\-var|first|flatten|float|float\\-array|float\\?|floats|flush|fn\\?|fnext|fnil|force|format|frequencies|future\\-call|future\\-cancel|future\\-cancelled\\?|future\\-done\\?|future\\?|gensym|get|get\\-in|get\\-method|get\\-proxy\\-class|get\\-thread\\-bindings|get\\-validator|group\\-by|halt\\-when|hash|hash\\-combine|hash\\-map|hash\\-ordered\\-coll|hash\\-set|hash\\-unordered\\-coll|ident\\?|identical\\?|identity|ifn\\?|in\\-ns|inc|inc'|indexed\\?|init\\-proxy|inst\\-ms|inst\\-ms\\*|inst\\?|instance\\?|int|int\\-array|int\\?|integer\\?|interleave|intern|interpose|into|into\\-array|ints|isa\\?|iterate|iterator\\-seq|juxt|keep|keep\\-indexed|key|keys|keyword|keyword\\?|last|line\\-seq|list|list\\*|list\\?|load|load\\-file|load\\-reader|load\\-string|loaded\\-libs|long|long\\-array|longs|macroexpand|macroexpand\\-1|make\\-array|make\\-hierarchy|map|map\\-entry\\?|map\\-indexed|map\\?|mapcat|mapv|max|max\\-key|memoize|merge|merge\\-with|meta|method\\-sig|methods|min|min\\-key|mix\\-collection\\-hash|mod|munge|name|namespace|namespace\\-munge|nat\\-int\\?|neg\\-int\\?|neg\\?|newline|next|nfirst|nil\\?|nnext|not|not\\-any\\?|not\\-empty|not\\-every\\?|not=|ns\\-aliases|ns\\-imports|ns\\-interns|ns\\-map|ns\\-name|ns\\-publics|ns\\-refers|ns\\-resolve|ns\\-unalias|ns\\-unmap|nth|nthnext|nthrest|num|number\\?|numerator|object\\-array|odd\\?|parents|partial|partition|partition\\-all|partition\\-by|pcalls|peek|persistent!|pmap|pop|pop!|pop\\-thread\\-bindings|pos\\-int\\?|pos\\?|pr|pr\\-str|prefer\\-method|prefers|primitives\\-classnames|print|print\\-ctor|print\\-dup|print\\-method|print\\-simple|print\\-str|printf|println|println\\-str|prn|prn\\-str|promise|proxy\\-call\\-with\\-super|proxy\\-mappings|proxy\\-name|push\\-thread\\-bindings|qualified\\-ident\\?|qualified\\-keyword\\?|qualified\\-symbol\\?|quot|rand|rand\\-int|rand\\-nth|random\\-sample|range|ratio\\?|rational\\?|rationalize|re\\-find|re\\-groups|re\\-matcher|re\\-matches|re\\-pattern|re\\-seq|read|read+string|read\\-line|read\\-string|reader\\-conditional|reader\\-conditional\\?|realized\\?|record\\?|reduce|reduce\\-kv|reduced|reduced\\?|reductions|ref|ref\\-history\\-count|ref\\-max\\-history|ref\\-min\\-history|ref\\-set|refer|release\\-pending\\-sends|rem|remove|remove\\-all\\-methods|remove\\-method|remove\\-ns|remove\\-tap|remove\\-watch|repeat|repeatedly|replace|replicate|require|requiring\\-resolve|reset!|reset\\-meta!|reset\\-vals!|resolve|rest|restart\\-agent|resultset\\-seq|reverse|reversible\\?|rseq|rsubseq|run!|satisfies\\?|second|select\\-keys|send|send\\-off|send\\-via|seq|seq\\?|seqable\\?|seque|sequence|sequential\\?|set|set\\-agent\\-send\\-executor!|set\\-agent\\-send\\-off\\-executor!|set\\-error\\-handler!|set\\-error\\-mode!|set\\-validator!|set\\?|short|short\\-array|shorts|shuffle|shutdown\\-agents|simple\\-ident\\?|simple\\-keyword\\?|simple\\-symbol\\?|slurp|some|some\\-fn|some\\?|sort|sort\\-by|sorted\\-map|sorted\\-map\\-by|sorted\\-set|sorted\\-set\\-by|sorted\\?|special\\-symbol\\?|spit|split\\-at|split\\-with|str|string\\?|struct|struct\\-map|subs|subseq|subvec|supers|swap!|swap\\-vals!|symbol|symbol\\?|tagged\\-literal|tagged\\-literal\\?|take|take\\-last|take\\-nth|take\\-while|tap>|test|the\\-ns|thread\\-bound\\?|to\\-array|to\\-array\\-2d|trampoline|transduce|transient|tree\\-seq|true\\?|type|unchecked\\-add|unchecked\\-add\\-int|unchecked\\-byte|unchecked\\-char|unchecked\\-dec|unchecked\\-dec\\-int|unchecked\\-divide\\-int|unchecked\\-double|unchecked\\-float|unchecked\\-inc|unchecked\\-inc\\-int|unchecked\\-int|unchecked\\-long|unchecked\\-multiply|unchecked\\-multiply\\-int|unchecked\\-negate|unchecked\\-negate\\-int|unchecked\\-remainder\\-int|unchecked\\-short|unchecked\\-subtract|unchecked\\-subtract\\-int|underive|unquote|unquote\\-splicing|unreduced|unsigned\\-bit\\-shift\\-right|update|update\\-in|update\\-proxy|uri\\?|use|uuid\\?|val|vals|var\\-get|var\\-set|var\\?|vary\\-meta|vec|vector|vector\\-of|vector\\?|volatile!|volatile\\?|vreset!|with\\-bindings\\*|with\\-meta|with\\-redefs\\-fn|xml\\-seq|zero\\?|zipmap)$"))

(anon_fn_lit
  .
  (sym_lit) @function.builtin
  (#match? @function.builtin "^(\\*|\\*'|\\+|\\+'|\\-|\\-'|\\->ArrayChunk|\\->Eduction|\\->Vec|\\->VecNode|\\->VecSeq|\\-cache\\-protocol\\-fn|\\-reset\\-methods|/|<|<=|=|==|>|>=|PrintWriter\\-on|StackTraceElement\\->vec|Throwable\\->map|accessor|aclone|add\\-classpath|add\\-tap|add\\-watch|agent|agent\\-error|agent\\-errors|aget|alength|alias|all\\-ns|alter|alter\\-meta!|alter\\-var\\-root|ancestors|any\\?|apply|array\\-map|aset|aset\\-boolean|aset\\-byte|aset\\-char|aset\\-double|aset\\-float|aset\\-int|aset\\-long|aset\\-short|assoc|assoc!|assoc\\-in|associative\\?|atom|await|await\\-for|await1|bases|bean|bigdec|bigint|biginteger|bit\\-and|bit\\-and\\-not|bit\\-clear|bit\\-flip|bit\\-not|bit\\-or|bit\\-set|bit\\-shift\\-left|bit\\-shift\\-right|bit\\-test|bit\\-xor|boolean|boolean\\-array|boolean\\?|booleans|bound\\-fn\\*|bound\\?|bounded\\-count|butlast|byte|byte\\-array|bytes|bytes\\?|cast|cat|char|char\\-array|char\\-escape\\-string|char\\-name\\-string|char\\?|chars|chunk|chunk\\-append|chunk\\-buffer|chunk\\-cons|chunk\\-first|chunk\\-next|chunk\\-rest|chunked\\-seq\\?|class|class\\?|clear\\-agent\\-errors|clojure\\-version|coll\\?|commute|comp|comparator|compare|compare\\-and\\-set!|compile|complement|completing|concat|conj|conj!|cons|constantly|construct\\-proxy|contains\\?|count|counted\\?|create\\-ns|create\\-struct|cycle|dec|dec'|decimal\\?|dedupe|default\\-data\\-readers|delay\\?|deliver|denominator|deref|derive|descendants|destructure|disj|disj!|dissoc|dissoc!|distinct|distinct\\?|doall|dorun|double|double\\-array|double\\?|doubles|drop|drop\\-last|drop\\-while|eduction|empty|empty\\?|ensure|ensure\\-reduced|enumeration\\-seq|error\\-handler|error\\-mode|eval|even\\?|every\\-pred|every\\?|ex\\-cause|ex\\-data|ex\\-info|ex\\-message|extend|extenders|extends\\?|false\\?|ffirst|file\\-seq|filter|filterv|find|find\\-keyword|find\\-ns|find\\-protocol\\-impl|find\\-protocol\\-method|find\\-var|first|flatten|float|float\\-array|float\\?|floats|flush|fn\\?|fnext|fnil|force|format|frequencies|future\\-call|future\\-cancel|future\\-cancelled\\?|future\\-done\\?|future\\?|gensym|get|get\\-in|get\\-method|get\\-proxy\\-class|get\\-thread\\-bindings|get\\-validator|group\\-by|halt\\-when|hash|hash\\-combine|hash\\-map|hash\\-ordered\\-coll|hash\\-set|hash\\-unordered\\-coll|ident\\?|identical\\?|identity|ifn\\?|in\\-ns|inc|inc'|indexed\\?|init\\-proxy|inst\\-ms|inst\\-ms\\*|inst\\?|instance\\?|int|int\\-array|int\\?|integer\\?|interleave|intern|interpose|into|into\\-array|ints|isa\\?|iterate|iterator\\-seq|juxt|keep|keep\\-indexed|key|keys|keyword|keyword\\?|last|line\\-seq|list|list\\*|list\\?|load|load\\-file|load\\-reader|load\\-string|loaded\\-libs|long|long\\-array|longs|macroexpand|macroexpand\\-1|make\\-array|make\\-hierarchy|map|map\\-entry\\?|map\\-indexed|map\\?|mapcat|mapv|max|max\\-key|memoize|merge|merge\\-with|meta|method\\-sig|methods|min|min\\-key|mix\\-collection\\-hash|mod|munge|name|namespace|namespace\\-munge|nat\\-int\\?|neg\\-int\\?|neg\\?|newline|next|nfirst|nil\\?|nnext|not|not\\-any\\?|not\\-empty|not\\-every\\?|not=|ns\\-aliases|ns\\-imports|ns\\-interns|ns\\-map|ns\\-name|ns\\-publics|ns\\-refers|ns\\-resolve|ns\\-unalias|ns\\-unmap|nth|nthnext|nthrest|num|number\\?|numerator|object\\-array|odd\\?|parents|partial|partition|partition\\-all|partition\\-by|pcalls|peek|persistent!|pmap|pop|pop!|pop\\-thread\\-bindings|pos\\-int\\?|pos\\?|pr|pr\\-str|prefer\\-method|prefers|primitives\\-classnames|print|print\\-ctor|print\\-dup|print\\-method|print\\-simple|print\\-str|printf|println|println\\-str|prn|prn\\-str|promise|proxy\\-call\\-with\\-super|proxy\\-mappings|proxy\\-name|push\\-thread\\-bindings|qualified\\-ident\\?|qualified\\-keyword\\?|qualified\\-symbol\\?|quot|rand|rand\\-int|rand\\-nth|random\\-sample|range|ratio\\?|rational\\?|rationalize|re\\-find|re\\-groups|re\\-matcher|re\\-matches|re\\-pattern|re\\-seq|read|read+string|read\\-line|read\\-string|reader\\-conditional|reader\\-conditional\\?|realized\\?|record\\?|reduce|reduce\\-kv|reduced|reduced\\?|reductions|ref|ref\\-history\\-count|ref\\-max\\-history|ref\\-min\\-history|ref\\-set|refer|release\\-pending\\-sends|rem|remove|remove\\-all\\-methods|remove\\-method|remove\\-ns|remove\\-tap|remove\\-watch|repeat|repeatedly|replace|replicate|require|requiring\\-resolve|reset!|reset\\-meta!|reset\\-vals!|resolve|rest|restart\\-agent|resultset\\-seq|reverse|reversible\\?|rseq|rsubseq|run!|satisfies\\?|second|select\\-keys|send|send\\-off|send\\-via|seq|seq\\?|seqable\\?|seque|sequence|sequential\\?|set|set\\-agent\\-send\\-executor!|set\\-agent\\-send\\-off\\-executor!|set\\-error\\-handler!|set\\-error\\-mode!|set\\-validator!|set\\?|short|short\\-array|shorts|shuffle|shutdown\\-agents|simple\\-ident\\?|simple\\-keyword\\?|simple\\-symbol\\?|slurp|some|some\\-fn|some\\?|sort|sort\\-by|sorted\\-map|sorted\\-map\\-by|sorted\\-set|sorted\\-set\\-by|sorted\\?|special\\-symbol\\?|spit|split\\-at|split\\-with|str|string\\?|struct|struct\\-map|subs|subseq|subvec|supers|swap!|swap\\-vals!|symbol|symbol\\?|tagged\\-literal|tagged\\-literal\\?|take|take\\-last|take\\-nth|take\\-while|tap>|test|the\\-ns|thread\\-bound\\?|to\\-array|to\\-array\\-2d|trampoline|transduce|transient|tree\\-seq|true\\?|type|unchecked\\-add|unchecked\\-add\\-int|unchecked\\-byte|unchecked\\-char|unchecked\\-dec|unchecked\\-dec\\-int|unchecked\\-divide\\-int|unchecked\\-double|unchecked\\-float|unchecked\\-inc|unchecked\\-inc\\-int|unchecked\\-int|unchecked\\-long|unchecked\\-multiply|unchecked\\-multiply\\-int|unchecked\\-negate|unchecked\\-negate\\-int|unchecked\\-remainder\\-int|unchecked\\-short|unchecked\\-subtract|unchecked\\-subtract\\-int|underive|unquote|unquote\\-splicing|unreduced|unsigned\\-bit\\-shift\\-right|update|update\\-in|update\\-proxy|uri\\?|use|uuid\\?|val|vals|var\\-get|var\\-set|var\\?|vary\\-meta|vec|vector|vector\\-of|vector\\?|volatile!|volatile\\?|vreset!|with\\-bindings\\*|with\\-meta|with\\-redefs\\-fn|xml\\-seq|zero\\?|zipmap)$"))

(list_lit
  .
  (sym_lit) @operator
  (#match? @operator "^(clojure\\.core/)?(\\*|\\*'|\\+|\\+'|-|-'|/|<|<=|=|==|>|>=)$"))

(anon_fn_lit
  .
  (sym_lit) @operator
  (#match? @operator "^(\\*|\\*'|\\+|\\+'|-|-'|/|<|<=|=|==|>|>=)$"))

(list_lit
  .
  (sym_lit) @keyword.operator
  (#match? @keyword.operator "^(clojure\\.core/)?(and|not|not=|or)$"))

(anon_fn_lit
  .
  (sym_lit) @keyword.operator
  (#match? @keyword.operator "^(and|not|not=|or)$"))

(list_lit
  .
  (sym_lit) @function.macro
  (#match? @function.macro "^(clojure\\.core/)?(\\.|\\.\\.|->|->>|amap|areduce|as->|assert|binding|bound-fn|comment|cond->|cond->>|delay|doto|dosync|future|gen-class|gen-interface|io!|lazy-cat|lazy-seq|locking|memfn|monitor-enter|monitor-exit|proxy|proxy-super|pvalues|reify|set!|some->|some->>|sync|time|var|vswap!|with-bindings|with-in-str|with-loading-context|with-local-vars|with-open|with-out-str|with-precision|with-redefs|extend-protocol|extend-type)$"
))

(anon_fn_lit
  .
  (sym_lit) @function.macro
  (#match? @function.macro "^(\\.|\\.\\.|->|->>|amap|areduce|as->|assert|binding|bound-fn|comment|cond->|cond->>|delay|doto|dosync|future|gen-class|gen-interface|io!|lazy-cat|lazy-seq|locking|memfn|monitor-enter|monitor-exit|proxy|proxy-super|pvalues|reify|set!|some->|some->>|sync|time|var|vswap!|with-bindings|with-in-str|with-loading-context|with-local-vars|with-open|with-out-str|with-precision|with-redefs|extend-protocol|extend-type)$"
))

(list_lit
  .
  (sym_lit) @keyword
  (#match? @keyword "^(clojure\\.core/)?(do|let|letfn|quote|unquote|unquote-splicing)$"))

(anon_fn_lit
  .
  (sym_lit) @keyword
  (#match? @keyword "^(do|let|letfn|quote|unquote|unquote-splicing)$"))

(list_lit
  .
  (sym_lit) @keyword.function
  (#match? @keyword.function "^(clojure\\.core/)?(fn|fn\\*|defn|defn-|defmacro|defmethod|defmulti|definline|deftest)$"
))

(anon_fn_lit
  .
  (sym_lit) @keyword.function
  (#match? @keyword.function "^(fn|fn\\*|defn|defn-|defmacro|defmethod|defmulti|definline|deftest)$"))

(list_lit
  .
  (sym_lit) @keyword.storage.type
  (#match? @keyword.storage.type "^(clojure\\.core/)?(declare|def|defonce|defprotocol|defrecord|defstruct|deftype|definterface)$"
))

(anon_fn_lit
  .
  (sym_lit) @keyword.storage.type
  (#match? @keyword.storage.type "^(declare|def|defonce|defprotocol|defrecord|defstruct|deftype|definterface)$"
))

(list_lit
  .
  (sym_lit) @keyword.control.conditional
  (#match? @keyword.control.conditional "^(clojure\\.core/)?(case|cond|condp|if|if-let|if-not|if-some|when|when-first|when-let|when-not|when-some)$"
))

(anon_fn_lit
  .
  (sym_lit) @keyword.control.conditional
  (#match? @keyword.control.conditional "^(case|cond|condp|if|if-let|if-not|if-some|when|when-first|when-let|when-not|when-some)$"
))

(list_lit
  .
  (sym_lit) @keyword.control.repeat
  (#match? @keyword.control.repeat "^(clojure\\.core/)?(doseq|dotimes|for|loop|recur|while)$"))

(anon_fn_lit
  .
  (sym_lit) @keyword.control.repeat
  (#match? @keyword.control.repeat "^(doseq|dotimes|for|loop|recur|while)$"))

(list_lit
  .
  (sym_lit) @keyword.control.exception
  (#match? @keyword.control.exception "^(clojure\\.core/)?(catch|finally|throw|try)$"))

(anon_fn_lit
  .
  (sym_lit) @keyword.control.exception
  (#match? @keyword.control.exception "^(catch|finally|throw|try)$"))

(list_lit
  .
  (sym_lit) @keyword.control.import
  (#match? @keyword.control.import "^(clojure\\.core/)?(import|ns|refer-clojure|require|use)$"))

(anon_fn_lit
  .
  (sym_lit) @keyword.control.import
  (#match? @keyword.control.import "^(import|ns|refer-clojure|require|use)$"))

; What is defined
((list_lit
  .
  (sym_lit) @_def
  .
  (sym_lit) @function)
  (#match? @_def "^(definline|defmacro|defmethod|defmulti|defn|defn-|deftest)$"))

((list_lit
  .
  (sym_lit) @_def
  .
  (sym_lit) @variable)
  (#match? @_def "^(declare|def|defonce)$"))

((list_lit
  .
  (sym_lit) @_def
  .
  (sym_lit) @type)
  (#match? @_def "^(definterface|defprotocol|defrecord|defstruct|deftype)$"))

((list_lit
  .
  (sym_lit) @_ns
  .
  (sym_lit) @namespace)
  (#eq? @_ns "ns"))

((vec_lit
  .
  (sym_lit) @namespace
  .
  (kwd_lit) @_option)
  (#any-of? @_option ":as" ":as-alias" ":refer"))

; `Math/PI`, `(Math/abs x)`
((sym_lit
  namespace: (sym_ns) @type
  name: (sym_name) @variable.other.member)
  (#match? @type "^([a-z]+\\.)*[A-Z]\\w*$"))

((list_lit
  .
  (sym_lit
    namespace: (sym_ns) @type
    name: (sym_name) @function.method))
  (#match? @type "^([a-z]+\\.)*[A-Z]\\w*$"))

((list_lit
  .
  (sym_lit) @_def
  (vec_lit
    (sym_lit) @variable.parameter))
  (#match? @_def "^(defmacro|defmethod|defn|defn-|fn)$"))

((list_lit
  .
  (sym_lit) @_def
  (list_lit
    .
    (vec_lit
      (sym_lit) @variable.parameter)))
  (#match? @_def "^(defmacro|defn|defn-|fn)$"))

((sym_lit) @operator
  (#eq? @operator "&"))

; Signs
[
  "##"
  "#'"
  "'"
  "@"
  "`"
  "~"
  "~@"
] @operator

[
  "#"
  "#="
  "#?"
  "#?@"
  "#^"
  "^"
  (auto_res_mark)
] @punctuation.special

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(anon_fn_lit
  "#" @punctuation.bracket)

(set_lit
  "#" @punctuation.bracket)

(regex_lit
  "#" @string.regexp)
