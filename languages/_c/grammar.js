// What a C file has that isn't C, over any grammar that comes from the one of C.
//
// A conditional of the preprocessor that holds whole items is a node with them. In one that cuts an item
// each directive is a line that goes anywhere, its first branch is read in its place, and the others are
// the tokens they have. The scanner looks at it up to its `#endif` to say which one it is.
//
// The name of a macro goes before a type, before a name, before the name of a struct, after a name, alone,
// or before a body. The scanner says which by what follows it.

const DIRECTIVES = ["if", "ifdef", "ifndef", "elif", "elifdef", "elifndef", "else", "endif"];

const MACROS = [
  "_after_body", "_after_method", "_after_name", "_alone", "_as_access", "_as_declaration", "_as_enum", "_as_parameter",
  "_as_scope", "_as_type", "_before_initializer", "_before_method", "_before_name", "_before_parameter", "_before_pointer", "_before_tag",
  "_before_type", "_in_expression", "_in_if", "_in_list", "_in_method_type", "_in_parameters", "_in_type",
  "_with_block", "_with_body",
];

const TAGS = ["class_specifier", "enum_specifier", "struct_specifier", "union_specifier"];

// The rules that are a list of items
const LISTS = ["compound_statement", "declaration_list", "field_declaration_list", "translation_unit"];

// The `>` that closes a template goes before `>>`, and `>=` before it
const GREATER_OR_EQUAL = alias(token(prec(1, ">=")), ">=");

// `FOO(+=, a)`
const SIGNS = [
  "!", "!=", "%", "%=", "&", "&&", "&=", "*", "*=", "+", "++", "+=", "-", "--", "-=", "/", "/=", "<", "<<", "<<=",
  "<=", "=", "==", ">", GREATER_OR_EQUAL, ">>", ">>=", "^", "^=", "|", "|=", "||", "~",
];

const COMPARES = ["!=", "<", "<=", "==", ">", GREATER_OR_EQUAL];

const CONVENTIONS = ["APIENTRY", "CALLBACK", "STDMETHODCALLTYPE", "WINAPI", "WINAPIV"];

// The grammar of C has a second declarator, for the macros that go after a function
const SECOND = ["_declaration_declarator", "_function_declaration_declarator"];

// Applies `change` to a rule and to what it has inside, from the inside out
const change_inside = (rule, change) => {
  const { content, members } = rule;

  return change({
    ...rule,
    ...(content && { content: change_inside(content, change) }),
    ...(members && { members: members.map(it => change_inside(it, change)) }),
  });
};

const is_line_end = rule =>
  (rule.type === "STRING" && rule.value === "\n") ||
  (rule.type === "IMMEDIATE_TOKEN" && rule.content.value === "\\r?\\n");

const with_scanned_directives = rule =>
  change_inside(rule, it => {
    const directive = it.type === "ALIAS" && !it.named && it.value.startsWith("#") && it.value.slice(1);

    if (DIRECTIVES.includes(directive)) {
      return { ...it, content: { type: "SYMBOL", name: `_${directive}` } };
    }

    if (it.name === "_declaration_declarator") {
      return { ...it, name: "_declarator" };
    }

    if (is_line_end(it)) {
      return { type: "SYMBOL", name: "_line_end" };
    }

    if (it.type === "STRING" && it.value === ">=") {
      return GREATER_OR_EQUAL;
    }

    return it;
  });

