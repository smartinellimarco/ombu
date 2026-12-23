// https://docs.yoctoproject.org/bitbake/bitbake-user-manual/bitbake-user-manual-metadata.html
// https://git.openembedded.org/bitbake/tree/lib/bb/parse/parse_py

// What Python and the shell run is a stretch of text: each is read by its own grammar.

const NAME = /([a-zA-Z0-9_\/~\-]|[+.]+[a-zA-Z0-9_\/~\-]|\+\+)+/;

const tasks = $ => repeat1(choice($._text, "after", "before"));

module.exports = grammar({
  name: "bitbake",

  externals: $ => [
    $._double_quoted,
    $._single_quoted,
    $._shell_text,
    $._python_body,
    $._definition_body,
    $._recovering,
  ],

  extras: $ => [/[ \t\f]/, /\\\r?\n/, $.comment],

  word: $ => $.identifier,

  rules: {
    recipe: $ => seq(repeat(choice(seq($._statement, $._newline), $._newline)), optional($._statement)),

    _newline: _ => /\r?\n/,

    _statement: $ =>
      choice(
        $.addfragments_statement,
        $.addhandler_statement,
        $.addpylib_statement,
        $.addtask_statement,
        $.deltask_statement,
        $.export_functions_statement,
        $.export_statement,
        $.function_definition,
        $.include_directive,
        $.inherit_directive,
        $.python_definition,
        $.python_function,
        $.unset_statement,
        $.variable_assignment,
      ),

    // SRC_URI:append:class-native = " file://a.patch"
    variable_assignment: $ =>
      seq(
        optional("export"),
        $._variable,
        field("operator", choice("=", "?=", "??=", ":=", "+=", "=+", ".=", "=.")),
        field("value", choice($.string, $.boolean)),
      ),

    export_statement: $ => seq("export", $._variable),

    unset_statement: $ => seq("unset", $._variable),

    _variable: $ => seq($._name, optional($.flag)),

    _name: $ => seq(field("name", $.name), repeat($.override)),

    // ${PN}-dev
    name: $ => seq($._piece, repeat(choice(alias(token.immediate(NAME), $.identifier), $._expansion_here))),

    _piece: $ => choice($.identifier, $.expansion),

    override: $ => seq(token.immediate(":"), choice("append", "prepend", "remove", $._override_name)),

    _override_name: $ =>
      repeat1(choice(alias(token.immediate(NAME), $.identifier), $._expansion_here)),

    flag: $ => seq(token.immediate("["), alias(token.immediate(/[^\s\]]+/), $.flag_name), "]"),

    expansion: $ => seq("${", $._expanded, "}"),

    _expansion_here: $ => alias($.immediate_expansion, $.expansion),

    immediate_expansion: $ => seq(alias(token.immediate("${"), "${"), $._expanded, "}"),

    _expanded: $ => repeat1(choice($.identifier, ":", $.expansion)),

    // ${@d.getVar("A")}
    inline_python: $ => seq("${@", $.python, "}"),

    python: _ => token(prec(1, /([^{}\\\n]|\\.|\\\r?\n|\{([^{}\n]|\\\r?\n)*\})+/)),

    // The quote that closes is the last one of the line
    string: $ =>
      choice(
        seq('"', repeat(choice($._double_quoted, $._inside)), token.immediate('"')),
        seq("'", repeat(choice($._single_quoted, $._inside)), token.immediate("'")),
      ),

    boolean: _ => choice("True", "False"),

    _inside: $ => choice($.expansion, $.inline_python),

    // Tasks
    function_definition: $ =>
      seq(optional("fakeroot"), $._name, "(", ")", "{", $._newline, field("body", optional($.shell)), "}"),

    // The text and what is around an expression are of the shell, which reads `${@}`
    shell: $ => repeat1(choice($._shell_text, seq("${@", $.python, "}"))),

    python_function: $ =>
      seq(
        choice("python", seq("fakeroot", "python"), seq("python", "fakeroot")),
        optional($._name),
        "(",
        ")",
        "{",
        $._newline,
        field("body", optional(alias($._python_body, $.python))),
        "}",
      ),

    python_definition: $ => seq("def", field("name", $.identifier), $._definition_body),

    // Lines of one word and what it is for
    inherit_directive: $ => seq(choice("inherit", "inherit_defer"), repeat1($._text)),

    include_directive: $ => seq(choice("include", "include_all", "require"), alias(repeat1($._text), $.path)),

    export_functions_statement: $ => seq("EXPORT_FUNCTIONS", repeat1($._text)),

    addtask_statement: $ => seq("addtask", tasks($)),

    deltask_statement: $ => seq("deltask", repeat1($._text)),

    addhandler_statement: $ => seq("addhandler", repeat1($._text)),

    addpylib_statement: $ => seq("addpylib", repeat1($._text)),

    addfragments_statement: $ => seq("addfragments", repeat1($._text)),

    _text: $ => choice($.name, $.inline_python),

    identifier: _ => NAME,

    comment: _ => /#[^\n]*/,
  },
});
