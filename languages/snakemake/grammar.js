// https://snakemake.readthedocs.io/en/stable/snakefiles/writing_snakefiles.html#grammar
// https://github.com/snakemake/snakemake/blob/main/src/snakemake/parser.py
//
// Python with sections, which have directives, which are given what a call is given.

const comma_sep1 = rule => seq(rule, repeat(seq(",", rule)));

const RULES = ["checkpoint", "rule"];

const MODULES = ["module", "subworkflow"];

const DIRECTIVES = [
  "conda",
  "configfile",
  "container",
  "containerized",
  "envvars",
  "include",
  "inputflags",
  "localrules",
  "outputflags",
  "pathvars",
  "pepfile",
  "pepschema",
  "report",
  "resource_scopes",
  "ruleorder",
  "scattergather",
  "singularity",
  "storage",
  "wildcard_constraints",
  "workdir",
];

const HOOKS = ["onerror", "onstart", "onsuccess"];

const DIRECTIVES_OF_RULE = [
  "benchmark",
  "cache",
  "conda",
  "container",
  "containerized",
  "cwl",
  "default_target",
  "envmodules",
  "group",
  "handover",
  "input",
  "localrule",
  "log",
  "message",
  "name",
  "notebook",
  "output",
  "params",
  "pathvars",
  "priority",
  "resources",
  "retries",
  "script",
  "shadow",
  "shell",
  "singularity",
  "software",
  "template_engine",
  "threads",
  "version",
  "wildcard_constraints",
  "wrapper",
];

const DIRECTIVES_OF_MODULE = [
  "config",
  "configfile",
  "meta_wrapper",
  "name",
  "pathvars",
  "prefix",
  "replace_prefix",
  "skip_validation",
  "snakefile",
  "workdir",
];

const suite = ($, body) => choice(seq($._indent, body), $._newline);

module.exports = grammar(upstream, {
  name: "snakemake",

  externals: ($, original) => original.concat([$._arguments_of_rule, $._end_of_arguments, $._start_of_wildcard]),

  rules: {
    _compound_statement: ($, original) =>
      choice(original, $.rule_definition, $.module_definition, $.rule_import, $.directive),

    rule_definition: $ =>
      seq(
        choice(...RULES),
        optional(field("name", $.identifier)),
        ":",
        field("body", suite($, $.rule_body)),
      ),

    module_definition: $ =>
      seq(
        choice(...MODULES),
        optional(field("name", $.identifier)),
        ":",
        field("body", suite($, $.module_body)),
      ),

    // use rule a, b from c exclude d as e_* with:
    rule_import: $ =>
      seq(
        "use",
        "rule",
        field("rule", choice($.wildcard_import, comma_sep1($.identifier))),
        optional(seq("from", field("module", $.identifier))),
        optional(seq("exclude", field("excluded", comma_sep1($.identifier)))),
        optional(seq("as", field("alias", $.rule_pattern))),
        choice($._newline, seq("with", ":", field("body", suite($, $.rule_body)))),
      ),
    rule_pattern: _ => /[_*\p{XID_Start}][_*\p{XID_Continue}]*/,

    rule_body: $ => seq(repeat(choice($._docstring, alias($._directive_of_rule, $.directive))), $._dedent),
    module_body: $ => seq(repeat(choice($._docstring, alias($._directive_of_module, $.directive))), $._dedent),
    _docstring: $ => seq(choice($.string, $.concatenated_string), $._newline),

    directive: $ =>
      choice(
        seq(
          field("name", choice(...DIRECTIVES)),
          optional(field("tag", $.identifier)),
          ":",
          optional(field("arguments", $.directive_arguments)),
          $._end_of_arguments,
        ),
        seq(field("name", choice(...HOOKS)), ":", field("body", $._suite)),
      ),
    _directive_of_rule: $ =>
      choice(
        seq(
          field("name", choice(...DIRECTIVES_OF_RULE)),
          ":",
          $._arguments_of_rule,
          optional(field("arguments", $.directive_arguments)),
          $._end_of_arguments,
        ),
        seq(field("name", "run"), ":", field("body", $._suite)),
      ),
    _directive_of_module: $ =>
      seq(
        field("name", choice(...DIRECTIVES_OF_MODULE)),
        ":",
        optional(field("arguments", $.directive_arguments)),
        $._end_of_arguments,
      ),

    directive_arguments: $ => seq(comma_sep1($._argument), optional(",")),

    // shell("cat {input}"), which has wildcards in its strings too
    call: ($, original) =>
      choice(
        original,
        prec(
          1,
          seq(
            field("function", alias("shell", $.identifier)),
            field("arguments", alias($._arguments_of_shell, $.argument_list)),
          ),
        ),
      ),
    _arguments_of_shell: $ =>
      seq("(", $._arguments_of_rule, optional(seq(comma_sep1($._argument), optional(","))), ")"),
    _argument: $ =>
      choice(
        $.expression,
        $.list_splat,
        $.dictionary_splat,
        $.keyword_argument,
        alias($.parenthesized_list_splat, $.parenthesized_expression),
        alias($._generator, $.generator_expression),
      ),
    // input: "{x}.bam".format(x=x) for x in y
    _generator: $ => seq(field("body", $.expression), $._comprehension_clauses),

    // "{sample,\d+}.txt"
    string: $ =>
      seq($.string_start, repeat(choice($.interpolation, $.wildcard, $.string_content)), $.string_end),
    wildcard: $ =>
      seq(alias($._start_of_wildcard, "{"), field("name", $.identifier), ",", field("constraint", $.constraint), "}"),
    constraint: _ => /([^{}"'\n]|\{[^{}"'\n]*\})+/,

    // storage.http("a"), config = 1
    keyword_identifier: ($, original) =>
      choice(
        original,
        prec(-3, alias(choice(...DIRECTIVES, ...HOOKS, ...MODULES, ...RULES, "shell", "use"), $.identifier)),
      ),
  },
});
