// https://mermaid.js.org/intro/syntax-reference.html
//
// A diagram is a header and lines of statements. A rule per kind of diagram lists its statements, and what many
// kinds have (names, texts, labels, arrows, styles) is written once.

const LETTERS = "A-Za-z0-9_\\u00a1-\\u{10ffff}";

const regex = (pattern, flags = "u") => new RegExp(pattern, flags);

// A keyword, in capitals or not
const any = word => alias(token(regex(word.replace(/ /g, "[ \\t]+"), "i")), word);

const one = (...words) => choice(...words.map(any));

const sep1 = (rule, separator) => seq(rule, repeat(seq(separator, rule)));

// What goes on the lines after a header, one statement in each
const lines = ($, statement) => repeat1(seq($._end, optional(statement)));

// What is in braces, on their line or on the next ones
const braces = ($, statement) => seq("{", optional(statement), optional(lines($, statement)), "}");

// The lines of a diagram that nests by its columns: a `subtree` is a line with the ones inside of it
const outline = (name, line) => ({
  [`_${name}_lines`]: $ =>
    seq($._open, $[`_${name}_line`], repeat(seq($._next, $[`_${name}_line`])), $._close),

  [`_${name}_line`]: $ => seq(repeat1(/\n/), choice(line($), alias($[`_${name}_subtree`], $.subtree))),

  [`_${name}_subtree`]: $ => seq(line($), $[`_${name}_lines`]),
});

// Where a `#` or a `%` starts a comment
const hash = ($, statement) => choice(seq(statement, optional($._hash)), $._hash);

// The longest run without any of the `ends` and with no blanks around it, that doesn't start with a `quote`
const until = (ends, quote = "") =>
  regex(`[^\\s#$<${ends}${quote}]([^#$<${ends}]*[^\\s#$<${ends}])?`);

