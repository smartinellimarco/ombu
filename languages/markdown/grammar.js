// A text can end without a line break: a comment that documents, or the line being typed

const line_end = $ => choice($._newline, $._eof);

const heading = level => $ => prec(1, seq($[`atx_h${level}_marker`], optional($._atx_heading_content), line_end($)));

const fence = kind => $ =>
  prec.right(
    seq(
      alias($[`_fenced_code_block_start_${kind}`], $.fenced_code_block_delimiter),
      optional($._whitespace),
      optional(field("info_string", $.info_string)),
      line_end($),
      optional($.code_fence_content),
      optional(
        seq(alias($[`_fenced_code_block_end_${kind}`], $.fenced_code_block_delimiter), $._close_block, line_end($)),
      ),
      $._block_close,
    ),
  );

module.exports = grammar(upstream, {
  name: "markdown",

  rules: {
    _atx_heading1: heading(1),
    _atx_heading2: heading(2),
    _atx_heading3: heading(3),
    _atx_heading4: heading(4),
    _atx_heading5: heading(5),
    _atx_heading6: heading(6),
    fenced_code_block: $ => choice(fence("backtick")($), fence("tilde")($)),
  },
});
