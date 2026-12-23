// What objdump writes, GNU's and LLVM's, and what gdb and lldb write of the same thing.
// The scanner says what each line is, as only the whole of it tells: `scanner.c`.
module.exports = grammar({
  name: "objdump",

  externals: $ => [
    $._file_line,
    $._section_line,
    $._contents_line,
    $._title_line,
    $._symbol_line,
    $._dump_line,
    $._module_line,
    $._instruction_line,
    $._relocation_line,
    $._memory_line,
    $._dumped_line,
    $._location_line,
    $._function_line,
    $._skipped_line,
    $._row_line,
    $._source_line,
    $.path,
    $.symbol_name,
    $.bytes,
    $._dumped_bytes,
    $._recovery,
  ],

  rules: {
    source_file: $ => repeat(choice($._line, $.header, $.section, $.contents, $.table, $.symbol)),

    _line: $ =>
      choice(
        $.instruction_line,
        $.relocation,
        $.memory,
        $.source_location,
        $.function_label,
        $.skipped,
        $.source_line,
      ),

    // `a.out:     file format elf64-x86-64`
    header: $ => seq($._file_line, $.path, ":", "file format", alias($._text, $.format)),

    // `Disassembly of section .text:`
    section: $ =>
      prec.right(
        seq(
          $._section_line,
          "Disassembly of section",
          field("name", alias($._title, $.section_name)),
          ":",
          repeat(choice($._line, $.symbol)),
        ),
      ),

    // `Contents of section .rodata:`
    contents: $ =>
      prec.right(
        seq(
          $._contents_line,
          "Contents of section",
          field("name", alias($._title, $.section_name)),
          ":",
          repeat(alias($._dumped, $.memory)),
        ),
      ),

    // `SYMBOL TABLE:`, with its rows up to a blank line
    table: $ => prec.right(seq($._title_line, field("title", alias($._text, $.title)), repeat($.row))),

    row: $ =>
      prec.right(
        seq(
          $._row_line,
          repeat1(choice(alias($._long_address, $.address), $.number, $.section_name, $.relocation_type, $._cell)),
        ),
      ),

    // `0000000000401000 <main>:`, and the ways of gdb and of lldb
    symbol: $ =>
      prec.right(
        seq(
          choice(
            seq($._symbol_line, $.address, $.location, optional($.file_offset)),
            seq($._dump_line, "Dump of assembler code for function", field("name", alias($._title, $.symbol_name))),
            seq($._module_line, $.module, "`", field("name", alias($._title, $.symbol_name))),
          ),
          ":",
          repeat($._line),
          optional("End of assembler dump."),
        ),
      ),

    // `401004:  48 83 ec 08  sub $0x8,%rsp`
    instruction_line: $ =>
      seq(
        $._instruction_line,
        optional($.marker),
        $.address,
        optional($.location),
        optional(":"),
        optional($.bytes),
        optional(choice($.instruction, $.bad_instruction)),
        optional($.location),
        optional($.file_offset),
        optional($.comment),
      ),

    // Where the program is
    marker: _ => choice("=>", "->"),

    // `401005: R_X86_64_PLT32  puts-0x4`
    relocation: $ =>
      seq($._relocation_line, $.address, ":", $.relocation_type, optional(seq($.symbol_name, optional($._offset)))),

    // `0x7ffc10: 13 d3 ff ff  ....`
    memory: $ => seq($._memory_line, $.address, optional(":"), $.bytes, optional(alias($._text, $.characters))),

    // ` 2000 01000200 68656c6c  ....hell`
    _dumped: $ => seq($._dumped_line, $.address, alias($._dumped_bytes, $.bytes), optional(alias($._text, $.characters))),

    // `/src/main.c:12 (discriminator 3)`
    source_location: $ => seq($._location_line, optional(";"), $.path, ":", $.number, optional($.discriminator)),

    discriminator: $ => seq("(", "discriminator", $.number, ")"),

    // `main():`
    function_label: $ => seq($._function_line, optional(";"), field("name", alias($._title, $.symbol_name)), ":"),

    skipped: $ => seq($._skipped_line, "..."),

    source_line: $ => seq($._source_line, alias($._text, $.source_code)),

    // `<main+0x4>`
    location: $ => seq("<", optional(field("name", $.symbol_name)), optional($._offset), ">"),

    _offset: $ => seq(choice("+", "-"), $.number),

    file_offset: $ => seq("(", "File Offset", ":", $.number, ")"),

    comment: $ => prec.right(seq(choice("#", ";", "@", "//"), repeat(choice($.location, $.number, $._word)))),

    // Tokens

    address: _ => /(0x)?[0-9a-fA-F]+/,

    _long_address: _ => /(0x)?[0-9a-fA-F]{8,16}/,

    number: _ => /-?(0x[0-9a-fA-F]+|[0-9][0-9a-fA-F]*)/,

    section_name: _ => /[.*][\w.$*\-]+/,

    relocation_type: _ => /(R|IMAGE_REL)_\w+|\w+_RELOC_\w+/,

    // What starts a comment has a space after it.
    instruction: _ => {
      const text = /[^\s<#@;\/(]|[#@\/(][^\s\/b]|\(b[^a]/;

      return token(seq(/[^\s:<#@;\/(]/, repeat(seq(/[ \t]*/, choice(text, "(")))));
    },

    bad_instruction: _ => choice("(bad)", "<unknown>", "<UNDEFINED>"),

    module: _ => /[^\s`][^\n`]*/,

    _title: _ => /[^\s;]([^\n]*[^:\s])?/,

    _text: _ => /[^\s]([^\n]*[^\s])?/,

    _word: _ => token(prec(-1, /[^\s<>(]+|[<>(]/)),

    _cell: _ => /[^\s]+/,
  },
});
