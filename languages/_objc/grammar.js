// inherits: _c
// What Objective-C adds to C or to C++: classes, protocols, messages, blocks and literals.
//
// https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC
// https://clang.llvm.org/docs/ObjectiveCLiterals.html
// https://clang.llvm.org/docs/BlockLanguageSpec.html

// The ones of a type go anywhere C has them, and the ones of a method only where its types start
const QUALIFIERS_OF_TYPES = [
  "_Nonnull", "_Null_unspecified", "_Nullable", "_Nullable_result", "__autoreleasing", "__block", "__bridge",
  "__bridge_retained", "__bridge_transfer", "__kindof", "__nonnull", "__null_unspecified", "__nullable", "__strong",
  "__unsafe_unretained", "__weak",
];

const QUALIFIERS_OF_METHODS = [
  "bycopy", "byref", "in", "inout", "nonnull", "null_unspecified", "nullable", "oneway", "out",
];

const OF_FIELDS = "_in_field_declaration_list";
const OF_CLASSES = "_in_class";

const list_of = rule => seq(rule, repeat(seq(",", rule)));

// The conditionals between the fields of a struct, for what a class has
const conditionals_of_classes = rules =>
  Object.fromEntries(
    Object.keys(rules)
      .filter(name => name.endsWith(OF_FIELDS))
      .map(name => [
        name.replace(OF_FIELDS, OF_CLASSES),
        (_, original) =>
          change_inside(original ?? rules[name], it => {
            if (it.name === "_field_declaration_list_item") {
              return { ...it, name: "_class_item" };
            }

            return it.name?.endsWith(OF_FIELDS) ? { ...it, name: it.name.replace(OF_FIELDS, OF_CLASSES) } : it;
          }),
      ]),
  );

// `^a` goes where `*a` does
const block_pointers = rules =>
  Object.fromEntries(
    ["abstract_pointer_declarator", "pointer_declarator", "pointer_field_declarator", "pointer_type_declarator"]
      .filter(name => name in rules)
      .map(name => [
        name.replace("pointer", "block_pointer"),
        () => change_inside(rules[name], it => (it.value === "*" ? { ...it, value: "^" } : it)),
      ]),
  );

