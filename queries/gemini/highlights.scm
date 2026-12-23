; From Helix (MPL-2.0).

[
  (heading1)
  (heading2)
  (heading3)
] @markup.heading.marker

(heading1
  (text) @markup.heading.1)

(heading2
  (text) @markup.heading.2)

(heading3
  (text) @markup.heading.3)

(ulist
  (indicator) @markup.list.unnumbered)

(quote) @markup.quote

(quote
  (indicator) @punctuation.special)

; => gemini://… label
(link) @punctuation.special

(link
  uri: (uri) @markup.link.url)

(link
  label: (text) @markup.link.text)

; ``` alt
[
  (end_pre)
  (start_pre)
] @punctuation.bracket

(start_pre
  alt: (text) @label)

(pre) @markup.raw.block
