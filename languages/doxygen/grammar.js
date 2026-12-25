// The comments of Doxygen: https://www.doxygen.nl/manual/commands.html
//
// A command says what the text after it is, up to the next one, so a comment is a row of commands and
// texts. The lines of `///` can come as one text, with nothing between them, so all that goes to the end
// of its line ends before a `///` too.
const command = names => token(new RegExp(`[\\\\@](${names})`));

const LINE = /[^\s*\/]([^*\/\n]|\*+[^*\/\n]|\/{1,2}[^*\/\n])*/;

module.exports = grammar({
  name: "doxygen",

  extras: $ => [/\s/, $._open, $._margin, $._close],

  rules: {
    document: $ => repeat($._item),

    _open: _ => token(choice(/\/\*[*!]<?/, /\/\/[\/!]<?[ \t]*/)),

    // The star a line starts with. The blank is of it, so what has to have one before it is on the same line.
    _margin: _ => token(/\r?\n[ \t]*\*[ \t]*/),

    _close: _ => token(/\*+\/\s*/),

    _item: $ =>
      choice(
        $.command,
        $.code_block,
        $.diagram,
        $.verbatim,
        $.formula,
        $.text,
        $.reference,
        $.uri,
        $.code_span,
        $.html_tag,
        $.escape_sequence,
      ),

    // Text, by words

    text: $ => prec.right(repeat1(choice($._word, $._sign))),

    _word: _ =>
      token(
        prec(-1, /([^\s\\@`<*\/]|\w@\w)([^\s\\@`<*\/]|\w@\w|\*[^\s*\/]|\/[^\s*\/])*/),
      ),

    _sign: _ => token(prec(-2, /[\\@`<*\/]/)),

    // `name()`, `Class::member` and `#member` are links by themselves.
    reference: _ => token(/(::|#)?~?[A-Za-z_]\w*(::~?[A-Za-z_]\w*)*\(\)|(::|#)~?[A-Za-z_]\w*|[A-Za-z_]\w*(::~?[A-Za-z_]\w*)+/),

    uri: _ => token(/(https?|ftp|mailto):[^\s<>"'`)*]+/),

    code_span: _ => token(choice(/`[^`\n\s]([^`\n]*[^`\n\s])?`/, /``[^`\n]+(`[^`\n]+)*``/)),

    html_tag: _ =>
      token(
        /<\/?(a|b|blockquote|br|center|code|dd|del|details|div|dl|dt|em|h[1-6]|hr|i|img|ins|kbd|li|ol|p|pre|s|small|span|strike|strong|sub|summary|sup|table|tbody|td|tfoot|th|thead|tr|tt|u|ul|var)(\s[^<>\n]*)?\/?>/i,
      ),

    escape_sequence: _ => token(/[\\@]([\\@&$#<>%".?!=|:~]|::|---?)/),

    // Commands, by what they take

    command: $ =>
      choice(
        $._word_command,
        $._param,
        $._value_command,
        $._type_command,
        $._declaration,
        $._label_command,
        $._link_command,
        $._titled,
        $._file_command,
        alias($._member, $.command_name),
        alias($._name, $.command_name),
      ),

    // `@code: text` of a kernel-doc is what the member `code` is, and no block starts there
    _member: _ => token(/@[A-Za-z_]\w*(\.\w+)*:/),

    // `\e word`
    _word_command: $ =>
      prec.right(
        choice(
          seq(alias(command("a|e|em"), $.command_name), optional(alias($._argument, $.emphasis))),
          seq(alias(command("b"), $.command_name), optional(alias($._argument, $.strong))),
          seq(alias(command("c|p"), $.command_name), optional(alias($._argument, $.code))),
        ),
      ),

    // `\param[in] a,b`
    _param: $ =>
      prec.right(
        seq(
          alias(command("param|field"), $.command_name),
          optional($.direction),
          optional(
            seq(
              field("name", $.identifier),
              repeat(seq(token.immediate(","), optional(field("name", $.identifier)))),
            ),
          ),
        ),
      ),

    direction: _ => token(/\[ *(in|out|inout)([ ,]+(in|out))? *\]/),

    identifier: _ => token(choice(/[A-Za-z_$][\w$]*(\.\w+|->\w+)*(\.\.\.)?/, "...")),

    _value_command: $ =>
      prec.right(seq(alias(command("retval"), $.command_name), optional(alias($._argument, $.value)))),

    _type_command: $ =>
      prec.right(
        seq(
          alias(
            command(
              "class|concept|enum|exception|extends|idlexcept|implements|interface|memberof|module|namespace|package|protocol|record|related|relatedalso|relates|relatesalso|struct|throw|throws|tparam|union",
            ),
            $.command_name,
          ),
          optional(alias($._argument, $.type)),
        ),
      ),

    // `\fn int main(int argc, char **argv)`
    _declaration: $ =>
      seq(
        alias(command("def|fn|overload|property|typedef|var"), $.command_name),
        optional(seq($._blank, optional(alias($._rest, $.declaration)))),
      ),

    _label_command: $ =>
      prec.right(
        seq(
          alias(
            command(
              "anchor|cite|cond|copybrief|copydetails|copydoc|elseif|emoji|if|ifnot|ingroup|qualifier|refitem|satisfies|verifies|xrefitem",
            ),
            $.command_name,
          ),
          optional($.options),
          optional(choice(alias($._argument, $.label), $.string)),
        ),
      ),

    // `\ref name "text"`
    _link_command: $ =>
      prec.right(
        seq(
          alias(command("link|ref|subpage"), $.command_name),
          optional(seq(alias($._argument, $.label), optional($.string))),
        ),
      ),

    // `\section name The title`, and `\mainpage The title`
    _titled: $ =>
      choice(
        seq(
          alias(
            command(
              "addtogroup|defgroup|page|paragraph|requirement|section|subparagraph|subsection|subsubparagraph|subsubsection|weakgroup",
            ),
            $.command_name,
          ),
          optional(seq(alias($._argument, $.label), optional(seq($._blank, optional(alias($._rest, $.title)))))),
        ),
        seq(
          alias(command("mainpage|name|par"), $.command_name),
          optional(seq($._blank, optional(alias($._rest, $.title)))),
        ),
      ),

    // `\snippet{lineno} a/b.cpp name`
    _file_command: $ =>
      prec.right(
        seq(
          alias(
            command(
              "diafile|dir|docbookinclude|dontinclude|dotfile|example|file|headerfile|htmlinclude|include|includedoc|includelineno|latexinclude|maninclude|mermaidfile|mscfile|plantumlfile|rtfinclude|snippet|snippetdoc|snippetlineno|verbinclude|xmlinclude",
            ),
            $.command_name,
          ),
          optional($.options),
          optional(choice(alias($._argument, $.path), alias($.string, $.path))),
        ),
      ),

    options: _ => token.immediate(prec(1, /\{[^{}\n]*\}|\[[^\[\]\n]*\]/)),

    _blank: _ => token.immediate(/[ \t]+/),

    _rest: _ => token.immediate(LINE),

    // A word with no sign at its end: `Store::get()`, `a->b`, `std::vector<int>`
    _argument: _ => token(prec(1, /([\w~$%#<>&+=|^\[\]'!-]|::|\(\)|\.[\w*]|\/\w|"[^"\s]*")+/)),

    string: _ => /"[^"\n]*"/,

    // What is of another language

    code_block: $ =>
      choice(
        seq(
          alias(command("code"), $.command_name),
          optional($._blank_in_code),
          optional(alias(token.immediate(prec(1, /\{\.?[\w+#-]+\}/)), $.options)),
          optional($._lines),
          alias(command("endcode"), $.command_name),
        ),
        seq(
          alias(/```+|~~~+/, "```"),
          optional(alias(token.immediate(prec(1, /[^\s`~]+/)), $.language)),
          optional($._lines),
          alias(/```+|~~~+/, "```"),
        ),
      ),

    // `\dot "caption" width=3cm`
    diagram: $ =>
      seq(
        alias(command("dot|mermaid|msc|startuml"), $.command_name),
        optional(alias(token.immediate(prec(1, /[^\n*]+/)), $.options)),
        optional($._lines),
        alias(command("enddot|endmermaid|endmsc|enduml"), $.command_name),
      ),

    verbatim: $ =>
      seq(
        alias(command("docbookonly|htmlonly|latexonly|manonly|rtfonly|verbatim|xmlonly"), $.command_name),
        optional($.options),
        optional($._lines),
        alias(
          command("enddocbookonly|endhtmlonly|endlatexonly|endmanonly|endrtfonly|endverbatim|endxmlonly"),
          $.command_name,
        ),
      ),

    formula: $ =>
      choice(
        seq(alias(token(/[\\@]f\$/), $.command_name), optional($._lines), alias(token(/[\\@]f\$/), $.command_name)),
        seq(alias(command("f\\("), $.command_name), optional($._lines), alias(command("f\\)"), $.command_name)),
        seq(alias(command("f\\["), $.command_name), optional($._lines), alias(command("f\\]"), $.command_name)),
        seq(alias(command("f\\{[^{}\\n]*\\}\\{?"), $.command_name), optional($._lines), alias(command("f\\}"), $.command_name)),
      ),

    // `\code {.cpp}`
    _blank_in_code: _ => token.immediate(prec(1, /[ \t]+/)),

    // The lines with no star before them, so they can be read as what they are. In those of `///` a comment
    // of the code can end.
    _lines: $ =>
      repeat1(
        choice(
          $.source,
          alias($._comment_end, $.source),
          seq(alias($._newline, $.source), optional($._star)),
        ),
      ),

    _comment_end: _ => token(prec(1, /\*+\//)),

    _newline: _ => token(prec(1, /\r?\n/)),

    _star: _ => token(/[ \t]*\*[ \t]?/),

    source: _ => token(/[^\\@`~*\/\n]+|[\\@`~*\/]/),

    // `\brief`, `\return`, `@{`, and the ones of a project. It is the last one, so the known ones come first.
    _name: _ => token(/[\\@]([A-Za-z_]\w*|[{}]|~[A-Za-z]*)/),
  },
});