function with_objc(base) {
  const { rules } = base.grammar;
  const is_cpp = "class_specifier" in rules;

  return grammar(base, {
    name: "objc",

    conflicts: ($, original) => [
      ...original,
      [$.expression, $.type_specifier, $.class_implementation],
      [$.expression, $.type_specifier, $.class_interface],
      [$._top_level_expression_statement, $.protocol_forward_declaration],
      [$.cast_expression, $.method_type],
      [$.parameter_declaration, $.attributed_declarator],
      [$.expression, $.method_parameter],
      [$.initializer_pair, $.selector_name, $.method_parameter],
      [$.method_parameter, $.selector_name],
      [$._name_of_class, $.macro_as_class],
      [$._string, $.concatenated_string],
      [$.method_definition],
      [$.method_declaration, $.method_definition],
      [$.expression, $._method],
      [$.initializer_pair, $.selector_name],
      [$.parameter_declaration],
      ...(is_cpp ? [] : [[$.expression, $.generic_specifier]]),
    ],

    rules: {
      // A method goes alone in the example of a comment
      _top_level_item: ($, original) =>
        choice(original, $._objc_item, $.method_declaration, $.method_definition),
      _block_item: ($, original) => choice(original, $._objc_item),
      _objc_item: $ =>
        choice(
          $.class_declaration,
          $.class_implementation,
          $.class_interface,
          $.compatibility_alias_declaration,
          $.module_import,
          $.protocol_declaration,
          $.protocol_forward_declaration,
        ),

      // `#import <a.h>`, `@import A.B;`
      preproc_include: ($, original) =>
        change_inside(original, it => (it.value === "#include" ? choice(it, alias(/#[ \t]*import/, "#import")) : it)),
      module_import: $ => seq("@import", field("path", seq($.identifier, repeat(seq(".", $.identifier)))), ";"),

      compatibility_alias_declaration: $ =>
        seq("@compatibility_alias", field("alias", $.identifier), field("class", $.identifier), ";"),

      class_declaration: $ => seq("@class", list_of(seq($._name_of_class, optional($.type_parameters))), ";"),
      // `FOO(NSArray, A)` too
      _name_of_class: $ => choice($.identifier, prec.dynamic(-1, alias($.macro_as_class, $.call_expression))),
      macro_as_class: $ => seq(field("function", $.identifier), field("arguments", $.argument_list)),
      protocol_forward_declaration: $ => seq(optional($._modifiers), "@protocol", list_of($.identifier), ";"),

      protocol_declaration: $ =>
        seq(
          optional($._modifiers),
          "@protocol",
          field("name", $.identifier),
          optional($.protocol_reference_list),
          repeat($._class_item),
          "@end",
        ),
      protocol_reference_list: $ => seq("<", list_of($.identifier), ">"),

      class_interface: $ =>
        seq(
          optional($._modifiers),
          "@interface",
          field("name", $._name_of_class),
          repeat($.type_parameters),
          optional(
            seq(
              choice(
                seq(":", field("superclass", $._name_of_class)),
                seq("(", field("category", optional($.identifier)), ")"),
              ),
              repeat($.type_parameters),
            ),
          ),
          optional($.instance_variables),
          repeat($._class_item),
          "@end",
        ),

      class_implementation: $ =>
        seq(
          optional($._modifiers),
          "@implementation",
          field("name", $._name_of_class),
          optional(
            choice(seq(":", field("superclass", $.identifier)), seq("(", field("category", $.identifier), ")")),
          ),
          optional($.instance_variables),
          repeat($._class_item),
          "@end",
        ),

      // `<__covariant A : id<B>, C>`. The protocols of a class with no superclass look the same.
      type_parameters: $ =>
        seq(
          "<",
          list_of(
            seq(optional(choice("__contravariant", "__covariant")), $.type_descriptor, optional(seq(":", $.type_descriptor))),
          ),
          ">",
        ),

      instance_variables: $ => seq("{", repeat($._field_declaration_list_item), "}"),
      _field_declaration_list_item: ($, original) => choice(original, $.visibility_specification),
      visibility_specification: _ => choice("@package", "@private", "@protected", "@public"),

      _class_item: $ =>
        choice(
          $._empty_declaration,
          $.declaration,
          $.function_definition,
          $.macro_definition,
          $.method_declaration,
          $.method_definition,
          $.preproc_call,
          $.preproc_def,
          $.preproc_function_def,
          $.preproc_include,
          $.property_declaration,
          $.property_implementation,
          $.type_definition,
          alias($._top_level_expression_statement, $.expression_statement),
          ...Object.keys(rules)
            .filter(name => ["preproc_if", "preproc_ifdef"].some(it => name === it + OF_FIELDS))
            .map(name => alias($[name.replace(OF_FIELDS, OF_CLASSES)], $[name.replace(OF_FIELDS, "")])),
          "@optional",
          "@required",
        ),
      ...conditionals_of_classes(rules),

      // `@property (nonatomic, getter=isA) BOOL a;`
      property_declaration: $ =>
        seq("@property", optional($.property_attributes_declaration), $.field_declaration),
      property_attributes_declaration: $ => seq("(", optional(list_of($.property_attribute)), ")"),
      property_attribute: $ =>
        seq(
          field("name", $.identifier),
          optional(seq("=", field("value", choice($.identifier, alias($.selector_name, $.method_identifier))))),
        ),
      property_implementation: $ =>
        seq(
          choice("@dynamic", "@synthesize"),
          optional(seq("(", "class", ")")),
          list_of(seq($.identifier, optional(seq("=", $.identifier)))),
          ";",
        ),

      // `- (void)a:(int)b c:(int)d, ...;`
      method_declaration: $ => prec.right(seq($._method, repeat1(";"))),
      method_definition: $ => seq($._method, optional(";"), field("body", $.compound_statement), optional(";")),
      _method: $ =>
        seq(
          choice("+", "-"),
          optional($.method_type),
          repeat(choice($._attribute, alias($.macro_before_method, $.macro_modifier))),
          choice($.identifier, $._parts_of_method),
          repeat(seq(",", choice("...", $.parameter_declaration))),
          repeat(choice($._attribute, alias($.macro_after_method, $.macro_modifier))),
        ),
      _parts_of_method: $ => repeat1(seq(optional($.identifier), $.method_parameter)),
      method_parameter: $ =>
        seq(
          ":",
          optional($.method_type),
          repeat(choice($._attribute, $.type_qualifier, alias($.macro_before_parameter, $.macro_modifier))),
          field("name", $.identifier),
        ),
      // In a macro `-(a)b` is a cast up to the `:` after it
      method_type: $ =>
        prec(
          rules.cast_expression.value,
          seq(
            "(",
            repeat($.protocol_qualifier),
            // Nothing is an `_in_method_type`: with it the scanner knows that `(FOO(a))` is a type
            choice($.type_descriptor, $._in_method_type),
            ")",
          ),
        ),
      protocol_qualifier: _ => choice(...QUALIFIERS_OF_METHODS),
      macro_after_method: $ => macro($, $._after_method),
      macro_before_method: $ => macro($, $._before_method),
      macro_before_parameter: $ => macro($, $._before_parameter),
      _attribute: $ => choice($.attribute_declaration, $.attribute_specifier),

      // `NSArray<A *> *a`, `id<B> b`. In C++ it's a template.
      ...(!is_cpp && {
        type_specifier: ($, original) => choice(original, $.generic_specifier),
        generic_specifier: $ =>
          prec.right(seq(field("name", $._type_identifier), repeat1(field("arguments", $.type_arguments)))),
        type_arguments: $ => seq("<", list_of($.type_descriptor), ">"),
      }),
      type_qualifier: (_, original) => choice(original, ...QUALIFIERS_OF_TYPES),

      ...block_pointers(rules),
      _abstract_declarator: ($, original) => choice(original, $.abstract_block_pointer_declarator),
      _declarator: ($, original) => choice(original, $.block_pointer_declarator),
      _field_declarator: ($, original) =>
        choice(original, alias($.block_pointer_field_declarator, $.block_pointer_declarator)),
      _type_declarator: ($, original) =>
        choice(original, alias($.block_pointer_type_declarator, $.block_pointer_declarator)),

      // `@onExit { ... };`
      macro_statement: ($, original) =>
        choice(original, seq("@", field("macro", $.identifier), field("body", $.compound_statement))),

      _non_case_statement: ($, original) =>
        choice(original, $.autoreleasepool_statement, $.objc_throw_statement, $.objc_try_statement, $.synchronized_statement),
      autoreleasepool_statement: $ => seq("@autoreleasepool", field("body", $.compound_statement)),
      synchronized_statement: $ =>
        seq("@synchronized", field("value", $.parenthesized_expression), field("body", $.compound_statement)),
      objc_throw_statement: $ => seq("@throw", optional($.expression), ";"),
      objc_try_statement: $ =>
        prec.right(
          seq(
            "@try",
            field("body", $.compound_statement),
            repeat(alias($.objc_catch_clause, $.catch_clause)),
            optional($.finally_clause),
          ),
        ),
      objc_catch_clause: $ =>
        seq(
          "@catch",
          optional(seq("(", choice("...", $.parameter_declaration), ")")),
          field("body", $.compound_statement),
        ),
      finally_clause: $ => seq("@finally", field("body", $.compound_statement)),

      // `for (A *a in b)`
      for_statement: ($, original) =>
        choice(
          original,
          seq(
            "for",
            "(",
            choice(seq($._declaration_specifiers, field("declarator", $._declarator)), field("left", $.expression)),
            "in",
            field("right", $.expression),
            ")",
            field("body", $.statement),
          ),
        ),

      _expression_not_binary: ($, original) =>
        choice(
          original,
          $.array_literal,
          $.at_expression,
          $.available_expression,
          $.block_literal,
          $.dictionary_literal,
          $.encode_expression,
          $.message_expression,
          $.protocol_expression,
          $.selector_expression,
        ),

      // `NS_SWIFT_NAME(a(b:c:))`, `RCT_EXPORT_METHOD(a:(int)b c:(int)d)`
      argument_list: ($, original) =>
        change_inside(original, it =>
          it.name === "macro_words"
            ? choice(it, alias($.selector_name, $.method_identifier), alias($.macro_method, $.method_declaration))
            : it,
        ),
      macro_method: $ => seq(optional(choice("+", "-")), optional($.method_type), $._parts_of_method),
      // In `[a b:"c" d` the name is more of the string or of the call
      _string: (_, original) => original.content ?? original,
      _preproc_token: (_, original) => choice(original, "@", /@[a-z]+/),

      // `[a b]`, `[a b:c d:e, f]`
      message_expression: $ =>
        seq(
          "[",
          field("receiver", is_cpp ? $.expression : choice($.expression, $.generic_specifier)),
          choice(
            field("method", $.identifier),
            repeat1(seq(optional(field("method", $.identifier)), ":", $._message_argument)),
          ),
          repeat(seq(",", $._message_argument)),
          "]",
        ),
      _message_argument: $ => choice($.expression, $.initializer_list),

      // `^(int a) { ... }`, `^BOOL (int a) { ... }`
      block_literal: $ =>
        seq(
          "^",
          optional(seq($._declaration_specifiers, repeat(choice("*", $.type_qualifier)))),
          optional(seq(field("parameters", $.parameter_list), repeat($._attribute))),
          field("body", $.compound_statement),
        ),

      array_literal: $ => seq("@", "[", optional(seq(list_of($.expression), optional(","))), "]"),
      dictionary_literal: $ => seq("@", "{", optional(seq(list_of($.dictionary_pair), optional(","))), "}"),
      dictionary_pair: $ => seq(field("key", $.expression), ":", field("value", $.expression)),
      string_literal: (_, original) =>
        change_inside(original, it =>
          it.type === "CHOICE" && it.members.some(({ value }) => value === '"') ? choice('@"', it) : it,
        ),

      // `@1`, `@(a)`, `@YES`, and `@weakify(a)`, a macro
      at_expression: $ =>
        prec.right(
          seq(
            "@",
            choice(
              $.char_literal,
              $.false,
              $.identifier,
              $.number_literal,
              $.parenthesized_expression,
              $.true,
              ...(is_cpp ? [$.raw_string_literal] : []),
              alias($.macro_in_string, $.call_expression),
              seq(choice("+", "-"), $.number_literal),
            ),
          ),
        ),

      selector_expression: $ =>
        seq("@selector", "(", field("name", choice($.identifier, alias($.selector_name, $.method_identifier))), ")"),
      selector_name: $ => repeat1(seq(optional($.identifier), ":")),
      protocol_expression: $ => seq("@protocol", "(", field("name", $.identifier), ")"),
      encode_expression: $ => seq("@encode", "(", field("type", $.type_descriptor), ")"),
      available_expression: $ =>
        seq(choice("@available", "__builtin_available"), "(", list_of(choice("*", seq($.identifier, $.number_literal))), ")"),

      // `[[a b] c]` starts as `[[a]]` does
      attribute_declaration: ($, original) =>
        change_inside(original, it => {
          const twice = { "[[": alias($._attribute_start, "[["), "]]": seq("]", "]") };

          return twice[it.value] ?? it;
        }),
    },
  });
}
