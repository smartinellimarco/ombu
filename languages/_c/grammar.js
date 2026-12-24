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
  "_after_body", "_after_method", "_after_name", "_alone", "_as_declaration", "_as_enum", "_as_parameter",
  "_as_type", "_before_method", "_before_name", "_before_parameter", "_before_pointer", "_before_tag",
  "_before_type", "_in_expression", "_in_if", "_in_list", "_in_method_type", "_in_parameters", "_in_type",
  "_with_block", "_with_body",
];

const TAGS = ["class_specifier", "enum_specifier", "struct_specifier", "union_specifier"];

// The rules that are a list of items
const LISTS = ["compound_statement", "declaration_list", "field_declaration_list", "translation_unit"];

// `FOO(+=, a)`
const SIGNS = [
  "!", "!=", "%", "%=", "&", "&&", "&=", "*", "*=", "+", "++", "+=", "-", "--", "-=", "/", "/=", "<", "<<", "<<=",
  "<=", "=", "==", ">", ">=", ">>", ">>=", "^", "^=", "|", "|=", "||", "~",
];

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

  return [...signs];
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
          with_macro_after_body($, original),
          it => ["enum", "struct", "union"].includes(it.value),
          repeat(alias($.macro_before_tag, $.macro_modifier)),
        );

        return name === "enum_specifier" ? choice(with_macros, macro_enum($)) : with_macros;
      },
    ]),
  );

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
              ? choice(it, $.attribute_specifier, alias($.macro_before_name, $.macro_modifier))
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

const with_macro_after = (name, declarator) => ({
  [name]: $ =>
    prec.right(seq($[declarator], repeat1(choice($.attribute_declaration, alias($.macro_after_name, $.macro_modifier))))),
});

const arguments_of = ($, original, is_cpp) => {
  const argument = choice(
    original,
    // Nothing is an `_in_expression`: with it the scanner knows that `a(b) * c` can be one
    $._in_expression,
    $.initializer_pair,
    $.macro_declaration,
    $.macro_words,
    ...(is_cpp ? [alias($.version, $.number_literal)] : []),
    alias($.macro_arguments, $.argument_list),
    alias($.macro_if, $.if_statement),
    repeat1($.field_designator),
    seq($._modifiers, choice("&", "&&")),
    "...",
    "break",
    "continue",
    "enum",
    "struct",
    "union",
    ...SIGNS,
    seq("return", optional($.expression)),
  );

  return seq("(", optional(argument), repeat(seq(choice(",", ";"), optional(argument))), ")");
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
        $._recovering,
        ...original,
      ],

      extras: ($, original) => [...original, $.preproc_line, $.preproc_rest],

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

        _preproc_token: $ =>
          prec.right(
            choice(
              ...signs,
              $.char_literal,
              $.identifier,
              $.number_literal,
              $.primitive_type,
              $.string_literal,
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

        // `int a __attribute__((b)), c;`, `static FOO(a, b) = 1;`, `FOO(a) = { 1 };`, `static FOO(a)`, `auto a = 1;`
        declaration: ($, original) =>
          choice(
            insert_after(
              original,
              it => it.members?.[0].name === "gnu_asm_expression",
              repeat($.attribute_specifier),
            ),
            prec.right(
              seq(
                optional($._modifiers),
                field("declarator", alias($.macro_as_declaration, $.call_expression)),
                repeat(alias($.macro_after_name, $.macro_modifier)),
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

        ...with_macro_after("attributed_declarator", "_declarator"),
        ...with_macro_after("attributed_field_declarator", "_field_declarator"),
        ...with_macro_after("attributed_type_declarator", "_type_declarator"),

        // The grammar of C++ has one rule for `class`, `struct` and `union`
        ...(!is_cpp && with_macros_in_tag()),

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
            repeat(alias($.macro_after_name, $.macro_modifier)),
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

        // What a macro stands for, `#define A (b + 1)`, is read as a program too
        translation_unit: ($, original) =>
          seq(original, optional(choice($.expression, alias($.prototype, $.declaration)))),
        // `int a(int b)`, as the documentation of one says it
        prototype: $ => seq($._declaration_specifiers, field("declarator", $._declarator)),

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

          return prec.dynamic(-20, prec.right(seq($.type_specifier, repeat1(word))));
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
                ),
              ),
              $._modifiers,
            ),
          );
        },

        // What a macro is goes on over its comments, and to where its last line ends
        preproc_arg: _ =>
          token(
            seq(
              /[^\s\/\\]/,
              repeat(
                choice(
                  /[^\/\\\n]/,
                  /\\(.|\r?\n)/,
                  /\/[^*\/\\\n]/,
                  /\/\*([^*]|\*+[^*\/])*\*+\//,
                  /"([^"\\\n]|\\(.|\r?\n))*"/,
                ),
              ),
            ),
          ),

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
          ),
        preproc_qualified_identifier: $ => seq($.identifier, repeat1(seq("::", $.identifier))),

        // `FOO(8.3.0)`
        ...(is_cpp && { version: _ => /\d+\.\d+\.\d+/ }),

        // https://port70.net/~nsz/c/c11/n1570.html#6.4.8, but in C++ the end of one can be of the program
        ...(!is_cpp && { number_literal: _ => token(/\.?[0-9]([eEpP][+-]|'?[0-9a-zA-Z_.])*/) }),

        // `asm(FOO : "a"(b))`
        gnu_asm_expression: ($, original) =>
          change_inside(original, it => (it.name === "assembly_code" ? field(it.name, choice(it.content, $.identifier)) : it)),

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
