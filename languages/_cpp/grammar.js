// inherits: _c

function with_cpp_macros(upstream) {
  return grammar(with_macros(upstream), {
    name: upstream.grammar.name,

    // `_modifiers` holds what goes before a constructor too, so nothing is left to choose
    conflicts: ($, original) => [
      ...original.filter(it => !it.some(({ name }) => name === "_constructor_specifiers")),
      [$.parameter_list, $.plain_argument_list],
      [$._declarator, $.reference_with_value],
      [$._declarator, $.pointer_with_value],
      [$.template_function, $.destructor_name],
      [$.expression, $.template_function, $.template_type, $.destructor_name],
      [$.expression, $.destructor_name],
      [$._type_declarator, $.type_specifier],
      [$._type_declarator, $.sized_type_specifier],
      [$._class_name, $.type_specifier, $.compound_literal_expression],
      [$._class_name, $.type_specifier, $.call_expression],
      [$._class_name, $.type_specifier],
      [$.type_specifier, $.compound_literal_expression],
      [$._declarator, $.macro_words],
      [$.concatenated_string, $.expression, $.type_specifier],
      [$._string, $.concatenated_string],
      [$._binary_fold_operator, $.macro_arguments],
      [$._fold_operator, $.macro_arguments],
      [$._binary_fold_operator, $._fold_operator, $.macro_arguments],
      [$._constructor_name, $.type_specifier],
      [$._constructor_name, $.expression],
      [$._constructor_name, $.expression, $.type_specifier],
    ],

    rules: {
      // A constructor goes in a namespace or a class. In a function `a(b)` is a call.
      _block_item: (_, original) => without(original, OUT_OF_FUNCTIONS),
      declaration_list: ($, original) =>
        change_inside(original, it => (it.name === "_block_item" ? $._top_level_item : it)),

      // `void a(int) = delete;` out of a class
      function_definition: ($, original) =>
        change_inside(original, it =>
          it.name === "body" ? choice(it, $.default_method_clause, $.delete_method_clause) : it,
        ),

      // `extern template class a<1>;`
      template_instantiation: $ =>
        prec(
          1,
          seq(
            optional("extern"),
            "template",
            choice(
              seq($._declaration_specifiers, optional(field("declarator", $._declarator))),
              field("declarator", $._declarator),
            ),
            ";",
          ),
        ),
      export_declaration: $ =>
        seq(
          "export",
          choice(
            $._empty_declaration,
            $.alias_declaration,
            $.concept_definition,
            $.declaration,
            $.declaration_list,
            $.function_definition,
            $.import_declaration,
            $.namespace_alias_definition,
            $.namespace_definition,
            $.template_declaration,
            $.template_instantiation,
            $.type_definition,
            $.using_declaration,
          ),
        ),

      _declaration_modifiers: ($, original) => choice(original, $.explicit_function_specifier),
      ...with_modifiers([
        "constructor_or_destructor_declaration",
        "constructor_or_destructor_definition",
        "operator_cast_declaration",
        "operator_cast_definition",
      ]),

      // Its name has no type before it, so what follows the name isn't a macro
      constructor_declarator: $ =>
        prec.dynamic(
          1,
          seq(
            field("declarator", $._constructor_name),
            $._function_declarator_seq,
          ),
        ),

      _constructor_name: $ => choice($.destructor_name, $.identifier, $.qualified_identifier, $.template_function),

      // `void a() const FOO noexcept FOO(1) override -> int FOO`
      _function_declarator_seq: $ => {
        const after = choice(
          $.attribute_declaration,
          $.attribute_specifier,
          $.gnu_asm_expression,
          $.noexcept,
          $.ref_qualifier,
          $.throw_specifier,
          $.type_qualifier,
          $.virtual_specifier,
          alias($.macro_after_name, $.macro_modifier),
        );

        return prec.right(
          seq(
            field("parameters", $.parameter_list),
            repeat(after),
            optional(seq($.trailing_return_type, repeat(after))),
            optional($.requires_clause),
          ),
        );
      },

      // `int a(int b)` is a function: what a variable starts with has no types
      init_declarator: ($, original) => {
        const value = field("value", alias($.plain_argument_list, $.argument_list));

        return choice(
          change_inside(original, it => (it.name === "argument_list" ? alias($.plain_argument_list, $.argument_list) : it)),
          seq(field("declarator", alias($.pointer_with_value, $.pointer_declarator)), value),
          seq(field("declarator", alias($.reference_with_value, $.reference_declarator)), value),
        );
      },
      // `int &a(b)`, where the `(` isn't of a function
      pointer_with_value: $ => seq("*", field("declarator", $.identifier)),
      reference_with_value: $ => seq(choice("&", "&&"), $.identifier),
      plain_argument_list: _ => upstream.grammar.rules.argument_list,
      // Nothing is an `_in_parameters`: with it the scanner knows that `a(b) * c` can be what a variable has
      parameter_list: ($, original) =>
        change_inside(original, it => (it.name === "parameter_declaration" ? choice(it, $._in_parameters) : it)),

      // `class [[a]] FOO alignas(1) b`
      _class_declaration: $ =>
        seq(
          repeat(
            choice(
              $.alignas_qualifier,
              $.attribute_declaration,
              $.attribute_specifier,
              $.ms_declspec_modifier,
              alias($.macro_before_tag, $.macro_modifier),
            ),
          ),
          $._class_declaration_item,
        ),

      // `[[a, b,]]`
      attribute_declaration: ($, original) =>
        change_inside(original, it =>
          it.type === "SEQ" && it.members.at(-1).value === "]]"
            ? { ...it, members: it.members.toSpliced(-1, 0, optional(",")) }
            : it,
        ),

      // What a type has after its name is a chain, each rule with what is left. With all of it in one rule the
      // parser would have states for every mix of what can be missing.
      _class_declaration_item: $ => with_name($, $._after_class_name),
      _after_class_name: $ => prec.right(seq(optional($.virtual_specifier), $._bases_and_body)),
      _bases_and_body: $ => prec.right(seq(optional($.base_class_clause), $._class_body)),
      _class_body: $ => body_of_tag($, $.field_declaration_list),

      // `enum class [[a]] FOO b`, `enum : int { a }`
      enum_specifier: $ => choice(seq($._enum_start, with_name($, $._after_enum_name)), macro_enum($)),
      _enum_start: $ =>
        seq(
          "enum",
          optional(choice("class", "struct")),
          repeat(choice($.attribute_declaration, alias($.macro_before_tag, $.macro_modifier))),
        ),
      _after_enum_name: $ => prec.right(choice($._enum_body, seq($._enum_base_clause, optional($._enum_body)))),
      _enum_body: $ => body_of_tag($, $.enumerator_list),

      // In `if (a(b) * c)` there isn't a declaration
      condition_clause: ($, original) =>
        change_inside(original, it => (it.name === "expression" ? choice(it, $._in_expression) : it)),

      // `for (; int a = b;)`
      _for_statement_body: ($, original) =>
        change_inside(original, it =>
          it.name === "condition" ? choice(it, field("condition", alias($.condition_declaration, $.declaration))) : it,
        ),

      // `a.operator b()`, `a->*b`, `a->T::~T()`, `a.*(b)`
      field_expression: ($, original) =>
        choice(
          change_inside(original, it => {
            if (it.name === "operator_name") {
              return choice(it, $.operator_cast);
            }

            return it.value === "->" ? choice(it, "->*") : it;
          }),
          prec(
            16,
            seq(
              field("argument", $.expression),
              field("operator", choice("->*", ".*")),
              field("field", $.parenthesized_expression),
            ),
          ),
        ),
      qualified_field_identifier: ($, original) =>
        change_inside(original, it => (it.name === "template_method" ? choice(it, $.destructor_name) : it)),

      // `void a(const b * = c)`, `template <typename A = const B *>`, `decltype(a, b)`
      optional_parameter_declaration: ($, original) =>
        change_inside(original, it => {
          if (it.name === "expression") {
            return choice(it, $.initializer_list);
          }

          return it.name === "abstract_reference_declarator" ? $._abstract_declarator : it;
        }),
      optional_type_parameter_declaration: ($, original) =>
        change_inside(original, it => (it.name === "type_specifier" ? $.type_descriptor : it)),
      // `typedef void (a::*b)() const;`
      function_type_declarator: $ => prec(1, seq(field("declarator", $._type_declarator), $._function_declarator_seq)),

      // `extern "C" typedef int a;`
      linkage_specification: ($, original) =>
        change_inside(original, it => (it.name === "declaration_list" ? choice(it, $.type_definition) : it)),

      // `struct a : decltype(b) {}`
      base_class_clause: ($, original) =>
        change_inside(original, it => (it.name === "_class_name" ? choice(it, $.decltype) : it)),

      decltype: $ => seq("decltype", "(", choice($.expression, $.comma_expression), ")"),

      // `using a::b INLINE;`
      _using_id_expression: ($, original) =>
        change_inside(original, it =>
          it.name === "qualified_identifier" ? seq(it, repeat(alias($.macro_after_name, $.macro_modifier))) : it,
        ),

      // `A... a [[b]]`
      variadic_parameter_declaration: ($, original) => prec.right(seq(original, repeat($.attribute_declaration))),

      // `(a = 1, b = 2)`
      parenthesized_expression: ($, original) =>
        choice(original, seq("(", alias($.comma_after_assignment, $.comma_expression), ")")),
      comma_after_assignment: $ =>
        seq(
          field("left", alias($._assignment_expression_lhs, $.assignment_expression)),
          ",",
          field("right", choice($.expression, $.comma_expression)),
        ),

      // `a.~A<b>()`
      destructor_name: ($, original) =>
        change_inside(original, it =>
          it.name === "identifier" ? prec.right(seq(it, optional($.template_argument_list))) : it,
        ),

      // `a ? b : throw c`, `FOO(throw a)`
      conditional_expression: ($, original) =>
        change_inside(original, it => (it.name === "alternative" ? choice(it, field("alternative", $.throw_expression)) : it)),
      argument_list: ($, original) =>
        change_inside(original, it => (it.name === "macro_words" ? choice(it, $.throw_expression) : it)),
      throw_expression: $ => prec.right(seq("throw", optional($.expression))),

      // `long(a)`, `unsigned{1}`, `typename A::b{}`, `operator()<a>(b)`
      compound_literal_expression: with_any_type,
      call_expression: ($, original) =>
        choice(
          with_any_type($, original),
          prec(
            15,
            seq(
              field("function", choice($.operator_name, alias($.template_operator, $.template_method))),
              field("arguments", $.argument_list),
            ),
          ),
        ),
      template_operator: $ => seq(field("name", $.operator_name), field("arguments", $.template_argument_list)),

      // What can be a type and an expression is a type
      // https://eel.is/c++draft/temp.arg#general-3
      template_argument_list: ($, original) =>
        change_inside(original, it => (it.name === "expression" ? $._template_argument : it)),
      _template_argument: $ => choice($.binary_expression, ...only_expressions(upstream.grammar.rules)),

      // `a (b::*)(c)`, `a b::*c`
      // https://eel.is/c++draft/dcl.mptr
      ...with_pointers_to_members({
        _abstract_declarator: "abstract_pointer_declarator",
        _declarator: "pointer_declarator",
        _field_declarator: "pointer_field_declarator",
        _type_declarator: "pointer_type_declarator",
      }),
      qualified_identifier: ($, original) =>
        change_inside(original, it =>
          it.type === "CHOICE" ? { ...it, members: it.members.filter(({ name }) => name !== "pointer_type_declarator") } : it,
        ),

      // `[](a b) FOO {}`
      lambda_declarator: ($, original) =>
        insert_after(original, it => it.name === "parameters", repeat(alias($.macro_after_name, $.macro_modifier))),


      // `using a FOO = b;`
      alias_declaration: ($, original) =>
        insert_after(original, it => it.name === "name", repeat(alias($.macro_after_name, $.macro_modifier))),

      // `template <typename A, FOO(A)>`
      template_parameter_list: ($, original) =>
        change_inside(original, it =>
          it.name === "parameter_declaration" ? choice(it, alias($.macro_as_parameter, $.call_expression)) : it,
        ),
      macro_as_parameter: $ => call_of_macro($, $._as_parameter),

      // https://doc.qt.io/qt-6/signalsandslots.html
      access_specifier: ($, original) =>
        choice(
          original,
          seq(choice("private", "protected", "public"), choice("Q_SLOTS", "slots")),
          "Q_SIGNALS",
          "signals",
        ),
    },
  });
}

