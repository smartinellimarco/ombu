; Names
[
  (argument)
  (name)
] @variable

(class_name) @label

(edge_id
  (name) @label)

[
  (fold
    (name) @variable.other.member)
  (json_diagram
    (_
      (name) @variable.other.member))
  (yaml_diagram
    (_
      (name) @variable.other.member))
]

(property) @variable.other.member

(rule
  name: (name) @function)

(file
  name: (_) @string.special.path)

; The ones of a class diagram are types, and the entities of an entity relationship one
((name) @type
  (#has-ancestor? @type "class_diagram" "er_diagram"))

[
  (quoted_name)
  (type)
  (type_arguments)
] @type

[
  (namespace
    name: (_) @namespace)
  (subgraph
    name: (name) @namespace)
]

(attribute
  name: (_) @variable.other.member)

(member
  (name) @variable.other.member)

; +List~int~ ids
(member
  (name) @type
  .
  (type_arguments)?
  .
  [
    (method)
    (name)
  ])

; +size() int
(member
  (method)
  (name) @type)

; +ids: int
(member
  (name) @variable.other.member
  .
  ":")

(member
  ":"
  (name) @type)

(method
  name: (_) @function.method)

; (int a, b: int)
(parameter
  (name) @type)

(parameter
  (name) @variable.parameter .)

(parameter
  .
  (name) @variable.parameter
  .
  ":")

(parameter
  ":"
  (name) @type)

; What is called
[
  (click_statement
    function: (name) @function)
  (gantt_click
    function: (name) @function)
  (zenuml_line
    (name) @function
    .
    (arguments))
]

[
  (call
    function: (name) @function.builtin)
  (element
    kind: (name) @function.builtin)
]

; Texts
[
  (markdown_string)
  (string)
  (text)
] @string

[
  (section
    name: (text) @markup.heading)
  (title
    (text) @markup.heading)
]

(period
  name: (text) @variable)

[
  (icon_name)
  (math)
] @string.special

(setting
  (text) @string.special)

[
  (entity)
  (escape_sequence)
] @constant.character.escape

(tag) @tag

; Values
[
  (color)
  (date)
  (duration)
  (number)
  (span)
] @constant.numeric

((argument) @constant.numeric
  (#match? @constant.numeric "^[\\d.]+$"))

(boolean) @constant.builtin.boolean

[
  (commit_type)
  (direction)
  (link_target)
  (special)
  (state_point)
  (task_status)
  (value)
  "auto"
  "build"
  "buy"
  "horizontal"
  "inertia"
  "market"
  "off"
  "on"
  "outsource"
  "vertical"
] @constant.builtin

(pair
  value: (name) @constant.builtin)

[
  (annotation)
  (icon)
  (language)
] @attribute

(visibility) @keyword.storage.modifier

; Signs
[
  (arrow)
  (operator)
  "()"
  "+"
  "-"
  "="
  "=="
  "?"
] @operator

[
  (cardinality)
  (line_words)
] @keyword.operator

[
  "&"
  ","
  "."
  "/"
  ":"
  ":::"
  ";"
  "@"
  "|"
  "---"
  "`"
] @punctuation.delimiter

[
  "("
  "(("
  "((("
  "(-"
  "(["
  ")"
  "))"
  ")))"
  "-)"
  "/]"
  "<["
  "@{"
  "["
  "[("
  "[/"
  "[["
  "[\\"
  "\\]"
  "]"
  "])"
  "]>"
  "]]"
  "icon("
  "{"
  "{{"
  "}"
  "}}"
] @punctuation.bracket

(label
  ">" @punctuation.bracket)

; Words: the ones of a header, and of what is said about the diagram
[
  "C4Component"
  "C4Container"
  "C4Context"
  "C4Deployment"
  "C4Dynamic"
  "accDescr"
  "accDescr:"
  "accDescription"
  "accTitle:"
  "activate"
  "agentflow"
  "agentflow-beta"
  "align"
  "architecture"
  "architecture-beta"
  "autonumber"
  "axisFormat"
  "bar"
  "block"
  "block-beta"
  "c4-beta"
  "call"
  "callback"
  "checkout"
  "cherry-pick"
  "classDiagram"
  "classDiagram-v2"
  "click"
  "column"
  "columns"
  "commit"
  "context"
  "cssClass"
  "cynefin"
  "cynefin-beta"
  "dateFormat"
  "deactivate"
  "default"
  "deployment"
  "destroy"
  "details"
  "direction"
  "dynamic"
  "end note"
  "erDiagram"
  "eventmodeling"
  "evolution"
  "evolve"
  "excludes"
  "flowchart"
  "flowchart-elk"
  "for"
  "gantt"
  "gitGraph"
  "graph"
  "graticule"
  "hide empty description"
  "href"
  "in"
  "includes"
  "inclusiveEndDates"
  "info"
  "instances"
  "interpolate"
  "ishikawa"
  "ishikawa-beta"
  "journey"
  "json"
  "json-beta"
  "kanban"
  "label"
  "legend"
  "line"
  "link"
  "linkStyle"
  "links"
  "max"
  "merge"
  "min"
  "mindmap"
  "note"
  "packet"
  "packet-beta"
  "pie"
  "properties"
  "quadrantChart"
  "radar"
  "radar-beta"
  "railroad"
  "railroad-abnf"
  "railroad-abnf-beta"
  "railroad-beta"
  "railroad-ebnf"
  "railroad-ebnf-beta"
  "railroad-peg"
  "railroad-peg-beta"
  "ref"
  "requirementDiagram"
  "row"
  "sankey"
  "sankey-beta"
  "scale"
  "section"
  "sequenceDiagram"
  "showData"
  "showInfo"
  "showLegend"
  "size"
  "space"
  "stateDiagram"
  "stateDiagram-v2"
  "style"
  "swimlane"
  "swimlane-beta"
  "switch"
  "text"
  "tickInterval"
  "ticks"
  "timeline"
  "title"
  "todayMarker"
  "topAxis"
  "treeView"
  "treeView-beta"
  "treemap"
  "treemap-beta"
  "usecase"
  "usecase-beta"
  "venn"
  "venn-beta"
  "wardley"
  "wardley-beta"
  "weekday"
  "weekend"
  "width"
  "x-axis"
  "xychart"
  "xychart-beta"
  "y-axis"
  "yaml"
  "yaml-beta"
  "zenuml"
] @keyword

; The ones that name something new
[
  "accelerator"
  "actor"
  "anchor"
  "annotation"
  "annotations"
  "axis"
  "box"
  "branch"
  "chaotic"
  "class"
  "classDef"
  "clear"
  "cmd"
  "command"
  "complex"
  "complicated"
  "component"
  "confusion"
  "connector"
  "container"
  "create"
  "curve"
  "data"
  "deaccelerator"
  "deploymentNode"
  "designConstraint"
  "element"
  "entity"
  "event"
  "evt"
  "flow"
  "functionalRequirement"
  "global"
  "group"
  "gwt"
  "infrastructureNode"
  "interfaceRequirement"
  "junction"
  "mermaid"
  "namespace"
  "participant"
  "pcr"
  "performanceRequirement"
  "person"
  "physicalRequirement"
  "pipeline"
  "processor"
  "quadrant-1"
  "quadrant-2"
  "quadrant-3"
  "quadrant-4"
  "readmodel"
  "rect"
  "requirement"
  "resetframe"
  "rf"
  "rmo"
  "service"
  "set"
  "softwareSystem"
  "state"
  "subgraph"
  "systemBoundary"
  "tf"
  "timeframe"
  "ui"
  "union"
] @keyword.storage.type

(class_statement
  "class" @keyword)

(edge
  "group" @keyword)

(c4_beta_diagram
  [
    "component"
    "container"
  ] @keyword)

[
  "FK"
  "PK"
  "UK"
] @keyword.storage.modifier

[
  "after"
  "as"
  "contains"
  "copies"
  "derives"
  "extend"
  "include"
  "left of"
  "new"
  "over"
  "refines"
  "right of"
  "satisfies"
  "traces"
  "until"
  "verifies"
] @keyword.operator

; What decides what runs next
[
  "and"
  "break"
  "critical"
  "end"
  "par"
  "par_over"
] @keyword.control

[
  "alt"
  "else"
  "given"
  "if"
  "opt"
  "option"
  "then"
  "when"
] @keyword.control.conditional

[
  "forEach"
  "loop"
  "while"
] @keyword.control.repeat

(zenuml_line
  "for" @keyword.control.repeat)

"return" @keyword.control.return

[
  "catch"
  "finally"
  "try"
] @keyword.control.exception

; The `end` goes with the word it closes
(fragment
  [
    "alt"
    "opt"
  ]
  "end" @keyword.control.conditional)

(fragment
  "loop"
  "end" @keyword.control.repeat)

(fragment
  [
    "box"
    "rect"
  ]
  "end" @keyword)

[
  (block
    "end" @keyword)
  (subgraph
    "end" @keyword)
]

(directive) @keyword.directive

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^[/(]\\*"))
