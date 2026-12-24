; Headings
(heading_marker) @markup.heading.marker

(heading1
  (title) @markup.heading.1)

(heading2
  (title) @markup.heading.2)

(heading3
  (title) @markup.heading.3)

(heading4
  (title) @markup.heading.4)

(heading5
  (title) @markup.heading.5)

(heading6
  (title) @markup.heading.6)

; Text
(bold) @markup.bold

(italic) @markup.italic

[
  "''"
  "'''"
] @punctuation.bracket

(table_caption
  (content) @markup.bold)

(table_header
  (content) @markup.bold)

(ordered_item
  (list_marker) @markup.list.numbered)

[
  (definition_item
    (list_marker) @markup.list.unnumbered)
  (unordered_item
    (list_marker) @markup.list.unnumbered)
]

[
  (preformatted)
  (raw_text)
] @markup.raw.block

(horizontal_rule) @punctuation.special

(entity) @constant.character.escape

; Links
(url) @markup.link.url

(wikilink
  target: (_) @markup.link.url)

(link_text) @markup.link.text

(file_link
  target: (_) @string.special.path)

(gallery_item
  target: (_) @string.special.path)

(file_option) @attribute

(redirect_keyword) @keyword.directive

; Templates
(template_name) @function

((template_name) @variable.builtin
  (#any-of? @variable.builtin
    "!" "!!" "(!" "!)" "=" "BASEPAGENAME" "BASEPAGENAMEE" "CONTENTLANGUAGE" "CURRENTDAY" "CURRENTDAY2"
    "CURRENTDAYNAME" "CURRENTDOW" "CURRENTHOUR" "CURRENTMONTH" "CURRENTMONTH1" "CURRENTMONTHABBREV"
    "CURRENTMONTHNAME" "CURRENTTIME" "CURRENTTIMESTAMP" "CURRENTVERSION" "CURRENTWEEK" "CURRENTYEAR"
    "DIRECTIONMARK" "FULLPAGENAME" "FULLPAGENAMEE" "LOCALDAY" "LOCALDAY2" "LOCALMONTH"
    "LOCALMONTHNAME" "LOCALTIME" "LOCALTIMESTAMP" "LOCALYEAR" "NAMESPACE" "NAMESPACEE"
    "NAMESPACENUMBER" "NUMBEROFACTIVEUSERS" "NUMBEROFADMINS" "NUMBEROFARTICLES" "NUMBEROFEDITS"
    "NUMBEROFFILES" "NUMBEROFPAGES" "NUMBEROFUSERS" "PAGEID" "PAGELANGUAGE" "PAGENAME" "PAGENAMEE"
    "REVISIONDAY" "REVISIONDAY2" "REVISIONID" "REVISIONMONTH" "REVISIONMONTH1" "REVISIONSIZE"
    "REVISIONTIMESTAMP" "REVISIONUSER" "REVISIONYEAR" "ROOTPAGENAME" "ROOTPAGENAMEE" "SCRIPTPATH"
    "SERVER" "SERVERNAME" "SHORTDESC" "SITENAME" "SUBJECTPAGENAME" "SUBJECTPAGENAMEE" "SUBJECTSPACE"
    "SUBPAGENAME" "SUBPAGENAMEE" "TALKPAGENAME" "TALKPAGENAMEE" "TALKSPACE"))

(function_name) @function.builtin

[
  (argument_name)
  (parameter_name)
] @variable.parameter

[
  (behavior_switch)
  (signature)
] @variable.builtin

; Tags
(tag_name) @tag

(attribute_name) @attribute

[
  (attribute_text)
  (attribute_value)
  (quoted_value)
] @string

; Signs
[
  "/>"
  "<"
  "</"
  ">"
  "["
  "[["
  "]"
  "]]"
  "{{"
  "{{{"
  "{|"
  "|}"
  "}}"
  "}}}"
] @punctuation.bracket

[
  "!"
  ":"
  "|"
  "|+"
  "|-"
] @punctuation.delimiter

"=" @operator

(comment) @comment.block
