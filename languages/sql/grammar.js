// SQL has a standard and dozens of dialects, so this isn't the grammar of any of them. A statement is a
// list of clauses, a clause is a list of terms, and a term is what is between two commas: names, values
// and words, one after the other. What a dialect adds is a word more in a term.
//
// The words that open a clause or a block are tokens. Any other is a name, and the queries say which
// names are words of the language where they are.

const ANY_CASE = letter => (/[a-z]/.test(letter) ? `[${letter}${letter.toUpperCase()}]` : letter);

const pattern = text => text.split("").map(ANY_CASE).join("").replace(/ /g, "\\s+");

const word = text => alias(new RegExp(pattern(text)), text);

// Words that go together: the first one alone is another thing
const words = text => alias(token(prec(1, new RegExp(pattern(text)))), text);

// Words that open nothing are all one token
const any_of = names => new RegExp(names.map(pattern).join("|"));

const same_line = text => alias(token(prec(1, new RegExp(pattern(text).replace(/\\s\+/g, "[ \\t]+")))), text);

const list = rule => seq(rule, repeat(seq(",", rule)), optional(","));

const JOIN = token(
  prec(
    1,
    new RegExp(
      `((${["natural", "left", "right", "full", "inner", "outer", "cross", "semi", "anti", "asof", "any", "all", "global", "positional", "hash", "loop", "merge", "straight_"]
        .map(pattern)
        .join("|")})\\s+)*${pattern("join")}|${pattern("straight_join")}|${pattern("cross apply")}|${pattern("outer apply")}`,
    ),
  ),
);

// Each list of words is a token, and tree-sitter only knows a word from a name if a single token has it:
// what is in two places goes by itself, in the ones of `EACH`.
const CONSTRAINTS = ["check", "constraint", "exclude", "unique"];

const COMMANDS = [
  "break", "call", "close", "continue", "describe", "exec", "exit", "open", "perform", "print", "raise",
  "raiserror", "show", "throw",
];

const EXPRESSIONS = [
  "and", "any", "array", "asc", "between", "collate", "default", "escape", "exists", "ilike", "in", "over", "some",
];

const KINDS = [
  "aggregate", "collation", "conversion", "database", "domain", "extension", "language", "login", "macro", "policy",
  "publication", "role", "rule", "schema", "sequence", "server", "statistics", "subscription", "synonym",
  "tablespace", "type", "user",
];

const EACH = {
  commands: ["declare", "desc", "do", "execute", "return", "truncate", "use"],
  expressions: ["all", "as", "desc", "distinct", "is", "like", "not", "or", "output", "with"],
  // In a definition the words of a clause open nothing: `ON DELETE SET NULL`
  definitions: [
    "copy", "delete", "do", "execute", "fetch", "for", "from", "insert", "into", "limit", "merge", "offset", "on",
    "only", "replace", "return", "returning", "select", "set", "truncate", "update", "use", "using",
    "values", "when", "where",
  ],
  routines: ["event", "function", "package", "proc", "procedure", "trigger"],
  tables: ["index", "table", "view"],
};

