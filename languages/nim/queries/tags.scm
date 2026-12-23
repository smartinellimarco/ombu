(converter_declaration
  name: [
    (identifier) @name
    (accent_quoted) @name
    (exported_symbol
      [
        (identifier)
        (accent_quoted)
      ] @name)
  ]) @definition.function

(func_declaration
  name: [
    (identifier) @name
    (accent_quoted) @name
    (exported_symbol
      [
        (identifier)
        (accent_quoted)
      ] @name)
  ]) @definition.function

(iterator_declaration
  name: [
    (identifier) @name
    (accent_quoted) @name
    (exported_symbol
      [
        (identifier)
        (accent_quoted)
      ] @name)
  ]) @definition.function

(proc_declaration
  name: [
    (identifier) @name
    (accent_quoted) @name
    (exported_symbol
      [
        (identifier)
        (accent_quoted)
      ] @name)
  ]) @definition.function

(method_declaration
  name: [
    (identifier) @name
    (accent_quoted) @name
    (exported_symbol
      [
        (identifier)
        (accent_quoted)
      ] @name)
  ]) @definition.method

(template_declaration
  name: [
    (identifier) @name
    (accent_quoted) @name
    (exported_symbol
      [
        (identifier)
        (accent_quoted)
      ] @name)
  ]) @definition.macro

(macro_declaration
  name: [
    (identifier) @name
    (accent_quoted) @name
    (exported_symbol
      [
        (identifier)
        (accent_quoted)
      ] @name)
  ]) @definition.macro

(type_declaration
  (type_symbol_declaration
    name: [
      (identifier) @name
      (accent_quoted) @name
      (exported_symbol
        [
          (identifier)
          (accent_quoted)
        ] @name)
    ])) @definition.type

(const_section
  (variable_declaration
    (symbol_declaration_list
      (symbol_declaration
        name: [
          (identifier) @name
          (accent_quoted) @name
          (exported_symbol
            [
              (identifier)
              (accent_quoted)
            ] @name)
        ]))) @definition.constant)
