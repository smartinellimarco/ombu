// The tags of EEx, for what is written with them. Before each one the scanner says what its code does: opens a
// block, goes on with it, closes it, or none of them.
//
// https://hexdocs.pm/eex/EEx.html
// https://github.com/elixir-lang/elixir/blob/main/lib/eex/lib/eex/compiler.ex

const externals_of_eex = $ => [$._is_alone, $._is_start, $._is_middle, $._is_end, $.expression_value, $._recovery];

const tag = ($, does) =>
  seq(does, choice("<%", "<%=", "<%/", "<%|"), optional($.expression_value), "%>");

const rules_of_eex = {
  directive: $ => tag($, $._is_alone),

  // <%= if @a do %> <% else %> <% end %>, and one that isn't closed yet goes on to the end

  block: $ => prec.right(seq($.start_block, repeat($._node), repeat($.subblock), optional($.end_block))),

  start_block: $ => tag($, $._is_start),

  subblock: $ => prec.right(seq($.start_subblock, repeat($._node))),

  start_subblock: $ => tag($, $._is_middle),

  end_block: $ => tag($, $._is_end),
};

const comment_of_eex = choice(/<%#([^%]|%+[^%>])*%+>/, /<%!--([^-]|-[^-]|--+[^-%]|--+%[^>])*--+%>/);

module.exports = { externals_of_eex, rules_of_eex, comment_of_eex };