module.exports = grammar({
  name: "sql",

  externals: $ => [
    $._end_of_query,
    $._end_of_definition,
    $.string,
    $._dollar_start,
    $.dollar_content,
    $._dollar_end,
    $.copy_data,
    $._recovering,
    $._end_of_text,
  ],

  word: $ => $.identifier,

  extras: $ => [/[\s\uFEFF]/, $.comment, $.meta_command, $.template_statement],

  conflicts: $ => [
    [$._insert_alone, $._open_clause],
    [$._insert_alone, $._inner_clause],
    [$.column_definitions, $._arguments],
    [$.column_definitions, $.group],
    [$.routine, $._word_of_term], [$.parameter, $.term], [$.parameters, $.group], [$.declaration, $._name], [$._routine_body, $._item], [$.column_definition, $._name], [$.constraint, $._word_of_term], [$.loop_statement, $.while_statement], [$._terms, $.when_branch], [$.declarations], [$.create_routine, $._word_of_term], [$.create_view, $._word_of_term], [$.create_table, $._word_of_term], [$.when_clause], [$.declaration, $._word_of_term], [$._command_word, $.while_statement], [$.if_statement], [$.drop_statement, $._name], [$.alter_statement, $._name], [$.returning_clause, $._word_of_term], [$.insert_clause, $._name], [$.replace_clause, $._name], [$._begin, $.block], [$._command_word, $._word_of_term], [$._command_word, $.block], [$.with_clause, $._word_of_term], [$.batch_end], ],

  rules: {
    source_file: $ => optional($._statements),

    // `#` starts a comment in MySQL and a name in Transact-SQL
    comment: $ => token(choice(/--[^\n]*/, /#([ \t!][^\n]*)?/, seq("/*", /[^*]*\*+([^/*][^*]*\*+)*/, "/"))),

    // Of psql, `\set a b`, and of sqlcmd, `:setvar a b`
    meta_command: $ =>
      token(choice(/\\[A-Za-z!?.;][^\n]*/, /:(setvar|connect|on error|out|r)[ \t]+["$.\w][^\n]*/)),

    // Of Jinja, as in dbt
    template_statement: $ => token(choice(/\{%([^%]|%[^}])*%\}/, /\{#([^#]|#[^}])*#\}/)),

    template: $ => /\{\{([^}]|\}[^}])*\}\}/,

    // Statements

    // All of them end in the same: a `;`, or what the scanner finds to be the end where there is none
    _statements: $ => repeat1(choice(";", $.batch_end, alias($._copy_with_rows, $.copy_statement), $._ended_statement)),

    _ended_statement: $ =>
      choice(
        seq(alias($._begin, $.transaction), choice(";", $._end_of_text)),
        seq(alias($._insert_alone, $.query), choice(";", $._end_of_text)),
        seq($._query_statement, choice(";", $._end_of_query)),
        seq($._definition_statement, choice(";", $._end_of_definition)),
      ),

    // `GO` of Transact-SQL and `/` of Oracle
    batch_end: $ => choice(seq(word("go"), optional($.number)), "/"),

    _query_statement: $ =>
      choice(
        $.query,
        $.command,
        $.block,
        $.transaction,
        $.if_statement,
        $.case_statement,
        $.loop_statement,
        $.while_statement,
        $.repeat_statement,
        $.for_statement,
      ),

    _definition_statement: $ =>
      choice(
        $.create_table,
        $.create_view,
        $.create_index,
        $.create_routine,
        $.create_statement,
        $.alter_statement,
        $.drop_statement,
        $.copy_statement,
        $.utility_statement,
      ),

    // Queries

    query: $ =>
      prec.right(
        seq(
          optional(seq(choice($._open_clause, alias($.replace_clause, $.insert_clause)), repeat(choice($._open_clause, $._inner_clause)))),
          $._first_clause,
          repeat(choice($._open_clause, $._clause, $._inner_clause)),
        ),
      ),

    // What a program puts in goes below: sql`INSERT INTO a ${rows}`
    // `INSERT INTO a (b) SETTINGS c = 1, d = 2 FORMAT CSV`
    _insert_alone: $ => seq($.insert_clause, optional($._terms), repeat($._inner_clause)),

    // Below these another clause has to come
    _open_clause: $ => choice($.with_clause, $.explain_clause, $.insert_clause, $.update_clause, $.set_operation),

    _first_clause: $ =>
      choice(
        alias($.operation_with_group, $.set_operation),
        $.delete_clause,
        $.from_clause,
        $.group_clause,
        $.having_clause,
        $.join_clause,
        $.limit_clause,
        $.merge_clause,
        $.order_clause,
        $.select_clause,
        $.set_clause,
        $.values_clause,
        $.where_clause,
      ),

    _clause: $ => $._first_clause,

    // These open no statement
    _inner_clause: $ =>
      choice(
        $.conflict_clause,
        $.for_clause,
        $.into_clause,
        $.on_clause,
        $.partition_clause,
        $.qualify_clause,
        $.returning_clause,
        $.using_clause,
        $.when_clause,
        $.window_clause,
      ),

    // `WITH` is a word of a term too, as in `CREATE USER a WITH PASSWORD`
    with_clause: $ => prec.dynamic(1, seq(word("with"), optional(word("recursive")), list($.common_table))),

    common_table: $ =>
      seq(
        field("name", $._name),
        optional(field("columns", $.group)),
        word("as"),
        optional(seq(optional(word("not")), word("materialized"))),
        field("query", $.group),
      ),

    explain_clause: $ => seq(word("explain"), repeat(choice($._identifier, $.group, $.operator, $.string))),

    // `REPLACE` is a function too, so it's this one only where a statement starts
    replace_clause: $ => prec.right(seq(word("replace"), repeat($._identifier), optional(word("into")), $._target)),

    insert_clause: $ =>
      prec.right(
        seq(
          word("insert"),
          repeat(choice($._identifier, word("or"), word("replace"))),
          optional(seq(word("into"), optional(word("table")))),
          optional($._target),
        ),
      ),

    _target: $ =>
      prec.right(
        choice(
          seq(
            field("table", $._object),
            optional(seq(optional(word("as")), field("alias", $._identifier))),
            optional($._target_columns),
            optional(seq(word("partition"), $.group)),
          ),
          $._target_columns,
        ),
      ),

    _target_columns: $ => field("columns", choice($.group, alias($._arguments, $.group))),

    update_clause: $ => prec.right(seq(word("update"), optional($._terms))),

    set_operation: $ => $._operation,

    // `UNION (SELECT a)`, and `* EXCEPT (a)`
    operation_with_group: $ => prec.right(seq($._operation, list($.group))),

    _operation: $ =>
      seq(
        choice(word("union"), word("except"), word("intersect"), word("minus")),
        optional(choice(word("all"), word("distinct"))),
        optional(words("by name")),
      ),

    delete_clause: $ => prec.right(seq(word("delete"), optional($._terms))),

    from_clause: $ => seq(word("from"), $._terms),

    group_clause: $ => seq(words("group by"), $._terms),

    having_clause: $ => seq(word("having"), $._terms),

    join_clause: $ =>
      prec.right(seq(alias(JOIN, "join"), $._terms, optional(choice($.on_clause, $.using_clause)))),

    limit_clause: $ => seq(choice(word("limit"), word("offset"), word("fetch")), $._terms),

    merge_clause: $ => seq(word("merge"), optional(word("into")), $._terms),

    order_clause: $ =>
      seq(choice(words("order by"), words("sort by"), words("cluster by"), words("distribute by")), $._terms),

    select_clause: $ => prec.right(seq(word("select"), optional($._terms))),

    set_clause: $ => prec.right(seq(word("set"), optional($._terms))),

    values_clause: $ => choice(seq(word("values"), $._terms), words("default values")),

    where_clause: $ => seq(choice(word("where"), word("prewhere")), $._terms),

    conflict_clause: $ =>
      seq(
        choice(words("on conflict"), words("on duplicate key")),
        optional($.term),
        optional(word("where")),
        choice(seq(word("do"), choice(word("nothing"), $.update_clause)), $.update_clause),
      ),

    for_clause: $ => prec.right(seq(word("for"), optional(word("update")), optional($._terms))),

    into_clause: $ => seq(word("into"), $._terms),

    on_clause: $ => prec.right(seq(word("on"), optional($._terms))),

    partition_clause: $ => seq(words("partition by"), $._terms),

    qualify_clause: $ => seq(word("qualify"), $._terms),

    returning_clause: $ => prec.dynamic(1, seq(choice(word("returning"), word("output")), $._terms)),

    using_clause: $ => seq(word("using"), $._terms),

    // Of a `MERGE`
    when_clause: $ => seq(word("when"), $.term, word("then"), optional($._terms)),

    window_clause: $ => seq(word("window"), $._terms),

    // What starts with no word of a clause: a call, an assignment, what a dialect adds
    command: $ =>
      prec.right(seq(choice(seq(field("word", $._command_word), optional($._terms)), $._terms), repeat(choice($._open_clause, $._clause, $._inner_clause)))),

    _command_word: $ =>
      choice(alias($._command_name, $.keyword), words("return query"), ...EACH.commands.map(word)),

    _command_name: $ => any_of(COMMANDS),

    transaction: $ =>
      choice(
        seq(word("begin"), alias($._word_of_transaction, $.keyword), repeat(choice($._item, ","))),
        seq(
          choice(word("commit"), word("rollback"), word("savepoint"), words("start transaction")),
          repeat(choice($._item, ",")),
        ),
      ),

    // What goes below it with no `;` is a block
    _begin: $ => word("begin"),

    _word_of_transaction: $ =>
      any_of(["concurrent", "deferred", "distributed", "exclusive", "immediate", "isolation", "read", "tran", "transaction", "work"]),

    // Blocks

    block: $ =>
      prec.right(
        seq(
          optional($.label),
          optional(seq(word("declare"), $.declarations)),
          choice(word("begin"), same_line("begin try"), same_line("begin catch"), words("begin atomic")),
          optional($._statements),
          optional($.exception_section),
          $._block_end,
        ),
      ),

    _block_end: $ =>
      prec.right(
        seq(choice(word("end"), same_line("end try"), same_line("end catch")), optional(field("name", $._identifier))),
      ),

    label: $ => choice(/<<\s*\w+\s*>>/, seq($.identifier, token.immediate(":"))),

    exception_section: $ => seq(word("exception"), repeat1($.exception_handler)),

    exception_handler: $ => seq(word("when"), $.term, word("then"), $._statements),

    if_statement: $ =>
      seq(
        word("if"),
        field("condition", $.term),
        choice(
          seq(
            word("then"),
            optional($._statements),
            repeat($.elseif_clause),
            optional($.else_clause),
            choice(same_line("end if"), word("end")),
          ),
          // Of Transact-SQL, with one statement or a block
          seq(
            $._body,
            optional(
              seq(choice(";", $._end_of_query, $._end_of_definition), alias($._else_body, $.else_clause)),
            ),
          ),
        ),
      ),

    elseif_clause: $ =>
      seq(choice(word("elsif"), word("elseif"), same_line("else if")), $.term, word("then"), optional($._statements)),

    else_clause: $ => seq(word("else"), optional($._statements)),

    // With another way to read it as the name of a procedure, this is the one
    _else_body: $ => prec.dynamic(1, seq(word("else"), $._body)),

    _body: $ => choice($._query_statement, $._definition_statement),

    case_statement: $ =>
      seq(
        word("case"),
        optional($.term),
        repeat1(alias($._case_statement_branch, $.when_branch)),
        optional($.else_clause),
        same_line("end case"),
      ),

    _case_statement_branch: $ => seq(word("when"), $.term, word("then"), $._statements),

    loop_statement: $ => seq(optional($.label), word("loop"), $._statements, $._loop_end),

    while_statement: $ =>
      prec.right(
        seq(
          optional($.label),
          word("while"),
          field("condition", $.term),
          choice(seq(choice(word("loop"), word("do")), $._statements, $._loop_end), $._body),
        ),
      ),

    repeat_statement: $ =>
      seq(optional($.label), word("repeat"), $._statements, word("until"), $.term, same_line("end repeat")),

    for_statement: $ =>
      seq(
        optional($.label),
        word("for"),
        $._terms,
        repeat(choice($._open_clause, $._clause)),
        choice(word("loop"), word("do")),
        $._statements,
        $._loop_end,
      ),

    _loop_end: $ =>
      prec.right(
        seq(choice(same_line("end loop"), same_line("end while"), same_line("end for")), optional($._identifier)),
      ),

    // Definitions

    create_table: $ =>
      prec.right(
        seq(
          $._create,
          word("table"),
          optional($._if_exists),
          field("name", choice($._object, alias($._identifier_call, $.call), $._identifier_word)),
          optional($.column_definitions),
          repeat($._word_of_definition),
          optional(seq(word("as"), $._body)),
        ),
      ),

    // CREATE TABLE IDENTIFIER(:a) (b INT)
    _identifier_call: $ =>
      seq(
        field("name", $._identifier_word),
        field("arguments", alias($._arguments, $.arguments)),
      ),

    _identifier_word: $ => alias(new RegExp(pattern("identifier")), $.identifier),

    create_view: $ =>
      prec.right(
        seq(
          $._create,
          word("view"),
          optional($._if_exists),
          field("name", $._object),
          repeat($._word_of_definition),
          optional(seq(word("as"), $._body)),
        ),
      ),

    create_index: $ =>
      prec.right(
        seq(
          $._create,
          word("index"),
          optional(word("concurrently")),
          optional($._if_exists),
          optional(field("name", $._object)),
          optional(seq(word("using"), $._identifier)),
          word("on"),
          optional(word("only")),
          field("table", $._object),
          repeat($._word_of_definition),
        ),
      ),

    create_routine: $ =>
      prec.right(
        seq(
          $._create,
          choice(...EACH.routines.map(word)),
          optional(word("body")),
          optional($._if_exists),
          field("name", $._object),
          optional($.parameters),
          repeat($._word_of_definition),
          optional(choice(seq(choice(word("as"), word("is")), optional($._routine_body)), field("body", $.block))),
        ),
      ),

    _routine_body: $ =>
      prec.right(
        choice(
          field("body", $._body),
          // Of PostgreSQL, a text and the words that go after it
          seq(choice($.string, $.dollar_string), repeat($._word_of_definition)),
          // Of Oracle, where what is declared goes first
          seq($.declarations, choice(field("body", $.block), $._block_end)),
        ),
      ),

    declarations: $ => prec.dynamic(1, repeat1(choice(seq($.declaration, ";"), $.routine))),

    declaration: $ =>
      seq(
        field("name", $._identifier),
        repeat1(choice($._item, ",")),
        optional(seq(optional(choice(word("for"), word("is"))), $.query)),
      ),

    routine: $ =>
      seq(
        choice(word("procedure"), word("function")),
        field("name", $._name),
        optional($.parameters),
        optional(seq(word("return"), repeat1($._item))),
        choice(
          ";",
          seq(
            choice(word("is"), word("as")),
            optional($.declarations),
            field("body", $.block),
            ";",
          ),
        ),
      ),

    parameters: $ => prec.dynamic(1, seq(choice("(", $._open), optional(list($.parameter)), ")")),

    parameter: $ => repeat1($._item),

    create_statement: $ =>
      prec.right(
        seq(
          $._create,
          optional(seq(alias($._other_kind, $.keyword), optional($._if_exists), field("name", $._object))),
          repeat($._word_of_definition),
        ),
      ),

    _create: $ =>
      prec.right(
        seq(
          word("create"),
          repeat(choice($._name, $.string, $.call, $.operator, $.variable, alias($._word_of_constraint, $.keyword), word("or"), word("replace"), word("alter"))),
        ),
      ),

    _other_kind: $ => any_of(KINDS),

    _kind: $ => choice(alias($._other_kind, $.keyword), ...EACH.routines.map(word), ...EACH.tables.map(word)),

    alter_statement: $ =>
      prec.right(
        seq(
          word("alter"),
          repeat($._identifier),
          optional(seq($._kind, optional($._if_exists), optional(word("only")), field("name", $._object))),
          repeat($._word_of_definition),
          optional($.block),
        ),
      ),

    drop_statement: $ =>
      prec.right(
        seq(
          word("drop"),
          repeat($._identifier),
          optional(
            seq($._kind, optional(word("concurrently")), optional($._if_exists), field("name", $._object)),
          ),
          repeat($._word_of_definition),
        ),
      ),

    copy_statement: $ => seq(word("copy"), $._words_of_definition),

    // As in a dump, where the rows go below
    _copy_with_rows: $ =>
      seq(
        word("copy"),
        $._words_of_definition,
        word("stdin"),
        optional($._words_of_definition),
        choice(seq(";", optional($.copy_data)), $._end_of_definition),
      ),

    utility_statement: $ =>
      seq(
        choice(word("deny"), word("grant"), word("revoke"), words("comment on"), words("security label")),
        $._words_of_definition,
      ),

    _words_of_definition: $ => prec.right(repeat1($._word_of_definition)),

    _if_exists: $ => choice(words("if exists"), words("if not exists")),

    // It could be a group too, which says less
    column_definitions: $ =>
      prec.dynamic(1, seq(choice("(", $._open), optional(list(choice($.column_definition, $.constraint))), ")")),

    column_definition: $ => seq(field("name", $._identifier), repeat($._word_of_column)),

    constraint: $ =>
      seq(
        choice(alias($._word_of_constraint, $.keyword), word("like")),
        repeat($._word_of_column),
      ),

    _word_of_definition: $ => choice(",", $._word_of_column),

    _word_of_column: $ =>
      choice(
        $._item,
        alias($._word_of_constraint, $.keyword),
        word("references"),
        words("if exists"),
        words("if not exists"),
        words("order by"),
        words("partition by"),
        ...EACH.definitions.map(word),
      ),

    _word_of_constraint: $ => choice(any_of(CONSTRAINTS), token(prec(1, any_of(["foreign key", "primary key"])))),

    // Terms

    _terms: $ => prec.right(list($.term)),

    term: $ => prec.right(repeat1($._item)),

    _item: $ =>
      choice(
        $._name,
        $.array,
        $.boolean,
        $.call,
        $.case_expression,
        $.dollar_string,
        $.field,
        $.group,
        $.index,
        $.null,
        $.number,
        $.operator,
        $.placeholder,
        $.string,
        $.struct,
        $.template,
        $.variable,
        $._switched_on,
        $._word_of_term,
      ),

    // `(a = ON, b = OFF)`, where it opens no clause
    _switched_on: $ => prec(1, seq(alias("=", $.operator), word("on"))),

    _word_of_term: $ =>
      choice(
        alias($._word_of_expression, $.keyword),
        words("is distinct from"),
        words("is not distinct from"),
        ...EACH.expressions.map(word),
      ),

    _word_of_expression: $ => any_of(EXPRESSIONS),

    // `(a, b)`, `(SELECT a FROM b)`, `(PARTITION BY a)` and `(a FROM b)` are one thing
    group: $ => seq("(", optional($._content), ")"),

    call: $ =>
      seq(field("name", $._name), field("arguments", alias($._arguments, $.arguments))),

    _arguments: $ => seq($._open, optional($._content), ")"),

    _open: $ => alias(token.immediate(prec(1, "(")), "("),

    _content: $ =>
      choice(
        seq($._terms, repeat(choice($._open_clause, $._clause, $._inner_clause))),
        repeat1(choice($._open_clause, $._clause, $._inner_clause)),
      ),

    index: $ => seq(alias(token.immediate(prec(1, "[")), "["), optional($._terms), "]"),

    array: $ => seq("[", optional($._terms), "]"),

    struct: $ => seq("{", optional($._terms), "}"),

    case_expression: $ =>
      seq(
        word("case"),
        optional(field("value", $.term)),
        repeat1($.when_branch),
        optional(alias($._case_else, $.else_branch)),
        word("end"),
      ),

    when_branch: $ => seq(word("when"), $.term, word("then"), $.term),

    _case_else: $ => seq(word("else"), $.term),

    dollar_string: $ =>
      seq(alias($._dollar_start, $.dollar_tag), optional($.dollar_content), alias($._dollar_end, $.dollar_tag)),

    // Names

    _object: $ => choice($._name, $.string, $.template, $.placeholder, $.variable),

    _name: $ => choice($._identifier, $.qualified_name),

    qualified_name: $ =>
      prec.left(
        1,
        seq(
          choice($._identifier, $.qualified_name, $.placeholder, $.template),
          ".",
          choice($._identifier, $.placeholder, $.template, "*"),
        ),
      ),

    // Of what isn't a name: `(a).b`, `f(a).b`
    field: $ => seq(".", choice($._identifier, "*")),

    _identifier: $ => choice($.identifier, $.quoted_identifier),

    // Before the names, which match the same
    null: $ => new RegExp(pattern("null")),

    boolean: $ => any_of(["true", "false"]),

    identifier: $ => /[\p{L}_#][\p{L}\p{N}_$#@]*/,

    quoted_identifier: $ =>
      token(choice(/"([^"\\]|""|\\[^"]|\\")*"/, /`[^`]*`/, /\[[\p{L}_#]([^\]\n,'"]|\]\])*\]/)),

    // `@a` and `@@a`
    variable: $ => /@@?[\p{L}\p{N}_$#.]+|@'[^']*'|@`[^`]*`/,

    // `:a`, `$1`, `?`, `%s`, `%(a)s` and `${a}`
    placeholder: $ =>
      token(choice(/:[\p{L}_][\p{L}\p{N}_]*/, /:'[^'\n]*'/, /:"[^"\n]*"/, /\$\d+/, /\$[a-zA-Z_]\w*/, /\$\{[^}]*\}/, /\$\([^)]*\)/, "?", "%s", /%\(\w+\)s/, /<[\w ]+,[^,>\n]*,[^>\n]*>/, /&&?[a-zA-Z_]\w*\.?/)),

    // Literals

    number: $ => /\d[\d_]*(\.\d+)?([eE][+-]?\d+)?|\.\d+([eE][+-]?\d+)?|0[xX][\da-fA-F_]+/,

    operator: $ => choice("=", token(choice(/[+*%^~|&!<>=@#\-\/]/, /[<>=!~|&^*+%\-@#\/][<>=!~|&^*+%@#>]+/, /[+\-*\/%&|^]=/, "::", ":=", ":", "=>", "->", "->>", "<->", "-|-", "?|", "?&", "@?", ".."))),
  },
});
