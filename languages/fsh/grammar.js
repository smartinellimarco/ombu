// https://build.fhir.org/ig/HL7/fhir-shorthand/reference.html
// A word is what has no space, so a path is one, and a URL too. After a `#` comes a code, and after a `|` a version.
const separated = (separator, rule) => seq(rule, repeat(seq(separator, rule)));

module.exports = grammar({
  name: "fsh",

  extras: $ => [/[\s\u00A0\uFEFF]/, $.comment],

  word: $ => $._word,

  rules: {
    document: $ =>
      repeat(
        choice(
          $.alias,
          $.code_system,
          $.extension,
          $.instance,
          $.invariant,
          $.logical,
          $.mapping,
          $.profile,
          $.resource,
          $.rule_set,
          $.value_set,
        ),
      ),

    alias: $ => seq("Alias", ":", field("name", $.name), "=", field("value", choice($.name, $.code))),

    code_system: $ => seq("CodeSystem", $._body),

    extension: $ => seq("Extension", $._body),

    instance: $ => seq("Instance", $._body),

    invariant: $ => seq("Invariant", $._body),

    logical: $ => seq("Logical", $._body),

    mapping: $ => seq("Mapping", $._body),

    profile: $ => seq("Profile", $._body),

    resource: $ => seq("Resource", $._body),

    value_set: $ => seq("ValueSet", $._body),

    rule_set: $ => seq("RuleSet", ":", field("name", $.name), optional($.parameters), repeat($._rule)),

    _body: $ => seq(":", field("name", $.name), repeat($.metadata), repeat($._rule)),

    metadata: $ =>
      choice(
        seq(choice("Id", "InstanceOf", "Parent", "Source"), ":", $.name),
        seq(choice("Description", "Expression", "Target", "Title", "XPath"), ":", $._text),
        seq(choice("Severity", "Usage"), ":", choice($.code, $.name)),
        seq("Characteristics", ":", separated(",", $.code)),
        seq("Context", ":", separated(",", choice($.string, $.name, $.code))),
      ),

    _rule: $ =>
      choice(
        $.assignment_rule,
        $.binding_rule,
        $.cardinality_rule,
        $.concept_rule,
        $.contains_rule,
        $.filter_rule,
        $.flag_rule,
        $.insert_rule,
        $.mapping_rule,
        $.obeys_rule,
        $.only_rule,
        $.path_rule,
      ),

    path_rule: $ => seq("*", $.path),

    // * value[x] 0..1 MS, and in a logical model its type and what it is
    cardinality_rule: $ =>
      seq(
        "*",
        $.path,
        $.cardinality,
        repeat($.flag),
        optional(
          seq(
            choice(separated("or", $._type), seq("contentReference", choice($.name, $.code))),
            $._text,
            optional($._text),
          ),
        ),
      ),

    flag_rule: $ => seq("*", separated("and", $.path), repeat1($.flag)),

    binding_rule: $ => seq("*", $.path, "from", $.name, optional($.strength)),

    strength: _ => seq("(", choice("example", "extensible", "preferred", "required"), ")"),

    assignment_rule: $ =>
      seq("*", optional($._target), optional($.caret_path), "=", $._value, optional($.exactly)),

    exactly: _ => seq("(", "exactly", ")"),

    contains_rule: $ => seq("*", $.path, "contains", separated("and", $.item)),

    item: $ => seq($.name, optional(seq("named", $.name)), $.cardinality, repeat($.flag)),

    only_rule: $ => seq("*", $.path, "only", separated("or", $._type)),

    obeys_rule: $ => seq("*", optional($.path), "obeys", separated("and", $.name)),

    insert_rule: $ => seq("*", optional($._target), "insert", field("name", $.name), optional($.arguments)),

    mapping_rule: $ => seq("*", optional($.path), "->", $.string, optional($._text), optional($.code)),

    concept_rule: $ =>
      seq(
        "*",
        optional(choice("exclude", "include")),
        repeat1($.code),
        optional(seq($._text, optional($._text))),
        optional($._origin),
      ),

    // * include codes from system SCT and valueset A where concept is-a #1
    filter_rule: $ =>
      seq(
        "*",
        optional(choice("exclude", "include")),
        "codes",
        $._origin,
        optional(seq("where", separated("and", $.filter))),
      ),

    _origin: $ => seq("from", separated("and", seq(optional(choice("system", "valueset")), $.name))),

    filter: $ =>
      prec.right(
        seq(
          field("property", $.name),
          field("operator", choice("=", $.operator)),
          optional(choice(seq($.code, optional($.string)), $.string, $.regex, $.boolean)),
        ),
      ),

    operator: $ => $._word,

    _target: $ => choice($.path, repeat1($.code)),

    path: $ => $._word,

    caret_path: _ => /\^([^\s\u00A0=\[]|\[[^\s\]]*\])+/,

    parameters: $ => seq("(", separated(",", alias(/[^\s,()]+/, $.parameter)), ")"),

    arguments: $ => seq("(", optional($.argument), repeat(seq(",", optional($.argument))), ")"),

    argument: _ => token(choice(/\[\[([^\]]|\][^\]])*\]\]/, /([^\s,)\\]|\\.)([^,)\\]|\\.)*/)),

    _type: $ =>
      choice($.name, $.reference, alias(choice("Canonical", "CodeableReference", "Reference"), $.name)),

    reference: $ =>
      seq(choice("Canonical", "CodeableReference", "Reference"), "(", separated("or", choice($.name, $.code)), ")"),

    _value: $ =>
      choice(
        $._text,
        $.number,
        $.quantity,
        $.ratio,
        $.date,
        $.boolean,
        $.name,
        seq($.code, optional($.string)),
        seq($.reference, optional($.string)),
      ),

    quantity: $ => seq(choice($.unit, seq($.number, choice($.unit, $.code))), optional($.string)),

    ratio: $ => seq(choice($.number, $.quantity), ":", choice($.number, $.quantity)),

    code: $ =>
      seq(
        choice("#", seq(field("system", alias($._word, $.name)), token.immediate("#"))),
        field("value", choice(alias(token.immediate(/([^\s\u00A0"(),]|\([^\s()]*\))+/), $.code_value), $.string)),
      ),

    name: $ => prec.right(seq($._word, optional(seq(token.immediate("|"), alias(token.immediate(/[^\s\u00A0),]+/), $.version))))),

    flag: _ => choice("?!", "D", "MS", "N", "SU", "TU"),

    boolean: _ => choice("false", "true"),

    cardinality: _ => /(\d+|\{\w+\})?\.\.(\d+|\*|\{\w+\})?/,

    number: _ => /[+-]?\d+(\.\d+)?([eE][+-]?\d+)?/,

    date: _ =>
      /\d{4}-\d\d(-\d\d(T\d\d(:\d\d(:\d\d(\.\d+)?)?)?(Z|[+-]\d\d:\d\d)?)?)?|\d\d:\d\d(:\d\d(\.\d+)?)?(Z|[+-]\d\d:\d\d)?/,

    unit: _ => /'[^'\\\n]*'/,

    regex: _ => token(prec(-1, /\/([^\/\\\s*]|\\.)([^\/\\\n]|\\.)*\//)),

    _text: $ => choice($.string, $.multiline_string),

    string: $ => seq('"', repeat(choice(token.immediate(prec(1, /[^"\\]+/)), $.escape_sequence)), token.immediate('"')),

    multiline_string: $ =>
      seq(
        token(prec(1, '"""')),
        repeat(choice(token.immediate(prec(1, /[^"\\]+/)), $.escape_sequence, token.immediate('"'), token.immediate('""'))),
        token.immediate(prec(1, '"""')),
      ),

    escape_sequence: _ => token.immediate(/\\(u[0-9a-fA-F]{4}|[^u])/),

    comment: _ => token(prec(1, choice(/\/\/[^\n]*/, /\/\*([^*]|\*+[^*\/])*\*+\//))),

    _word: _ => /([^\s\u00A0\uFEFF()#",|:=*^'\/]|:[^\s\u00A0()#",|])([^\s\u00A0()#",|:]|:[^\s\u00A0()#",|])*/,
  },
});