const with_pointers_to_members = pointers =>
  Object.fromEntries(
    Object.entries(pointers).flatMap(([declarator, pointer]) => {
      const member = `_member_${pointer}`;
      const name = pointer.replace(/_(field|type)/, "");

      return [
        [declarator, ($, original) => choice(original, alias($[member], $.qualified_identifier))],
        [
          member,
          $ =>
            seq(
              $._scope_resolution,
              field("name", choice(alias($[pointer], $[name]), alias($[member], $.qualified_identifier))),
            ),
        ],
      ];
    }),
  );

// What a file and a class have, and a function doesn't
const OUT_OF_FUNCTIONS = [
  "constructor_or_destructor_definition",
  "operator_cast_declaration",
  "operator_cast_definition",
];

const without = (rule, names) => ({
  ...rule,
  members: rule.members.filter(it => !names.includes(it.content?.name)),
});

const with_name = ($, rest) =>
  prec.right(
    choice(
      rest,
      seq(field("name", choice($._class_name, $.macro_type_specifier)), optional(choice($.attribute_specifier, rest))),
    ),
  );

const body_of_tag = ($, body) =>
  prec.right(
    seq(field("body", body), repeat(alias($.macro_after_body, $.macro_modifier)), optional($.attribute_specifier)),
  );

const with_any_type = ($, original) =>
  change_inside(original, it =>
    it.name === "primitive_type" ? choice(it, $.decltype, $.dependent_type, $.sized_type_specifier) : it,
  );

const TYPES_TOO = ["identifier", "qualified_identifier", "template_function"];

const only_expressions = rules => {
  const choices = rule => (rule.type === "CHOICE" ? rule.members.flatMap(choices) : [rule]);

  return choices(rules._expression_not_binary).filter(it => !TYPES_TOO.includes(it.name));
};

const with_modifiers = names =>
  Object.fromEntries(
    names.map(name => [
      name,
      ($, original) =>
        change_inside(original, it => {
          if (it.name === "function_declarator") {
            return alias($.constructor_declarator, it);
          }

          return it.type === "REPEAT" && it.content.name === "_constructor_specifiers" ? optional($._modifiers) : it;
        }),
    ]),
  );