const piece = ($, run) => choice(run, /[#$<]/, $.entity, $.math, $.tag);

const text = ($, run) => repeat1(piece($, run));

// A text where a string can be too
const unquoted = ($, ends) => seq(piece($, until(ends, "\"'")), repeat(piece($, until(ends))));

// A name with blanks, up to a `:` or to one of the `ends`
const phrase = ($, ends) => repeat1(choice($._word, regex(`[^\\s:;${ends}${LETTERS}]+`), $.entity));

// A text or a string between signs, on their line or on the next ones
const around = ($, open, content, close) =>
  seq(open, repeat(/\n/), optional(seq(choice($._quoted, alias(content, $.text)), repeat(/\n/))), close);

// The inside of a string, blanks too
const inside = ($, ends) =>
  repeat(
    choice(
      token.immediate(prec(2, regex(`[^\\\\#$<${ends}]+`))),
      token.immediate(/[\\#$<]/),
      alias(token.immediate(prec(2, /\\["'\\n]/)), $.escape_sequence),
      alias(token.immediate(prec(2, ENTITY)), $.entity),
      alias(token.immediate(prec(2, MATH)), $.math),
      alias(token.immediate(prec(2, TAG)), $.tag),
    ),
  );

const C4_KINDS = [
  "person",
  "softwareSystem",
  "container",
  "component",
  "group",
  "deploymentNode",
  "infrastructureNode",
];

const ENTITY = /#\w+;/;

const MATH = /\$\$([^$\n]|\$[^$\n])+\$\$/;

const TAG = /<\/?[A-Za-z][^<>\n]*>/;

// The statements of styles, that some diagrams read in any case
const styling = (prefix, word) => ({
  // direction LR
  [`${prefix}direction_statement`]: $ =>
    seq(word("direction"), prefix == "" ? $.direction : alias($._any_direction, $.direction)),

  // style A,B fill:#f9f,stroke:#333
  [`${prefix}style_statement`]: $ => seq(word("style"), $._names, $._styles),

  // class A,B name
  [`${prefix}class_statement`]: $ => seq(word("class"), $._names, sep1($._class, ",")),

  // click A href "url" "tooltip" _blank
  // click A call f(1) "tooltip"
  [`${prefix}click_statement`]: $ =>
    seq(
      word("click"),
      $._names,
      repeat1(
        choice(
          seq(optional(word("href")), $.string),
          seq(word("call"), field("function", $.name), optional($.arguments)),
          field("function", $.name),
          $.link_target,
        ),
      ),
    ),
});

module.exports = grammar({
  name: "mermaid",

  extras: $ => [/[^\S\n]/, $.comment, $.directive],

  externals: $ => [$._open, $._next, $._close, $._recovery],

  word: $ => $._word,

  rules: {
    source_file: $ => seq(repeat(choice($._end, $.front_matter)), optional($._diagram)),

    // ---
    // title: a
    // ---
    front_matter: $ => seq("---", /\n/, optional($.yaml), "---"),

    yaml: _ => /([ \t\r]*(-{0,2}[^\s-][^\n]*|--?([ \t\r][^\n]*)?)?\n)+/,

    _diagram: $ =>
      choice(
        $.flowchart_diagram,
        $.agentflow_diagram,
        $.sequence_diagram,
        $.class_diagram,
        $.state_diagram,
        $.er_diagram,
        $.requirement_diagram,
        $.git_diagram,
        $.gantt_diagram,
        $.journey_diagram,
        $.timeline_diagram,
        $.mindmap_diagram,
        $.c4_diagram,
        $.c4_beta_diagram,
        $.block_diagram,
        $.architecture_diagram,
        $.usecase_diagram,
        $.eventmodeling_diagram,
        $.pie_diagram,
        $.packet_diagram,
        $.quadrant_diagram,
        $.xy_diagram,
        $.radar_diagram,
        $.sankey_diagram,
        $.treemap_diagram,
        $.tree_view_diagram,
        $.ishikawa_diagram,
        $.venn_diagram,
        $.wardley_diagram,
        $.cynefin_diagram,
        $.railroad_diagram,
        $.zenuml_diagram,
        $.json_diagram,
        $.yaml_diagram,
        $.info_diagram,
      ),

    // Flowcharts

    flowchart_diagram: $ =>
      seq(
        choice("flowchart", "graph", "flowchart-elk", "swimlane", "swimlane-beta"),
        optional($.direction),
        optional(lines($, $._flowchart_statement)),
      ),

    _flowchart_statement: $ => choice($._graph_statement, $.subgraph, $.embedded_diagram),

    _graph_statement: $ =>
      choice(
        $.chain,
        $.style_statement,
        $.link_style_statement,
        $.class_def_statement,
        $.class_statement,
        $.click_statement,
        $.direction_statement,
        $.description,
      ),

    // A --> B & C -- text --> D
    //   --> E
    chain: $ => choice(seq($._nodes, repeat(seq($._link, $._nodes))), repeat1(seq($._link, $._nodes))),

    _nodes: $ => sep1($.node, "&"),

    // A[text]:::name@{ shape: rect }
    node: $ =>
      // `mermaid a` isn't a node
      prec(
        -1,
        seq(
          field("name", alias(choice($._node_name, "mermaid"), $.name)),
          optional($.label),
          optional($.span),
          repeat(choice($.class_names, $.data)),
        ),
      ),

    // id@--> |text|
    _link: $ => seq(optional($.edge_id), $._line),

    edge_id: $ => seq(alias($._node_name, $.name), token.immediate("@")),

    _line: $ =>
      seq(
        choice(
          $.arrow,
          seq(alias(/[xo<]?--/, $.arrow), choice(alias($._edge_text, $.text), $._quoted), $.arrow),
          seq(alias(/[xo<]?==/, $.arrow), choice(alias($._thick_text, $.text), $._quoted), $.arrow),
          seq(alias(/[xo<]?-\./, $.arrow), choice(alias($._dotted_text, $.text), $._quoted), $.arrow),
        ),
        optional(around($, "|", $._pipe_text, "|")),
      ),

    arrow: _ => /[xo<]?--+[-xo>]|[xo<]?==+[=xo>]|[xo<]?-?\.+-[xo>]?|~~~+/,

    // subgraph a [text] … end
    subgraph: $ => seq("subgraph", optional($._title), lines($, $._flowchart_statement), "end"),

    _title: $ => choice(seq(field("name", alias($._words, $.name)), optional($.label)), $._quoted),

    // mermaid a["text"] { … }
    embedded_diagram: $ =>
      seq(
        "mermaid",
        field("name", $.name),
        optional(alias($._square_label, $.label)),
        "{",
        optional($.diagram_text),
        "}",
      ),

    // Up to the line that starts with a `}` and closes no line that ends in a `{`
    diagram_text: $ => repeat1(choice(/\n/, $._text_line, $._text_block)),

    _text_block: $ =>
      seq($._opening_line, repeat(choice(/\n/, $._text_line, $._text_block, $._middle_line)), $._closing_line),

    _opening_line: _ => /([^\s}][^\n]*)?\{/,

    _middle_line: _ => /\}[^\n]*\{/,

    _text_line: _ => /[^\s}][^\n]*/,

    _closing_line: _ => /\}[^\n]*/,

    // Agentflow

    agentflow_diagram: $ =>
      seq(
        choice("agentflow", "agentflow-beta"),
        optional($.direction),
        optional(lines($, $._agentflow_statement)),
      ),

    _agentflow_statement: $ => choice($._graph_statement, alias($._flow, $.subgraph), $.connector),

    // flow a["text"] … end
    _flow: $ =>
      seq(choice("flow", "global"), optional($._title), optional($.data), lines($, $._agentflow_statement), "end"),

    connector: $ => seq("connector", $._title, optional($.data)),

    // Sequence diagrams

    sequence_diagram: $ => seq(any("sequenceDiagram"), optional(lines($, $._sequence_statement))),

    _sequence_statement: $ =>
      hash(
        $,
        choice(
          $.participant,
          $.message,
          $.sequence_note,
          $.activation,
          $.autonumber,
          $.menu,
          $.fragment,
          $._titles,
        ),
      ),

    // create participant A@{ "type": "actor" } as text
    participant: $ =>
      choice(
        seq(
          optional(any("create")),
          one("participant", "actor"),
          field("name", alias($._actor, $.name)),
          optional($.data),
          optional(seq(any("as"), optional(alias($._statement_text, $.text)))),
        ),
        seq(any("destroy"), field("name", alias($._actor, $.name))),
      ),

    // A->>+B: text
    message: $ =>
      seq(
        choice(alias($._actor, $.name), alias(one("link", "links", "properties", "details"), $.name)),
        optional("()"),
        alias($._message_arrow, $.arrow),
        optional(choice("+", "-", "()")),
        alias($._actor, $.name),
        optional($._colon_text),
      ),

    _message_arrow: _ => /<<--?>>|--?(>>?|[xX)]|\|[\\\/]|\\\\|\/\/)|(\/\||\\\||\/\/|\\\\)--?/,

    _colon_text: $ => seq(":", optional(alias($._statement_text, $.text))),

    // note over A,B: text
    sequence_note: $ =>
      seq(any("note"), one("left of", "right of", "over"), sep1(alias($._actor, $.name), ","), optional($._colon_text)),

    activation: $ => seq(one("activate", "deactivate"), alias($._actor, $.name)),

    autonumber: $ => seq(any("autonumber"), choice(any("off"), repeat($.number))),

    // links A: { "text": "url" }
    menu: $ => seq(one("link", "links", "properties", "details"), alias($._actor, $.name), $._colon_text),

    // alt text … else text … end
    fragment: $ =>
      seq(
        one("loop", "opt", "break", "alt", "par", "par_over", "critical", "rect", "box"),
        optional(hash($, alias($._statement_text, $.text))),
        lines($, $._sequence_statement),
        repeat($.branch),
        any("end"),
      ),

    branch: $ =>
      seq(
        one("else", "and", "option"),
        optional(hash($, alias($._statement_text, $.text))),
        lines($, $._sequence_statement),
      ),

    // Class diagrams

    class_diagram: $ =>
      seq(choice("classDiagram", "classDiagram-v2"), optional(lines($, $._class_statement))),

    _class_statement: $ =>
      choice(
        $._class_name,
        $.class_declaration,
        $.relation,
        $.class_member,
        $.class_annotation,
        $.namespace,
        $.note,
        $.class_def_statement,
        $.css_class_statement,
        $.style_statement,
        $.click_statement,
        $.link_statement,
        $.direction_statement,
        $.description,
      ),

    // A~T~
    _class_name: $ => seq(field("name", choice($.name, $.quoted_name)), optional($.type_arguments)),

    quoted_name: _ => /`[^`]+`/,

    type_arguments: _ => token.immediate(/~[^~\n]*~|~[^~\n]*~[^~\n]*~~/),

    // class A["text"]:::name <<interface>> { … }
    class_declaration: $ =>
      seq(
        "class",
        $._class_name,
        optional(alias($._square_label, $.label)),
        repeat(choice($.class_names, $.annotation)),
        optional($.class_body),
      ),

    annotation: _ => /<<[^<>\n]*>>/,

    class_body: $ =>
      seq("{", optional($._class_member), repeat(seq(/\n/, optional($._class_member))), "}"),

    _class_member: $ => choice($.member, $.annotation),

    // +name(a, b)* type
    member: $ =>
      repeat1(
        choice(":", $.visibility, $.method, $.name, $.quoted_name, $.type_arguments, $.string, $.tag, $._member_sign),
      ),

    visibility: _ => /[+#~-]/,

    method: $ => seq(field("name", choice($.name, $.string)), $.parameters),

    // (int a, b: List~int~)
    parameters: $ => seq("(", optional(sep1(optional($.parameter), ",")), ")"),

    parameter: $ =>
      repeat1(choice(":", $.name, $.quoted_name, $.type_arguments, $.parameters, $.string, $._member_sign)),

    _member_sign: _ => regex(`[^\\s(){}~+#<"\`:,${LETTERS}-][^\\s(){}~<"\`${LETTERS}]*|<`),

    // A "1" *-- "many" B : text
    relation: $ =>
      seq(
        $._class_name,
        optional($.string),
        alias($._relation_arrow, $.arrow),
        optional($.string),
        $._class_name,
        optional($._colon_text),
      ),

    _relation_arrow: _ => /(<\||\*|o|<|>|\(\))?(--|\.\.)(\|>|\*|o|<|>|\(\))?/,

    class_member: $ => seq($._class_name, ":", optional($.member)),

    class_annotation: $ => seq($.annotation, $._class_name),

    // namespace a.b["text"] { … }
    namespace: $ =>
      seq(
        "namespace",
        field("name", choice($.name, $.quoted_name)),
        optional(alias($._square_label, $.label)),
        alias($._namespace_block, $.block),
      ),

    _namespace_block: $ => braces($, $._class_statement),

    // note for A "text"
    note: $ => seq("note", optional(seq("for", choice($.name, $.quoted_name))), $._quoted),

    // cssClass "A,B" name
    css_class_statement: $ => seq("cssClass", $.string, $._class),

    // callback A "f" "tooltip"
    link_statement: $ => seq(choice("callback", "link"), $._class_name, repeat1(choice($.string, $.link_target))),

    // State diagrams

    state_diagram: $ =>
      seq(one("stateDiagram", "stateDiagram-v2"), optional(lines($, $._state_statement))),

    _state_statement: $ =>
      choice(
        hash(
          $,
          choice(
            $.state,
            $.transition,
            $.state_declaration,
            alias($._state_block, $.block),
            $.divider,
            $.state_note,
            alias($._any_class_statement, $.class_statement),
            alias($._any_click_statement, $.click_statement),
            alias($._any_direction_statement, $.direction_statement),
            $.embedded_diagram,
            $.setting,
          ),
        ),
        $.class_def_statement,
        $.description,
        alias($._any_style_statement, $.style_statement),
      ),

    // A : text
    state: $ => seq($._state, repeat($.data), optional($._colon_text)),

    _state: $ => seq(choice($.name, $.state_point), optional($.class_names)),

    state_point: _ => "[*]",

    // A --> B : text
    transition: $ => seq($._state, alias("-->", $.arrow), $._state, optional($._colon_text)),

    // state "text" as A { … }
    state_declaration: $ =>
      seq(
        any("state"),
        optional(seq($.string, any("as"))),
        field("name", $.name),
        optional($.class_names),
        optional(choice(alias($._state_kind, $.annotation), $._colon_text, alias($._state_block, $.block))),
      ),

    _state_kind: _ => /<<[^<>\n]*>>|\[\[[^\[\]\n]*\]\]/,

    _state_block: $ => braces($, $._state_statement),

    divider: _ => "--",

    // note right of A
    //   text
    // end note
    state_note: $ =>
      seq(
        any("note"),
        choice(
          seq(
            one("left of", "right of"),
            $.name,
            choice($._colon_text, seq(repeat1(seq(/\n/, optional(alias($._line_text, $.text)))), any("end note"))),
          ),
          seq($.string, any("as"), $.name),
        ),
      ),

    // hide empty description
    setting: $ => choice(any("hide empty description"), seq(any("scale"), $.number, any("width"))),

    // Entity relationship diagrams

    er_diagram: $ => seq(any("erDiagram"), optional(lines($, $._er_statement))),

    _er_statement: $ =>
      choice(
        $.entity_declaration,
        $.relationship,
        alias($._er_subgraph, $.subgraph),
        $.class_def_statement,
        alias($._any_style_statement, $.style_statement),
        alias($._any_class_statement, $.class_statement),
        alias($._any_direction_statement, $.direction_statement),
        $.description,
      ),

    _entity_name: $ => field("name", choice(alias($._starred_name, $.name), $.string)),

    _starred_name: $ => seq(choice($._word, /\*+/), repeat(token.immediate(regex(`[*.-]+[${LETTERS}]*`)))),

    // A[text]:::name { … }
    entity_declaration: $ =>
      seq(
        $._entity_name,
        optional(alias($._square_label, $.label)),
        optional($.class_names),
        optional($.entity_body),
      ),

    entity_body: $ => seq("{", repeat(choice(/\n/, $.attribute)), "}"),

    // string? name PK, FK "text"
    attribute: $ =>
      seq(
        field("type", alias($._attribute_type, $.type)),
        optional("?"),
        field("name", choice(alias($._attribute_name, $.name), $.quoted_name)),
        optional(sep1(choice(any("PK"), any("FK"), any("UK")), ",")),
        optional($.string),
      ),

    // varchar(255), string[], List~int~
    _attribute_type: $ =>
      choice(
        $._attribute_name,
        regex(`[*${LETTERS}.-]+((\\[\\]|\\([^()\\n]*\\)|~[^\\s"{}]*~)[*${LETTERS}.-]*)+`),
      ),

    _attribute_name: _ => regex(`[*${LETTERS}][${LETTERS}*.-]*`),

    // A ||--o{ B : text
    relationship: $ =>
      seq(
        $._entity_name,
        optional($.class_names),
        choice(
          alias($._entity_arrow, $.arrow),
          seq($._cardinality, choice(alias($._entity_line, $.arrow), $.line_words), $._cardinality),
        ),
        $._entity_name,
        optional($.class_names),
        optional(seq(":", optional(choice(alias($.name, $.text), $.string)))),
      ),

    _entity_arrow: _ => /(\|o|\|\||\}o|\}\||u)(--|\.\.|\.-|-\.)(o\||\|\||o\{|\|\{|u)/,

    _cardinality: $ => choice(alias($._entity_end, $.arrow), $.cardinality),

    _entity_end: _ => /\|o|\|\||\}o|\}\||u|o\||o\{|\|\{/,

    _entity_line: _ => /--|\.\.|\.-|-\./,

    // one or more
    cardinality: _ => /(only[ \t]+)?one|(one|zero)[ \t]+or[ \t]+(zero|one|more|many)|many(\([01]\))?|[01]\+|1/i,

    // optionally to
    line_words: _ => /(optionally[ \t]+)?to/i,

    _er_subgraph: $ => seq(any("subgraph"), optional($._title), lines($, $._er_statement), any("end")),

    // Requirement diagrams

    requirement_diagram: $ => seq(any("requirementDiagram"), optional(lines($, $._requirement_statement))),

    _requirement_statement: $ =>
      choice(
        hash(
          $,
          choice(
            $.requirement,
            $.requirement_relation,
            $.requirement_class,
            alias($._any_class_statement, $.class_statement),
            alias($._any_direction_statement, $.direction_statement),
          ),
        ),
        $.class_def_statement,
        $.description,
        alias($._any_style_statement, $.style_statement),
      ),

    _requirement_name: $ => field("name", choice(alias($._words, $.name), $.string)),

    // requirement name { … }
    requirement: $ =>
      seq(
        one(
          "requirement",
          "functionalRequirement",
          "interfaceRequirement",
          "performanceRequirement",
          "physicalRequirement",
          "designConstraint",
          "element",
        ),
        $._requirement_name,
        optional($.class_names),
        alias($._requirement_block, $.block),
      ),

    _requirement_block: $ => braces($, hash($, $.pair)),

    // risk: high
    pair: $ =>
      choice(
        seq(field("key", alias(/risk|verifyMethod/i, $.property)), ":", optional(field("value", $.name))),
        seq(
          field("key", alias(/id|text|type|docRef/i, $.property)),
          ":",
          optional(field("value", choice($._quoted, alias($._unquoted_text, $.text)))),
        ),
      ),

    // a - satisfies -> b
    requirement_relation: $ =>
      choice(
        seq($._requirement_name, alias("-", $.arrow), $._relation_kind, alias("->", $.arrow), $._requirement_name),
        seq($._requirement_name, alias("<-", $.arrow), $._relation_kind, alias("-", $.arrow), $._requirement_name),
      ),

    _relation_kind: _ => one("contains", "copies", "derives", "satisfies", "verifies", "refines", "traces"),

    requirement_class: $ => seq($._requirement_name, $.class_names),

    // Git graphs

    git_diagram: $ =>
      seq(
        "gitGraph",
        optional($.direction),
        optional(":"),
        optional($._git_statement),
        optional(lines($, $._git_statement)),
      ),

    _git_statement: $ => choice($.git_command, $._titles),

    // commit id: "a" type: HIGHLIGHT
    git_command: $ =>
      seq(
        choice("commit", "branch", "merge", "checkout", "switch", "cherry-pick"),
        optional($.name),
        repeat(choice($.string, $.option)),
      ),

    option: $ =>
      seq(
        field("name", alias(/id|msg|tag|type|parent|order/, $.property)),
        ":",
        field("value", choice($.string, $.number, $.commit_type)),
      ),

    commit_type: _ => choice("NORMAL", "REVERSE", "HIGHLIGHT"),

    // Gantt charts

    gantt_diagram: $ =>
      seq(any("gantt"), optional(lines($, $._gantt_statement)), repeat(alias($._gantt_section, $.section))),

    _gantt_statement: $ =>
      choice(
        $.task,
        alias($._gantt_setting, $.setting),
        $.gantt_click,
        $._titles,
      ),

    // section text
    _gantt_section: $ => seq($._section_name, optional(lines($, $._gantt_statement))),

    _section_name: $ => seq(any("section"), optional(field("name", alias($._line_text, $.text)))),

    _gantt_setting: $ =>
      choice(
        seq(
          one("dateFormat", "axisFormat", "tickInterval", "includes", "excludes", "todayMarker", "weekday", "weekend"),
          optional(alias($._line_text, $.text)),
        ),
        one("inclusiveEndDates", "topAxis"),
      ),

    // text :done, a1, after b1, 3d
    task: $ => seq(field("name", alias($._phrase, $.text)), ":", optional(sep1(optional($._task_field), ","))),

    _task_field: $ =>
      repeat1(
        choice($.task_status, one("after", "until"), $.date, $.duration, $.number, $.name, $._task_sign),
      ),

    _task_sign: _ => regex(`[^\\s,;#${LETTERS}]+`),

    task_status: _ => choice("active", "done", "crit", "milestone", "vert"),

    date: _ => /\d+([-\/:.T]\d+)+Z?/,

    duration: _ => /\d+(\.\d+)?(ms|[smhdwMy])/,

    gantt_click: $ =>
      seq(
        any("click"),
        $._names,
        repeat1(choice(seq(any("href"), $.string), seq(any("call"), field("function", $.name), optional($.arguments)))),
      ),

    // User journeys

    journey_diagram: $ =>
      seq(any("journey"), optional(lines($, $._journey_statement)), repeat(alias($._journey_section, $.section))),

    _journey_statement: $ => hash($, choice(alias($._journey_task, $.task), $._titles)),

    _journey_section: $ => seq($._section_name, optional(lines($, $._journey_statement))),

    // text: 5: Me, Cat
    _journey_task: $ =>
      seq(
        field("name", alias($._phrase_no_hash, $.text)),
        ":",
        alias($._size, $.number),
        optional(seq(":", sep1(optional(alias($._phrase_no_comma, $.name)), ","))),
      ),

    // Timelines

    timeline_diagram: $ =>
      seq(
        any("timeline"),
        optional(alias($._any_direction, $.direction)),
        optional(lines($, $._timeline_statement)),
        repeat(alias($._timeline_section, $.section)),
      ),

    // A period takes the line ends after it, so the next one can start where it ends
    _timeline_statement: $ =>
      choice(repeat1($.period), seq(repeat($.period), choice($._event, $._titles)), $._hash),

    _timeline_section: $ => seq($._section_name, optional(lines($, $._timeline_statement))),

    // 2004 : Facebook
    //      : Google
    period: $ =>
      prec.right(
        seq(
          field("name", alias($._phrase_no_hash, $.text)),
          optional($._hash),
          repeat(choice(seq(/\n/, optional($._hash)), $._event)),
        ),
      ),

    // : text : text
    _event: $ => prec.right(seq(":", alias($._event_text, $.text))),

    // Mindmaps and kanban boards

    mindmap_diagram: $ =>
      seq(one("mindmap", "kanban"), optional($._mindmap_statement), optional($._mindmap_lines), repeat(/\n/)),

    ...outline("mindmap", $ => $._mindmap_statement),

    _mindmap_statement: $ => choice(alias($._mindmap_node, $.node), $.icon, $.description, $._node_classes),

    // name((text))
    _mindmap_node: $ =>
      choice(
        seq(field("name", alias($._mindmap_name, $.name)), optional(alias($._any_label, $.label)), repeat($.data)),
        seq(alias($._any_label, $.label), repeat($.data)),
      ),

    // A shape can end with the sign of another
    _any_label: $ =>
      around(
        $,
        choice("[", "(", "((", "{{", ")", "))", "-)", "(-"),
        $._label_text,
        choice("]", ")", "))", "}}", "(", "((", "(-", "-)"),
      ),

    // ::icon(fa fa-book)
    icon: $ => seq("::icon", "(", optional(alias(/[^\s()][^()\n]*/, $.icon_name)), ")"),

    _node_classes: $ => alias($._class_list, $.class_names),

    _class_list: $ => seq(":::", repeat($._class)),

    // C4 diagrams

    c4_diagram: $ =>
      seq(
        choice("C4Context", "C4Container", "C4Component", "C4Dynamic", "C4Deployment"),
        optional(lines($, $._c4_statement)),
      ),

    _c4_statement: $ => choice($.element, $.direction_statement, $._titles),

    // Person(a, "text", $link="url") { … }
    element: $ => seq(field("kind", $.name), $.arguments, optional(alias($._c4_block, $.block))),

    _c4_block: $ => braces($, $._c4_statement),

    c4_beta_diagram: $ =>
      seq(
        "c4-beta",
        optional(choice("context", "container", "component", "dynamic", "deployment")),
        optional(lines($, $._c4_beta_statement)),
      ),

    _c4_beta_statement: $ =>
      choice(
        alias($._c4_beta_element, $.element),
        $.c4_relation,
        $.style_statement,
        $.direction_statement,
        $.legend,
        $._titles,
      ),

    // container a "text" "text" :::name { … }
    _c4_beta_element: $ =>
      seq(
        $._c4_beta_kind,
        field("name", $._c4_beta_name),
        repeat1($.string),
        optional(seq("instances", $.string)),
        repeat($.class_names),
        optional(alias($._c4_beta_block, $.block)),
      ),

    _c4_beta_block: $ => braces($, $._c4_beta_statement),

    _c4_beta_kind: _ => choice(...C4_KINDS),

    _c4_beta_name: $ => choice($.name, ...C4_KINDS.map(kind => alias(kind, $.name))),

    // 2: a --> b : "text" "text"
    c4_relation: $ =>
      seq(
        optional(seq($.number, ":")),
        $._c4_beta_name,
        alias(/<?--[->]/, $.arrow),
        $._c4_beta_name,
        optional(seq(":", repeat1($.string))),
        repeat($.class_names),
      ),

    legend: _ => seq("legend", choice("on", "off")),

    // Block diagrams

    block_diagram: $ =>
      seq(choice("block", "block-beta"), optional($._block_statement), optional(lines($, $._block_statement))),

    _block_statement: $ =>
      choice(
        repeat1(
          choice(
            alias($._block_chain, $.chain),
            $.block_arrow,
            $.columns,
            $.space,
            alias($._composite, $.block),
          ),
        ),
        $.class_def_statement,
        $.style_statement,
        $.class_statement,
      ),

    _block_chain: $ => prec.right(seq($.node, repeat(seq($._line, $.node)))),

    columns: $ => seq("columns", choice("auto", $.number)),

    // space:2
    space: $ => seq("space", optional($.span)),

    span: _ => token.immediate(/:\d+/),

    // a<["text"]>(right, down)
    block_arrow: $ =>
      seq(
        field("name", alias($._node_name, $.name)),
        around($, "<[", $._label_text, "]>"),
        "(",
        sep1(alias($.name, $.direction), ","),
        ")",
        optional($.span),
      ),

    // block:a["text"]:2 … end
    _composite: $ =>
      seq(
        "block",
        optional(seq(token.immediate(":"), alias($._block_chain, $.chain))),
        optional($._block_statement),
        optional(lines($, $._block_statement)),
        "end",
      ),

    // Architecture diagrams

    architecture_diagram: $ =>
      seq(
        choice("architecture", "architecture-beta"),
        optional($._architecture_statement),
        optional(lines($, $._architecture_statement)),
      ),

    _architecture_statement: $ => choice($.service, $.edge, $.alignment, $._titles),

    // service a(database)[text] in b
    service: $ =>
      seq(
        choice("service", "group", "junction"),
        field("name", $.name),
        optional(choice(seq("(", alias(/[\w:-]+/, $.icon_name), ")"), $.string)),
        optional(alias($._square_label, $.label)),
        optional(seq("in", $.name)),
      ),

    // a:R -[text]-> L:b{group}
    edge: $ =>
      seq(
        $.name,
        optional($._edge_group),
        ":",
        alias($._side, $.direction),
        choice(
          alias(/([<>][ \t]*)?--([ \t]*[<>])?/, $.arrow),
          seq(alias(/[<>]?-/, $.arrow), alias($._square_label, $.label), alias(/-[<>]?/, $.arrow)),
        ),
        alias($._side, $.direction),
        ":",
        $.name,
        optional($._edge_group),
      ),

    _edge_group: _ => seq("{", "group", "}"),

    _side: _ => /[LRTB]/,

    alignment: $ => seq("align", choice("row", "column"), repeat1($.name)),

    // Use case diagrams

    usecase_diagram: $ =>
      seq(choice("usecase", "usecase-beta"), optional(lines($, $._usecase_statement))),

    _usecase_statement: $ =>
      choice(
        $.actor,
        alias($._usecase_chain, $.chain),
        alias($._boundary, $.subgraph),
        alias($._usecase_note, $.note),
        $.json_declaration,
        $.class_def_statement,
        $.class_statement,
        $.style_statement,
        $.direction_statement,
        $.description,
      ),

    // actor A("text"), B --> C
    actor: $ =>
      seq(
        "actor",
        sep1(alias($._usecase_node, $.node), ","),
        optional($._usecase_link),
      ),

    _usecase_chain: $ =>
      seq(alias($._usecase_node, $.node), optional($._usecase_link)),

    _usecase_node: $ =>
      seq(
        field("name", choice($.name, $.string, $.markdown_string)),
        optional($.label),
        repeat(choice($.data, $.annotation, $.class_names)),
      ),

    // A ..> : include B
    _usecase_link: $ =>
      seq(
        optional($.edge_id),
        choice(
          alias(choice("--", "<--", "o--", "x--", /--+[->xo]|--\|>|<---+/), $.arrow),
          seq(alias("..>", $.arrow), ":", one("include", "extend")),
          seq(
            alias(choice("--", "<--", "o--", "x--"), $.arrow),
            choice(alias($._words, $.text), $._quoted),
            alias(choice("--", /--+[->xo]/), $.arrow),
          ),
        ),
        alias($._usecase_node, $.node),
      ),

    _boundary: $ =>
      seq(
        "systemBoundary",
        field("name", choice($.name, $.string, $.markdown_string)),
        optional($.label),
        repeat(choice($.data, $.class_names)),
        lines($, $._usecase_statement),
        "end",
      ),

    _usecase_note: $ => seq("note", "for", $.name, choice($._quoted, alias($._unquoted_text, $.text))),

    // json A@{ "a": 1 }
    json_declaration: $ =>
      seq("json", field("name", $.name), token.immediate("@"), alias($._json_object, $.json), optional($.class_names)),

    // Event models

    eventmodeling_diagram: $ =>
      seq("eventmodeling", repeat(choice($._end, $._eventmodeling_statement))),

    _eventmodeling_statement: $ =>
      choice(
        $.frame,
        $.entity_statement,
        $.data_statement,
        $.data_block,
        $.specification,
        $._titles,
        $._slashes,
      ),

    // tf 01 evt a.b ->> 02 [[c]] `json` { "a": 1 }
    frame: $ =>
      prec.right(
        seq(
          choice("tf", "timeframe", "rf", "resetframe"),
          $.number,
          $._frame_kind,
          field("name", $.name),
          repeat(seq(alias("->>", $.arrow), optional($._slashes), $.number)),
          optional(seq("[[", $.name, "]]")),
          optional($.data_type),
          optional(choice($.data_block, $.string)),
        ),
      ),

    _frame_kind: _ => choice("ui", "pcr", "processor", "cmd", "command", "rmo", "readmodel", "evt", "event"),

    data_type: $ => seq("`", alias(token.immediate(/\w+/), $.language), token.immediate("`")),

    entity_statement: $ => seq("entity", field("name", $.name)),

    // data a `json` { … }
    data_statement: $ =>
      prec.right(
        seq(
          choice(seq("data", field("name", $.name)), seq("note", $.number)),
          optional($.data_type),
          optional($.data_block),
        ),
      ),

    // On a line, or up to a `}` at the start of one
    data_block: $ =>
      choice(/\{[^\n]*\}/, seq(alias(/\{[ \t\r]*\n/, "{"), optional(alias(/(([^\n}][^\n]*)?\n)+/, $.data_text)), "}")),

    // gwt 01 given ui a when cmd b then evt c
    specification: $ =>
      prec.right(
        seq("gwt", $.number, repeat(choice(/\n/, "given", "when", "then", seq($._frame_kind, $.name)))),
      ),

    // Charts

    pie_diagram: $ =>
      seq(
        "pie",
        optional("showData"),
        optional($.title),
        optional(lines($, choice($.slice, $._titles))),
      ),

    // "text" : 42
    slice: $ => seq($._quoted, ":", $.number),

    packet_diagram: $ =>
      seq(choice("packet", "packet-beta"), optional(lines($, choice(alias($._packet_field, $.field), $._titles)))),

    // 0-15: "text"
    _packet_field: $ =>
      seq(choice(seq($._integer, optional(seq("-", $._integer))), seq("+", $._integer)), ":", $._quoted),

    _integer: $ => alias(/\d+/, $.number),

    quadrant_diagram: $ => seq(any("quadrantChart"), optional(lines($, $._quadrant_statement))),

    _quadrant_statement: $ =>
      choice(alias($._quadrant_axis, $.axis), $.quadrant, $.point, $.class_def_statement, $._titles),

    // x-axis text --> text
    _quadrant_axis: $ =>
      seq(one("x-axis", "y-axis"), $._chart_text, optional(seq(alias(/--+>/, $.arrow), optional($._chart_text)))),

    _chart_text: $ => choice($._quoted, alias($._words, $.text)),

    quadrant: $ => seq(one("quadrant-1", "quadrant-2", "quadrant-3", "quadrant-4"), $._chart_text),

    // text:::name: [0.3, 0.6] radius: 12
    point: $ =>
      seq(
        field("name", choice($._quoted, alias($._words, $.name))),
        optional($.class_names),
        ":",
        $.list,
        optional($._styles),
      ),

    // [1, 2 "text", a]
    list: $ =>
      seq("[", optional(sep1(choice(seq($.number, optional($._quoted)), $._quoted, alias($._item, $.text)), ",")), "]"),

    xy_diagram: $ =>
      seq(one("xychart", "xychart-beta"), optional(one("horizontal", "vertical")), optional(lines($, $._xy_statement))),

    _xy_statement: $ => choice(alias($._xy_axis, $.axis), $.plot, $._titles),

    // y-axis "text" 0 --> 100
    _xy_axis: $ =>
      seq(
        one("x-axis", "y-axis"),
        optional($._chart_text),
        optional(choice($.list, seq($.number, alias("-->", $.arrow), $.number))),
      ),

    // line "text" [1, 2]
    plot: $ => seq(one("line", "bar"), optional($._chart_text), $.list),

    radar_diagram: $ =>
      seq(
        choice("radar", "radar-beta"),
        optional(":"),
        repeat(choice($._end, alias($._radar_axis, $.axis), $.curves, $.radar_option, $._titles)),
      ),

    // axis a["text"], b
    _radar_axis: $ => seq("axis", sep1($._labeled, ",")),

    _labeled: $ => seq(field("name", $.name), optional(alias($._square_label, $.label))),

    // curve a["text"]{1, 2}, b{ c: 1, d: 2 }
    curves: $ => seq("curve", sep1($.curve, ",")),

    curve: $ =>
      seq($._labeled, "{", repeat(choice(/\n/, ",", $.number, seq($.name, optional(":"), $.number))), "}"),

    radar_option: $ =>
      seq(
        choice("max", "min", "ticks", "graticule", "showLegend"),
        choice($.number, $.boolean, alias($.name, $.value)),
        optional(","),
      ),

    boolean: _ => choice("true", "false"),

    sankey_diagram: $ => seq(one("sankey", "sankey-beta"), optional(lines($, $.row))),

    // a,"b, c",10
    row: $ => sep1(choice($.number, alias($._cell, $.name), alias($._quoted_cell, $.string)), ","),

    _quoted_cell: _ => /"([^"]|"")*"/,

    treemap_diagram: $ =>
      seq(
        choice("treemap", "treemap-beta"),
        optional($._treemap_lines), repeat(/\n/),
      ),

    ...outline("treemap", $ => choice(repeat1($.treemap_node), seq($.class_def_statement, optional(";")), $._titles)),

    // "text": 10:::name
    treemap_node: $ =>
      seq($.string, optional(seq(choice(":", ","), alias(/[\d_.,]+/, $.number))), optional($.class_names)),

    tree_view_diagram: $ =>
      seq(choice("treeView", "treeView-beta"), optional($._tree_view_lines), repeat(/\n/)),

    ...outline("tree_view", $ => choice($.file, $._titles)),

    // name :::class icon(a:b) ## text
    file: $ =>
      seq(
        choice(
          alias($._guide, $.guide),
          seq(optional(alias($._guide, $.guide)), field("name", choice($.string, alias($._file_name, $.name)))),
        ),
        repeat(
          choice(
            $.class_names,
            seq("icon(", optional(alias(/[\w:-]+/, $.icon_name)), ")"),
            seq("##", optional(alias($._line_text, $.text))),
          ),
        ),
      ),

    _guide: _ => /[│├└─\u00a0]([│├└─ \t\u00a0]*[│├└─\u00a0])?/,

    _file_name: $ => repeat1(choice(/[^\s:("'#│├└─][^\s(#]*/, "(", "#", $.entity)),

    ishikawa_diagram: $ =>
      seq(
        one("ishikawa", "ishikawa-beta"),
        optional(alias($._line_text, $.text)),
        optional($._ishikawa_lines), repeat(/\n/),
      ),

    ...outline("ishikawa", $ => alias($._line_text, $.text)),

    venn_diagram: $ => seq(one("venn", "venn-beta"), repeat(choice($._end, $._venn_statement))),

    _venn_statement: $ => choice($.set, $.venn_text, alias($._venn_style, $.style_statement), $._titles),

    _set_name: $ => choice($.name, $.string),

    // union A,B["text"]:20
    //   text a["text"]
    set: $ =>
      prec.right(
        seq(
          one("set", "union"),
          sep1($._set_name, ","),
          optional(alias($._square_label, $.label)),
          optional(seq(":", $.number)),
          repeat(choice($._end, $.venn_text)),
        ),
      ),

    // text A,B a["text"]
    venn_text: $ =>
      seq(any("text"), sep1($._set_name, ","), optional($._set_name), optional(alias($._square_label, $.label))),

    _venn_style: $ => seq(any("style"), sep1($._set_name, ","), $._styles),

    // Wardley maps, where a `;` ends no line: it starts the text of a link

    wardley_diagram: $ =>
      seq(
        choice("wardley", "wardley-beta"),
        optional($._wardley_statement),
        repeat(seq(/\n/, optional($._wardley_statement))),
      ),

    _wardley_statement: $ =>
      choice($.component, $.pipeline, $.evolution, $.evolve, $.map_annotation, $.map_link, $._titles),

    _component_name: $ =>
      field("name", choice($.string, alias(repeat1(choice($._word, $._sign, $.entity, "(", ")")), $.name))),

    // component text [0.5, 0.5] label [1, 2] (build) inertia
    component: $ =>
      seq(
        choice("component", "anchor", "note", "accelerator", "deaccelerator", "size", "annotations"),
        optional($._component_name),
        $.list,
        optional(seq("label", $.list)),
        repeat(choice(seq("(", $._strategy, ")"), "inertia")),
      ),

    _strategy: _ => choice("build", "buy", "outsource", "market", "inertia"),

    // annotation 1, [0.5, 0.5] "text"
    map_annotation: $ => seq("annotation", $.number, optional(","), $.list, $.string),

    evolve: $ => seq("evolve", $._component_name, $.number),

    // pipeline text { … }
    pipeline: $ =>
      seq("pipeline", $._component_name, "{", repeat(choice(/\n/, $.component)), "}"),

    // evolution text@0.3 -> text / text
    evolution: $ => seq("evolution", sep1($.stage, alias("->", $.arrow))),

    stage: $ => seq($._component_name, optional(seq("@", $.number)), optional(seq("/", $._component_name))),

    // text -> text; text
    map_link: $ =>
      seq(
        $._component_name,
        choice(seq(repeat1(alias($._map_arrow, $.arrow)), $._component_name), field("name", $.string)),
        optional(alias($._flow_port, $.arrow)),
        optional(seq(";", optional(alias($._line_text, $.text)))),
      ),

    _map_arrow: _ => /-->|-\.->|->|>|\+<>|\+>|\+<|\+'[^'\n]*'(<>|<|>)/,

    _flow_port: _ => /\+<>|\+>|\+</,

    // Cynefin diagrams

    cynefin_diagram: $ =>
      seq(
        choice("cynefin", "cynefin-beta"),
        optional(":"),
        repeat(choice($._end, $.domain, $.domain_transition, $._titles)),
      ),

    // complex "text" "text"
    domain: $ => prec.right(seq($._domain_name, repeat(choice(/\n/, $._quoted)))),

    _domain_name: _ => choice("complex", "complicated", "clear", "chaotic", "confusion"),

    domain_transition: $ =>
      seq($._domain_name, alias("-->", $.arrow), $._domain_name, optional(seq(":", $._quoted))),

    // Railroad diagrams

    railroad_diagram: $ =>
      choice(
        seq(
          choice(
            "railroad",
            "railroad-beta",
            "railroad-ebnf",
            "railroad-ebnf-beta",
            "railroad-peg",
            "railroad-peg-beta",
          ),
          repeat(choice(/\n/, $.rule, $._titles, alias($._block_comment, $.comment), $._hash)),
        ),
        seq(
          choice("railroad-abnf", "railroad-abnf-beta"),
          repeat(choice(/\n/, alias($._abnf_rule, $.rule), $._titles, alias($._semicolon_comment, $.comment))),
        ),
      ),

    // a = b | "c" ;
    rule: $ => seq(field("name", $.name), alias(/::=|=|<-/, $.operator), repeat($._expression), ";"),

    // a = b / "c" ; text
    _abnf_rule: $ =>
      seq(
        field("name", $.name),
        alias("=", $.operator),
        repeat($._expression),
        choice(";", alias($._semicolon_comment, $.comment)),
      ),

    _expression: $ =>
      choice(
        /\n/,
        $.name,
        $.string,
        $.call,
        $.group,
        $.number,
        $.special,
        alias(/[|\/,&!?*+.-]|\d*\*\d*/, $.operator),
      ),

    call: $ => seq(field("function", $.name), token.immediate("("), repeat($._expression), ")"),

    group: $ =>
      choice(
        seq("(", repeat($._expression), ")"),
        seq("[", repeat($._expression), "]"),
        seq("{", repeat($._expression), "}"),
      ),

    // ? text ?
    special: _ => /\?[^?;]*\?|%[xXdDbB][0-9A-Fa-f.-]+/,

    _block_comment: _ => /\/\*([^*]|\*+[^*\/])*\*+\/|\(\*([^*]|\*+[^*)])*\*+\)/,

    _hash_comment: _ => /[#%][^\n]*/,

    _semicolon_comment: _ => /;[^\n]+/,

    // ZenUML

    zenuml_diagram: $ => seq("zenuml", optional(lines($, $._zenuml_statement))),

    _zenuml_statement: $ => choice($.zenuml_line, $.title, alias($._slash_comment, $.comment)),

    zenuml_line: $ => repeat1($._zenuml_part),

    _zenuml_part: $ =>
      choice(
        $.name,
        $._quoted,
        $.number,
        $.color,
        $.arguments,
        $._zenuml_word,
        alias($._zenuml_block, $.block),
        alias(/\[\w*\]/, $.icon),
        alias(/@\w+/, $.annotation),
        $.annotation,
        alias("->", $.arrow),
        seq(":", alias($._line_text, $.text)),
        "=",
        ".",
        "==",
      ),

    _zenuml_word: _ =>
      choice(
        "as",
        "group",
        "new",
        "return",
        "if",
        "else",
        "while",
        "for",
        "forEach",
        "loop",
        "opt",
        "par",
        "critical",
        "section",
        "try",
        "catch",
        "finally",
        "ref",
      ),

    _zenuml_block: $ => braces($, $._zenuml_statement),

    _slashes: $ => alias(choice($._slash_comment, $._block_comment), $.comment),

    _slash_comment: _ => /\/\/[^\n]*/,

    // Data

    json_diagram: $ =>
      seq(
        choice("json", "json-beta"),
        optional(lines($, choice($._data_statement, alias($._json, $.json)))),
      ),

    _data_statement: $ =>
      choice(
        $.class_def_statement,
        alias($._path_style_statement, $.style_statement),
        alias($._path_class_statement, $.class_statement),
        $.direction_statement,
        $.fold,
        $.description,
      ),

    // a.b[1]@{ view: collapsed }
    fold: $ => seq(alias($._path, $.name), $.data),

    // style a.b[1] fill:#f9f
    _path_style_statement: $ => seq("style", alias($._path, $.name), $._styles),

    // class a.b[1],c name
    _path_class_statement: $ => seq("class", sep1(alias($._path, $.name), ","), $._class),

    _path: $ => seq(choice($._word, "$", $._index), repeat(token.immediate(/\.[A-Za-z_$][\w$]*|\[[^\]\n]*\]/))),

    _index: _ => /\[(\d+|"[^"\n]*")\]/,

    _json: $ => choice($._json_object, $._json_array, /"[^"\n]*"|-?\d[\d.eE+-]*/),

    _json_object: $ => seq("{", repeat($._json_part), "}"),

    _json_array: $ => seq("[", repeat($._json_part), "]"),

    _json_part: $ => choice(/[^{}\[\]"]+/, /"([^"\\\n]|\\[^\n])*"/, $._json_object, $._json_array),

    yaml_diagram: $ =>
      seq(
        choice("yaml", "yaml-beta"),
        optional(lines($, $._data_statement)),
        optional(seq($._end, alias($._yaml_body, $.yaml))),
      ),

    // From a line that isn't a statement: `key: …`, `- item`, …
    _yaml_body: _ => /([A-Za-z_$][^\s:@{]*:|[^\sA-Za-z_$%])[^\n]*(\n[^\n]*)*/,

    info_diagram: $ =>
      seq("info", optional("showInfo"), optional(lines($, choice("showInfo", $._titles)))),

    // What many diagrams have

    _titles: $ => choice($.title, $.description),

    // title text
    title: $ => seq(any("title"), optional(token.immediate(prec(1, ":"))), optional(alias($._line_text, $.text))),

    // accTitle: text
    // accDescr { text }
    description: $ =>
      choice(
        seq(
          choice(
            alias(token(prec(1, /accTitle[ \t]*:/i)), "accTitle:"),
            alias(token(prec(1, /accDescr[ \t]*:/i)), "accDescr:"),
            "accDescription",
          ),
          optional(alias($._line_text, $.text)),
        ),
        seq(
          any("accDescr"),
          "{",
          repeat(/\n/),
          optional(seq(alias(/[^\s}]([^}]*[^\s}])?/, $.text), repeat(/\n/))),
          "}",
        ),
      ),

    link_target: _ => choice("_blank", "_self", "_parent", "_top"),

    ...styling("", word => word),

    ...styling("_any_", any),

    direction: _ => /TB|TD|BT|BR|RL|LR|[<>^v]/,

    _any_direction: _ => /tb|td|bt|br|rl|lr/i,

    // linkStyle 0,1 interpolate basis stroke:red
    link_style_statement: $ =>
      seq(
        "linkStyle",
        choice("default", sep1($.number, ",")),
        optional(seq("interpolate", alias($.name, $.value))),
        optional($._styles),
      ),

    // classDef a,b fill:#f9f
    class_def_statement: $ => seq(any("classDef"), sep1(field("name", $._class), ","), optional($._styles)),

    // :::a,b
    class_names: $ => prec.right(seq(":::", sep1($._class, ","))),

    _class: $ => alias($.name, $.class_name),

    _names: $ => sep1(alias($._node_name, $.name), ","),

    // stroke-width:2px,font-family:Georgia, serif
    _styles: $ => sep1(choice($.style, repeat1($._value)), ","),

    style: $ => seq(field("name", alias($._css_word, $.property)), ":", repeat1($._value)),

    _css_word: _ => /-*[A-Za-z_][\w-]*/,

    _value: $ =>
      choice(
        $.color,
        alias($._size, $.number),
        alias($._css_word, $.value),
        alias(/[^\s,;:"'()#\w-][^\s,;:"'()#]*/, $.value),
        $.string,
        alias($._style_call, $.call),
      ),

    // rgb(1, 2, 3)
    _style_call: $ =>
      seq(field("function", alias($._css_word, $.name)), token.immediate("("), repeat(choice($._value, ",")), ")"),

    color: _ => /#[0-9a-fA-F]+/,

    _size: _ => /[+-]?(\d+(\.\d+)?|\.\d+)([a-zA-Z]+|%)?/,

    // [text], ((text)), {text}
    label: $ =>
      choice(
        $._square_label,
        around($, "(", $._label_text, ")"),
        around($, "((", $._label_text, "))"),
        around($, "(((", $._label_text, ")))"),
        around($, "([", $._label_text, "])"),
        around($, "[[", $._label_text, "]]"),
        around($, "[(", $._label_text, ")]"),
        around($, "{", $._label_text, "}"),
        around($, "{{", $._label_text, "}}"),
        around($, ">", $._label_text, "]"),
        around($, "(-", $._slanted_text, "-)"),
        around($, choice("[/", "[\\"), $._slanted_text, choice("/]", "\\]")),
      ),

    _square_label: $ => around($, "[", $._label_text, "]"),

    _quoted: $ => choice($.string, $.markdown_string),

    // @{ shape: rect }
    data: $ => seq("@{", optional(alias(/([^"}]|"[^"]*")+/, $.data_text)), "}"),

    // (a, "text", $name="text")
    arguments: $ =>
      seq("(", repeat(choice(",", $._quoted, $.named_argument, $.arguments, alias($._argument, $.argument))), ")"),

    named_argument: $ => seq(field("name", alias(/\$\w+/, $.property)), "=", $.string),

    _argument: _ => /[^\s,()"$]([^,()"\n]*[^\s,()"])?/,

    string: $ =>
      choice(
        seq('"', inside($, '"'), token.immediate('"')),
        seq("'", inside($, "'\\n"), token.immediate("'")),
      ),

    // "`**text**`"
    markdown_string: _ => token(choice(/"`([^`"]|`+[^`"])*`+"/, /'`([^`']|`+[^`'])*`+'/)),

    _line_text: $ => text($, until("\\n")),

    _unquoted_text: $ => unquoted($, "\\n"),

    _label_text: $ => unquoted($, "\\[\\](){}"),

    _pipe_text: $ => unquoted($, "|"),

    _statement_text: $ => repeat1(choice(until("\\n;"), /[$<]/, $.entity, $.math, $.tag)),

    // To the `/]`, `\]` or `-)` that ends it
    _slanted_text: $ =>
      text(
        $,
        /([^\s\[\](){}\/\\"#$<-]|[\/\\-]+[^\[\](){}\/\\-])([^\[\](){}\/\\#$<-]|[\/\\-]+[^\[\](){}\/\\-])*/,
      ),

    // To the `--`, the `==` or the `.-` that ends it
    _edge_text: $ => text($, /([^\s"#$<-]|-[^\s-])([ \t]*([^\s#$<-]|-[^-]))*/),

    _thick_text: $ => text($, /[^\s"=#$<]([ \t]*[^\s=#$<])*/),

    _dotted_text: $ => text($, /([^\s".#$<]|\.[^\s.-])([ \t]*([^\s.#$<]|\.[^.-]))*/),

    // To a `:` with a blank after it
    _event_text: $ => text($, /([^\s:#$<]|:[^\s])([ \t]*([^\s:#$<]|:[^\s]))*/),

    // Names with blanks

    _words: $ => repeat1(choice($._word, $._sign, $.entity)),

    _sign: _ => regex(`[^\\s\\[\\](){}<>|"'@;:,=#/${LETTERS}-]+|['/#]|-`),

    _phrase: $ => phrase($, ""),

    _phrase_no_hash: $ => phrase($, "#"),

    _phrase_no_comma: $ => phrase($, "#,"),

    _mindmap_name: $ => repeat1(choice($._word, $._mindmap_sign, $.entity, $.tag)),

    _mindmap_sign: _ => regex(`[^\\s(){}\\[\\]@:#${LETTERS}]+|[:#@]`),

    _actor: $ =>
      seq(
        choice($._word, $._actor_sign, $.entity),
        repeat(choice($._word, $._actor_sign, $._actor_dash, $.entity)),
      ),

    _actor_sign: _ => regex(`[^\\s/\\\\+()<>:,;#@${LETTERS}-]+|[/\\\\][${LETTERS}]`),

    _actor_dash: _ => regex(`-[${LETTERS}]`),

    name: $ => seq($._word, repeat(token.immediate(regex(`[./-][${LETTERS}]+`)))),

    // a+b?, *
    _node_name: $ =>
      seq(
        choice($._word, "*"),
        repeat(token.immediate(regex(`[./-][${LETTERS}]+|[*+!?$'\\\\]+[${LETTERS}]*`))),
      ),

    number: _ => /[+-]?(\d+(\.\d+)?|\.\d+)/,

    _cell: _ => /[^\s",]([^",\n]*[^\s",])?/,

    _item: _ => /[^\s,\[\]"]([^,\[\]"\n]*[^\s,\[\]"])?/,

    entity: _ => token(prec(1, ENTITY)),

    math: _ => MATH,

    tag: _ => TAG,

    comment: _ => token(prec(1, /%%([^{\n][^\n]*)?|%%\{[^}\n]*/)),

    _hash: $ => alias($._hash_comment, $.comment),

    directive: _ => token(prec(1, /%%\{([^}]|\}+([^}%]|%[^}%]))*\}+%%/)),

    _end: _ => choice(/\n/, ";"),

    _word: _ => regex(`[${LETTERS}]+`),
  },
});