// All the words and signs a grammar has, but the quotes, which are of its strings
const signs_of = rules => {
  const signs = new Set();

  const visit = rule => {
    if (rule.type === "STRING" && !/["'\s#]/.test(rule.value)) {
      signs.add(rule.value);
    }

    if (!["TOKEN", "IMMEDIATE_TOKEN"].includes(rule.type)) {
      [rule.content, ...(rule.members ?? [])].filter(Boolean).forEach(visit);
    }
  };

  Object.values(rules).forEach(visit);

  return [...signs, GREATER_OR_EQUAL];
};

// The `a` of `"(" a, a, a ")"`
const first_of_list = rule => {
  let inside = rule.members[1];

  while (inside.members && !(inside.type === "CHOICE" && inside.members.at(-1).type !== "BLANK")) {
    inside = inside.members[0];
  }

  return inside;
};

// Puts a rule in every sequence that has a member like that, after it
const insert_after = (rule, is_it, what) =>
  change_inside(rule, it => {
    const at = it.type === "SEQ" ? it.members.findIndex(is_it) : -1;

    return at < 0 ? it : { ...it, members: it.members.toSpliced(at + 1, 0, what) };
  });

// What a macro has ends in the same token wherever the macro is. Without it the parser would have a copy of
// the states of a list of arguments for each thing that can follow one.
const macro = ($, name) =>
  prec.right(
    seq(
      field("name", alias(name, $.identifier)),
      optional(seq(field("arguments", $.argument_list), $._after_arguments)),
    ),
  );

const call_of_macro = ($, name) =>
  prec(1, seq(field("function", alias(name, $.identifier)), field("arguments", $.argument_list), $._after_arguments));

const call = ($, name) => prec(1, seq(field("function", name), field("arguments", $.argument_list)));

// An `#else` or an `#endif` of no conditional. As they can go in every list, the end of an item is the same in
// all of them, and the parser has one copy of its states.
const with_loose_directives = ($, list) =>
  change_inside(list, it =>
    it.type === "REPEAT"
      ? repeat(choice(it.content, alias($.loose_branch, $.preproc_line), alias($.loose_end, $.preproc_line)))
      : it,
  );

const with_loose_branches = ($, after_else) =>
  change_inside(after_else, it =>
    it.type === "REPEAT" ? repeat(choice(it.content, alias($.loose_branch, $.preproc_line))) : it,
  );

const with_loose_in_lists = rules =>
  Object.fromEntries([
    ...LISTS.filter(name => name in rules).map(name => [name, with_loose_directives]),
    ...Object.keys(rules)
      .filter(name => name.startsWith("preproc_else"))
      .map(name => [name, with_loose_branches]),
  ]);

// With no comma after it
const macro_in_list = $ => choice(alias($._in_list, $.identifier), alias($.macro_in_list, $.call_expression));

// `NS_ENUM(NSInteger, Kind) { a, b }`
const macro_enum = $ =>
  seq(
    field("macro", alias($._as_enum, $.identifier)),
    "(",
    field("underlying_type", $.type_specifier),
    optional(seq(",", field("name", $._type_identifier))),
    ")",
    field("body", $.enumerator_list),
    repeat(alias($.macro_after_body, $.macro_modifier)),
  );

// `struct FOO a {`, `struct a { } FOO(1);`
const with_macros_in_tag = () =>
  Object.fromEntries(
    ["enum_specifier", "struct_specifier", "union_specifier"].map(name => [
      name,
      ($, original) => {
        const with_macros = insert_after(
          with_macro_after_body($, name === "enum_specifier" ? original : with_macro_as_name($, original)),
          it => ["enum", "struct", "union"].includes(it.value),
          repeat(alias($.macro_before_tag, $.macro_modifier)),
        );

        return name === "enum_specifier" ? choice(with_macros, macro_enum($)) : with_macros;
      },
    ]),
  );

// `struct FOO(a, b) c;`
const with_macro_as_name = ($, rule) =>
  change_inside(rule, it => (it.name === "_type_identifier" ? choice(it, $.macro_type_specifier) : it));

const with_macro_after_body = ($, rule) =>
  change_inside(rule, it => {
    if (it.name !== "body") {
      return it;
    }

    const can_lack = it.content.type === "CHOICE";
    const body = can_lack ? it.content.members[0] : it.content;
    const whole = seq(field("body", body), repeat(alias($.macro_after_body, $.macro_modifier)));

    return can_lack ? optional(whole) : whole;
  });

// `int *FOO a`, `int *__attribute__((b)) a`
const with_macro_after_pointer = rules =>
  Object.fromEntries(
    ["abstract_pointer_declarator", "pointer_declarator", "pointer_field_declarator", "pointer_type_declarator"]
      .filter(name => name in rules)
      .map(name => [
        name,
        ($, original) =>
          change_inside(original, it =>
            it.name === "type_qualifier"
              ? choice(it, $.attribute_specifier, $.ms_call_modifier, alias($.macro_before_name, $.macro_modifier))
              : it,
          ),
      ]),
  );

const with_macro_in_parentheses = rules =>
  Object.fromEntries(
    ["abstract_parenthesized_declarator", "parenthesized_declarator", "parenthesized_field_declarator",
     "parenthesized_type_declarator"]
      .filter(name => name in rules)
      .map(name => [
        name,
        ($, original) =>
          change_inside(original, it =>
            it.name === "ms_call_modifier" ? choice(it, alias($.macro_before_pointer, $.macro_modifier)) : it,
          ),
      ]),
  );

const with_macro_after = (name, declarator, is_cpp) => ({
  [name]: $ =>
    prec.right(
      seq(
        $[declarator],
        repeat1(
          choice(
            $.attribute_declaration,
            alias($.macro_after_name, $.macro_modifier),
            // `int a alignas(8);`
            ...(is_cpp ? [$.alignas_qualifier] : []),
          ),
        ),
      ),
    ),
});

// What the arguments of a macro can be and those of a function can't
const only_of_macros = ($, is_cpp) => [
  $.initializer_pair,
  ...(is_cpp ? [alias($.version, $.number_literal)] : []),
  repeat1($.field_designator),
  "...",
  "enum",
  "struct",
  "union",
  ...SIGNS,
  ...(is_cpp ? ["class", "<=>"] : []),
];

const arguments_of = ($, original, is_cpp) => {
  const argument = choice(
    original,
    // Nothing is an `_in_expression`: with it the scanner knows that `a(b) * c` can be one
    $._in_expression,
    alias($.macro_arguments, $.argument_list),
    alias($.macro_if, $.if_statement),
    $.macro_declaration,
    $.macro_words,
    seq($._modifiers, choice("&", "&&"), ...(is_cpp ? [optional($.noexcept)] : [])),
    // `FOO(a, const& noexcept)`, `_Success_(return == 0)`, `assert((a == b) && ...)`
    ...(is_cpp
      ? [
          seq(choice("&", "&&", $._modifiers), $.noexcept),
          "noexcept",
          alias($.fold_of_macro, $.fold_expression),
          $.operator_name,
          seq(optional($.noexcept), $.requires_clause),
        ]
      : []),
    seq("return", choice(...COMPARES), $.expression),
    "break",
    "continue",
    seq("return", optional($.expression)),
    // `FOO(a, {0})`
    ...(is_cpp ? [] : [$.initializer_list]),
    ...only_of_macros($, is_cpp),
  );

  return seq("(", optional(argument), repeat(seq(choice(",", ";"), optional(argument))), ")");
};

// What a macro stands for ends with no `;`, `do { ... } while (0)`, with no body, `for (a; b; c)`, or in the middle
// of a block, `if (a) {`. It is the last thing of a text, so each of these has a rule for when it's there, with
// what is left of it with no end.
const LAST_DECLARATIONS = [
  "_empty_declaration", "alias_declaration", "concept_definition", "declaration", "function_definition",
  "linkage_specification", "namespace_alias_definition", "namespace_definition", "static_assert_declaration",
  "template_declaration", "type_definition", "using_declaration",
];
const LAST_STATEMENTS = [
  "break_statement", "co_return_statement", "co_yield_statement", "compound_statement", "continue_statement",
  "do_statement", "for_range_loop", "for_statement", "goto_statement", "if_statement",
  "labeled_statement", "return_statement", "switch_statement", "throw_statement", "while_statement",
];
// And these are only in others
const LAST_INSIDE = [
  "case_statement", "constructor_or_destructor_definition", "else_clause", "field_declaration",
  "inline_method_definition", ...TAGS,
];
// And these end in the middle, with what is left of what they have
const LAST_BLOCKS = {
  compound_statement: $ => optional($._last_item),
  declaration_list: $ => optional($._last_item),
  enumerator_list: _ => blank(),
  field_declaration_list: $ => optional($._last_field),
};

const can_be_empty = rule =>
  rule.type === "BLANK" ||
  rule.type === "REPEAT" ||
  (rule.type === "CHOICE" && rule.members.some(can_be_empty)) ||
  (rule.type === "SEQ" && rule.members.every(can_be_empty)) ||
  (/^(FIELD|PREC.*)$/.test(rule.type) && can_be_empty(rule.content));

// The rule of the last one of these
const last_name = name => (name.startsWith("_") ? `_last${name}` : `last_${name}`);

// The `{` that nothing closes has a name, for who asks
const with_no_close = (rule, last) =>
  rule.type === "SEQ"
    ? seq(field("open", rule.members[0]), ...rule.members.slice(1, -1), last)
    : { ...rule, content: with_no_close(rule.content, last) };

// All the ways a rule has to end in a `;` or in one of `names`, with no end
const with_no_end = ($, rule, names, rules) => {
  const { type, name, value, content, members } = rule;
  const inside = it => with_no_end($, it, names, rules);

  if (type === "STRING" && value === ";") {
    return [blank()];
  }

  if (type === "SYMBOL" && name === "statement") {
    return [blank(), $._last_statement];
  }

  if (type === "SYMBOL" && name === "_non_case_statement") {
    return [$._last_non_case_statement];
  }

  if (type === "SYMBOL" && names.includes(name)) {
    return [name.startsWith("_") ? $[last_name(name)] : alias($[last_name(name)], $[name])];
  }

  // The ones that aren't in the tree, which can have themselves inside
  if (type === "SYMBOL" && name in rules && (name.startsWith("_") || name === "type_specifier")) {
    const { [name]: hidden, ...others } = rules;

    return with_no_end($, hidden, names, others);
  }

  if (type === "ALIAS") {
    return inside(content).map(it => ({ ...rule, content: it }));
  }

  // With nothing where it can have nothing it is the whole one
  if (type === "CHOICE") {
    return members.flatMap(inside).filter(it => it.type !== "BLANK" || !can_be_empty(rule));
  }

  if (type === "REPEAT") {
    return inside(content).filter(it => it.type !== "BLANK").map(it => seq(rule, it));
  }

  if (/^(FIELD|PREC.*)$/.test(type)) {
    return inside(content).map(it => (it.type === "BLANK" ? it : { ...rule, content: it }));
  }

  if (type !== "SEQ" || members.length === 0) {
    return [];
  }

  const before = members.slice(0, -1);

  const here = inside(members.at(-1)).map(it => seq(...before, it));
  const is_end = members.at(-1).value === ";";

  return is_end || can_be_empty(members.at(-1)) ? [...here, ...inside(seq(...before))] : here;
};

// It goes over a whole grammar, when nothing is left to change in it
const with_last = made => {
  const { rules } = made.grammar;
  const outside = [...LAST_DECLARATIONS, ...LAST_STATEMENTS].filter(name => name in rules);
  const names = [...outside, ...[...LAST_INSIDE, ...Object.keys(LAST_BLOCKS)].filter(name => name in rules)];
  const last = ($, among) => among.flatMap(name => with_no_end($, $[name], names, rules));
  const last_of = name => $ =>
    name in LAST_BLOCKS
      ? with_no_close(rules[name], LAST_BLOCKS[name]($))
      : choice(...with_no_end($, rules[name], names, rules));

  const is_cpp = "class_specifier" in made.grammar.rules;

  return grammar(made, {
    name: made.grammar.name,

    // What can be the start of a declaration can be the start of the last one
    conflicts: ($, original) => [
      ...original,
      ...original
        .map(them => [them, them.filter(it => outside.includes(it.name)).map(it => $[last_name(it.name)])])
        .filter(([, last_ones]) => last_ones.length > 0)
        .flatMap(([them, last_ones]) => [[...them, ...last_ones], [...them, ...last_ones, $._last]]),
      [$.comma_expression, $._last_arguments],
      [$.enum_specifier, $.last_enum_specifier],
      [$.parameter_list, $.parenthesized_expression],
      [$._declaration_specifiers, $.type_descriptor],
      [$.init_declarator, $.parameter_declaration],
      [$.type_specifier, $.untyped_declarator],
      [$.declaration, $.type_specifier, $.last_declaration],
      [$.expression, $.macro_arguments, $.macro_declaration],
      [$._last, $.last_declaration],
      [$.initializer_pair, $._last_non_case_statement],
      [$.type_specifier, $.last_declaration],
      [$.parameter_declaration, $.last_declaration],
      [$.declaration, $.parameter_declaration, $.last_declaration],
      [$._declaration_specifiers, $._last_empty_declaration],
      [$.initializer_pair, $.macro_arguments],
      [$.initializer_pair, $._last_arguments],
      [$.comma_expression, $.initializer_list],
      [$.comma_expression, $.initializer_pair],
      [$.compound_statement, $.initializer_list],
      ...(is_cpp ? [[$.parameter_list, $._fold_operator]] : []),
    ],

    rules: {
      translation_unit: ($, original) =>
        // `} while (0)`, with its `do {` in another macro
        "_last" in made.grammar.rules ? original : seq(repeat(choice("}", "else")), original, optional($._last)),

      _last: $ =>
        choice(
          $._last_item,
          $._last_arguments,
          $._modifiers,
          "asm",
          "try",
          seq("=", choice("default", "delete"), ";"),
          // `= 1`, `&& a`: what goes after a value
          seq(choice("=", "&&", "||"), $.expression),
        ),
      _last_item: $ => choice($._last_statement, ...last($, names.filter(it => LAST_DECLARATIONS.includes(it)))),
      _last_field: $ => choice(...last($, ["_field_declaration_list_item"]).filter(it => it.type !== "BLANK")),
      // What a macro stands for can be what goes in a list: `{ .a = 1 }`, `.a = 1, .b = 2`, `, int a`, `<`
      _last_arguments: $ => {
        const alone = choice(
          $.initializer_list,
          $.parameter_declaration,
          $.parameter_list,
          alias($.last_cast, $.parenthesized_expression),
          ...only_of_macros($, is_cpp),
        );
        const argument = choice($.expression, alone);

        return prec.dynamic(-1, choice(alone, seq(optional(argument), repeat1(seq(",", optional(argument))))));
      },
      // `(int *)`
      last_cast: $ => seq("(", $.type_descriptor, ")"),
      _last_statement: $ => choice($._last_non_case_statement, ...last($, ["case_statement"])),
      _last_non_case_statement: $ =>
        choice(
          $.expression,
          $.comma_expression,
          alias($.open_do, $.do_statement),
          ...last($, names.filter(it => LAST_STATEMENTS.includes(it))),
        ),
      // `do {`, with its `while` in another macro
      open_do: $ => seq("do", field("body", optional($._last_statement))),
      ...Object.fromEntries(names.map(name => [last_name(name), last_of(name)])),
    },
  });
};

function with_macros(upstream) {
  const rules = Object.fromEntries(
    Object.entries(upstream.grammar.rules)
      .filter(([name]) => !SECOND.includes(name))
      .map(([name, rule]) => [name, with_scanned_directives(rule)]),
  );
  const conflicts = upstream.grammar.conflicts.filter(it => !it.some(name => SECOND.includes(name)));
  const signs = signs_of(rules);
  const is_cpp = "class_specifier" in rules;

  return grammar(
    { grammar: { ...upstream.grammar, rules, conflicts } },
    {
      name: upstream.grammar.name,

      externals: ($, original) => [
        ...MACROS.map(it => $[it]),
        $._after_arguments,
        $._attribute_start,
        $._line_end,
        ...DIRECTIVES.map(it => $[`_${it}`]),
        $._loose_if,
        $._loose_directive,
        $._rest_start,
        $._rest_end,
        $._skipped_if,
        $.skipped_group,
        $._string_of,
        $._template_start,
        $._recovering,
        ...original,
      ],

      extras: ($, original) => [...original, $.preproc_line, $.preproc_rest, $.preproc_skipped],

      conflicts: ($, original) => [
        ...original,
        [$.comma_expression, $.macro_arguments],
        [$.macro_arguments, $.parenthesized_expression],
        [$.macro_declaration, $.type_descriptor],
        [$._declarator, $.macro_words],
        [$._declaration_modifiers, $.type_descriptor],
        [$.macro_declaration, $.type_specifier],
        [$.argument_list, $.initializer_pair],
        [$.concatenated_string, $.type_specifier],
        [$.macro_arguments, $.macro_declaration, $.type_descriptor],
        [$.macro_arguments, $.macro_declaration, $.macro_words, $.type_descriptor],
        [$.macro_declaration, $.macro_words, $.type_descriptor],
        [$.macro_declaration, $.macro_words],
      ],

      rules: {
        // A directive in the middle of an item
        preproc_line: $ =>
          choice(
            seq(
              field("directive", alias($._loose_if, $.preproc_directive)),
              field("condition", $._preproc_expression),
              $._line_end,
            ),
            seq(
              field("directive", alias($._loose_directive, $.preproc_directive)),
              field("argument", optional($.preproc_arg)),
              $._line_end,
            ),
          ),

        // `end: }`, of C23
        labeled_statement: $ =>
          prec.right(
            seq(
              field("label", $._statement_identifier),
              ":",
              optional(choice($.declaration, $.statement)),
            ),
          ),

        // The branches that aren't read in their place
        preproc_rest: $ =>
          seq($._rest_start, repeat($._preproc_token), alias($._rest_end, $.preproc_directive)),

        // `#if 0`, and what it leaves out, which can be any text. An `#else` below it is read as if it was alone.
        // https://eel.is/c++draft/cpp.cond#17
        preproc_skipped: $ =>
          seq(
            field("directive", alias($._skipped_if, $.preproc_directive)),
            field("condition", $.number_literal),
            $._line_end,
            field("group", $.skipped_group),
          ),

        _preproc_token: $ =>
          prec.right(
            choice(
              ...signs,
              $.char_literal,
              $.identifier,
              $.number_literal,
              $.primitive_type,
              $.string_literal,
              ...(is_cpp ? [$.raw_string_literal] : []),
              seq(choice(".", "->"), alias($.identifier, $.field_identifier)),
            ),
          ),

        ...with_loose_in_lists(rules),
        loose_branch: $ =>
          choice(
            field("directive", alias($._else, $.preproc_directive)),
            seq(
              field("directive", alias($._elif, $.preproc_directive)),
              field("condition", $._preproc_expression),
              $._line_end,
            ),
            seq(
              field("directive", choice(alias($._elifdef, $.preproc_directive), alias($._elifndef, $.preproc_directive))),
              field("argument", alias($.identifier, $.preproc_arg)),
            ),
          ),
        loose_end: $ => field("directive", alias($._endif, $.preproc_directive)),

        macro_before_type: $ => macro($, $._before_type),
        // In `int FOO (*a)(int b)` what is after the macro isn't its arguments
        macro_before_name: $ =>
          choice(macro($, $._before_name), field("name", alias($._before_pointer, $.identifier))),
        macro_before_pointer: $ => field("name", alias($._before_pointer, $.identifier)),
        macro_before_tag: $ => macro($, $._before_tag),
        macro_after_body: $ => macro($, $._after_body),
        macro_after_name: $ => macro($, $._after_name),

        // `FOO(1) static int a`, `int FOO a`
        _modifiers: $ => repeat1(choice($._declaration_modifiers, alias($.macro_before_type, $.macro_modifier))),
        _modifiers_after: $ => repeat1(choice($._declaration_modifiers, alias($.macro_before_name, $.macro_modifier))),
        _declaration_specifiers: $ =>
          prec.right(seq(optional($._modifiers), field("type", $.type_specifier), optional($._modifiers_after))),

        // `int a __attribute__((b)), __attribute__((c)) d;`, `static FOO(a, b) = 1;`, `FOO(a) = { 1 };`,
        // `static FOO(a)`, `auto a = 1;`
        declaration: ($, original) =>
          choice(
            [it => it.members?.[0].name === "gnu_asm_expression", it => it.value === ","].reduce(
              (rule, is_it) => insert_after(rule, is_it, repeat($.attribute_specifier)),
              original,
            ),
            prec.right(
              seq(
                optional($._modifiers),
                field("declarator", alias($.macro_as_declaration, $.call_expression)),
                repeat(choice($.attribute_specifier, alias($.macro_after_name, $.macro_modifier))),
                optional(
                  choice(seq("=", field("value", choice($.initializer_list, $.expression)), ";"), ";"),
                ),
              ),
            ),
            seq($._modifiers, field("declarator", alias($.untyped_declarator, $.init_declarator)), ";"),
            // `FOO struct a { };`
            seq($._modifiers, field("type", choice(...TAGS.filter(it => it in rules).map(it => $[it]))), ";"),
          ),

        // https://gcc.gnu.org/onlinedocs/gcc/_005f_005fint128.html
        primitive_type: (_, original) => token(choice(original.content, "__float128", "__int128", "__int128_t", "__uint128_t")),

        // `STACK_OF(X509) *a`
        type_specifier: ($, original) =>
          choice(
            ...original.members.filter(it => it.name !== "macro_type_specifier"),
            $.macro_type_specifier,
          ),
        macro_type_specifier: $ =>
          seq(field("name", alias($._as_type, $.identifier)), field("arguments", $.argument_list), $._after_arguments),
        macro_as_declaration: $ => call_of_macro($, $._as_declaration),
        untyped_declarator: $ =>
          seq(field("declarator", $.identifier), "=", field("value", choice($.initializer_list, $.expression))),

        // `typedef __declspec(align(8)) struct { } a;`
        _type_definition_type: $ =>
          prec.right(seq(optional($._modifiers), field("type", $.type_specifier), optional($._modifiers_after))),

        // `typedef NS_ENUM(int, a) { b };` has its name inside
        type_definition: (_, original) =>
          change_inside(original, it => (it.name === "_type_definition_declarators" ? optional(it) : it)),

        // `case 1 ... 3:`
        case_statement: ($, original) =>
          insert_after(original, it => it.name === "value", optional(seq("...", field("end", $.expression)))),

        // `if FOO (a)`
        if_statement: ($, original) =>
          insert_after(original, it => it.value === "if", optional(alias($.macro_in_if, $.macro_modifier))),
        macro_in_if: $ => field("name", alias($._in_if, $.identifier)),

        // `switch (a) case 0: b();`
        switch_statement: ($, original) =>
          change_inside(original, it => (it.name === "compound_statement" ? choice(it, $.case_statement) : it)),

        // `goto *a[1];`
        goto_statement: ($, original) => choice(original, seq("goto", $.pointer_expression, ";")),

        // `do { ... } FOO(a);`
        do_statement: ($, original) =>
          choice(original, seq("do", field("body", $.statement), field("condition", $.call_expression), ";")),

        // `int a asm("b") __attribute__((c)) = 1`
        init_declarator: ($, original) =>
          insert_after(
            original,
            it => it.name === "declarator",
            seq(optional($.gnu_asm_expression), repeat($.attribute_specifier)),
          ),

        // `(FOO int *)`, `(int FOO *)`, `(int *FOO *)`
        type_descriptor: $ =>
          prec.right(
            seq(
              // Nothing is an `_in_type`: with it the scanner knows that `(FOO a)` and `(int __foo)` can be one
              repeat(choice($._in_type, $.type_qualifier, alias($.macro_before_type, $.macro_modifier))),
              field("type", $.type_specifier),
              repeat(choice($._in_type, $.type_qualifier, alias($.macro_before_name, $.macro_modifier))),
              field("declarator", optional($._abstract_declarator)),
            ),
          ),
        ...with_macro_after_pointer(rules),

        // `void (FOO *a)(void)`
        ...with_macro_in_parentheses(rules),

        // `int a FOO = 1`, `void a(void) FOO {`
        ...(!is_cpp && {
          function_declarator: $ =>
            prec.right(
              1,
              seq(
                field("declarator", $._declarator),
                field("parameters", $.parameter_list),
                optional($.gnu_asm_expression),
                repeat($.attribute_specifier),
              ),
            ),
        }),

        ...with_macro_after("attributed_declarator", "_declarator", is_cpp),
        ...with_macro_after("attributed_field_declarator", "_field_declarator", is_cpp),
        ...with_macro_after("attributed_type_declarator", "_type_declarator", is_cpp),

        // The grammar of C++ has one rule for `class`, `struct` and `union`
        ...(!is_cpp && with_macros_in_tag()),

        // `a() : FOO(1) b(2) {`
        ...(is_cpp && {
          field_initializer: ($, original) =>
            seq(repeat(alias($.macro_before_initializer, $.macro_modifier)), original),
          macro_before_initializer: $ => macro($, $._before_initializer),
          // The brackets of `assert((a == b) && ...)` are the ones of the macro
          fold_of_macro: $ =>
            seq(field("left", $.expression), field("operator", choice("&&", "||")), field("right", "...")),
        }),

        // `enum { A FOO = 1, FOO(b) FOO(c) }`
        enumerator_list: $ =>
          with_loose_directives(
            $,
            seq(
              "{",
              repeat(choice(",", seq($.enumerator, ","), alias($.macro_in_enum, $.call_expression), macro_in_list($))),
              optional($.enumerator),
              "}",
            ),
          ),
        macro_in_enum: $ => call($, $.identifier),
        enumerator: ($, original) =>
          insert_after(
            original,
            it => it.name === "name",
            repeat(choice($.attribute_declaration, $.attribute_specifier, alias($.macro_after_name, $.macro_modifier))),
          ),

        // `FOO(a)` with no `;`
        expression_statement: ($, original) =>
          choice(original, alias($._alone, $.identifier), alias($.macro_call, $.call_expression)),

        _top_level_expression_statement: ($, original) =>
          choice(original, alias($._alone, $.identifier), alias($.macro_call, $.call_expression)),

        macro_call: $ => call_of_macro($, $._alone),

        // `for_each(a, b) { ... }`
        _non_case_statement: ($, original) => choice(original, $.macro_statement),
        macro_statement: $ =>
          choice(
            seq(field("macro", alias($._with_body, $.identifier)), field("body", $.compound_statement)),
            seq(field("macro", alias($.macro_with_body, $.call_expression)), field("body", $.statement)),
          ),
        macro_with_body: $ => call_of_macro($, $._with_body),

        // `TEST("a") { ... }`, `TEST("a") FOO { ... }`, out of a function
        _top_level_item: ($, original) => choice(original, $.macro_definition),
        macro_definition: $ =>
          seq(
            field("macro", alias($.macro_call_with_block, $.call_expression)),
            repeat(alias($.macro_after_name, $.macro_modifier)),
            field("body", $.compound_statement),
          ),
        macro_call_with_block: $ => call_of_macro($, $._with_block),

        // `unsigned : 3;`
        field_declaration: ($, original) => choice(original, seq($._declaration_specifiers, $.bitfield_clause, ";")),

        // A macro alone goes between fields too
        _field_declaration_list_item: ($, original) =>
          choice(original, alias($.macro_field, $.expression_statement)),
        macro_field: $ =>
          choice(
            seq(
              alias($.macro_as_declaration, $.call_expression),
              repeat(alias($.macro_after_name, $.macro_modifier)),
              ";",
            ),
            alias($._alone, $.identifier),
            alias($.macro_call, $.call_expression),
          ),

        // What the arguments of a macro are: types, declarations, statements, more arguments, words, nothing
        argument_list: ($, original) => arguments_of($, first_of_list(original), is_cpp),
        macro_arguments: $ => prec.dynamic(-10, arguments_of($, $.expression, is_cpp)),
        macro_if: $ => seq("if", field("condition", $.parenthesized_expression), field("consequence", $.expression)),
        macro_words: $ => {
          const word = choice($.identifier, $.number_literal, $.primitive_type, $.string_literal);

          return prec.dynamic(-20, prec.right(seq(optional($._modifiers), $.type_specifier, repeat1(word))));
        },

        // `{ FOO(a) FOO(b) 1 }`
        initializer_list: $ => {
          const value = choice($.initializer_pair, $.expression, $.initializer_list);
          const alone = macro_in_list($);

          return seq("{", repeat(choice(alone, seq(optional(value), ","))), optional(value), "}");
        },
        macro_in_list: $ => call_of_macro($, $._in_list),

        // One word is an expression
        macro_declaration: $ => {
          const type = field("type", $.type_specifier);
          const declarator = field("declarator", choice($._declarator, $.init_declarator, $._abstract_declarator));

          return prec.dynamic(
            -10,
            choice(
              seq($._modifiers, type, optional($._modifiers_after), optional(declarator)),
              // `struct_group(a, int b:1;)`
              seq(type, optional($._modifiers_after), declarator, optional($.bitfield_clause)),
              field(
                "type",
                choice(
                  $.enum_specifier,
                  $.macro_type_specifier,
                  $.primitive_type,
                  $.sized_type_specifier,
                  $.struct_specifier,
                  $.union_specifier,
                  // `FOO(typename A::b)`
                  ...(is_cpp ? [$.decltype, $.dependent_type] : []),
                ),
              ),
              $._modifiers,
            ),
          );
        },

        // What a macro is goes on over its comments, and to where its last line ends. A `\` with nothing below isn't
        // of it: what comes after the last token of a text can't be one. At the end of a file there is a `\x00`.
        preproc_arg: _ => {
          const pieces = [
            /\\[^\r\n]/,
            /\/[^*\/\\\n]/,
            /\/\*([^*]|\*+[^*\/])*\*+\//,
            /"([^"\\\n]|\\(.|\r?\n))*"/,
          ];

          return token(
            seq(
              /[^\s\/\\]/,
              repeat(
                choice(
                  /[^\/\\\n]/,
                  ...pieces,
                  seq(/(\\\r?\n[ \t\r]*)+/, choice(/[^\s\/\\\x00]/, ...pieces)),
                ),
              ),
            ),
          );
        },

        // What a macro stands for makes names of pieces: `a##b`, `a ## b` and, after a comma, `##__VA_ARGS__`
        identifier: (_, original) => {
          const paste = /([ \t]|\\\r?\n)*##([ \t]|\\\r?\n)*/;

          return token(seq(optional(/##[ \t]*/), original, repeat(seq(paste, /[\p{XID_Continue}$]+/u))));
        },

        // And `#a` is the string of `a`
        string_literal: ($, original) => choice(original, $._string_of),

        // `#define A(b, c...)`, but not `#define A (b)`
        preproc_params: $ => {
          const name = choice(seq($.identifier, optional("...")), "...");

          return seq(token.immediate(prec(1, "(")), optional(seq(name, repeat(seq(",", name)))), ")");
        },

        // `__has_include(<a.h>)`, `__has_c_attribute(a::b)`
        _preproc_expression: ($, original) =>
          choice(
            original,
            $.string_literal,
            $.system_lib_string,
            alias($.preproc_qualified_identifier, $.qualified_identifier),
            alias($.preproc_conditional_expression, $.conditional_expression),
          ),
        preproc_conditional_expression: $ =>
          prec.right(
            seq(
              field("condition", $._preproc_expression),
              "?",
              field("consequence", $._preproc_expression),
              ":",
              field("alternative", $._preproc_expression),
            ),
          ),
        // `BOOST_WORKAROUND(BOOST_MSVC, < 1900)`
        preproc_argument_list: ($, original) =>
          change_inside(original, it =>
            it.name === "_preproc_expression" ? choice(it, seq(choice(...COMPARES), it)) : it,
          ),
        preproc_qualified_identifier: $ => seq($.identifier, repeat1(seq("::", $.identifier))),

        // `FOO(8.3.0)`
        ...(is_cpp && { version: _ => /\d+\.\d+\.\d+/ }),

        // https://port70.net/~nsz/c/c11/n1570.html#6.4.8, but in C++ the end of one can be of the program
        number_literal: (_, original) =>
          token(
            is_cpp
              ? choice(original.content, /[0-9][\w.]*(##[\w.]+)+/)
              : /\.?[0-9]([eEpP][+-]|'?[0-9a-zA-Z_.]|##)*/,
          ),

        // `asm(FOO : "a"(b))`
        gnu_asm_expression: ($, original) =>
          change_inside(original, it =>
            it.name === "assembly_code"
              ? field(it.name, choice(it.content, $.call_expression, $.identifier))
              : it,
          ),

        alignof_expression: ($, original) =>
          change_inside(original, it => (it.name === "type" ? choice(it, field("value", $.expression)) : it)),
        offsetof_expression: ($, original) =>
          insert_after(
            original,
            it => it.name === "member",
            repeat(choice(seq("[", $.expression, "]"), seq(".", alias($.identifier, $.field_identifier)))),
          ),
        ms_declspec_modifier: ($, original) =>
          change_inside(original, it =>
            it.name === "identifier" ? choice(it, alias($.macro_in_string, $.call_expression)) : it,
          ),

        // `"a" FOO(b) "c"`
        concatenated_string: $ => {
          const string = choice($.string_literal, ...(is_cpp ? [$.raw_string_literal] : []));
          const piece = choice(string, $.identifier, alias($.macro_in_string, $.call_expression));

          return prec.right(
            seq(choice(seq(choice($.identifier, $.call_expression), string), seq(string, piece)), repeat(piece)),
          );
        },
        macro_in_string: $ => call($, $.identifier),

        ms_call_modifier: (_, original) => choice(original, ...CONVENTIONS),
      },
    },
  );
}
