// The files of CANopen, https://www.can-cia.org/can-knowledge/canopen/cia306
module.exports = grammar({
  name: "eds",

  extras: $ => [/\s/, $.comment],

  rules: {
    source_file: $ => seq(repeat($.statement), repeat($.section)),

    section: $ => seq("[", $.section_name, "]", repeat($.statement)),

    section_name: _ => /[^\s\[\]][^\r\n\[\]]*/,

    // The value is in the line of the sign.
    statement: $ => seq($.key, alias(/=[ \t]*/, "="), optional($.value)),

    key: _ => /[^\s\[\]=;][^\r\n\[\]=]*/,

    value: _ => token.immediate(/[^\s][^\r\n]*/),

    comment: _ => /;[^\r\n]*/,
  },
});
