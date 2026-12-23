; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(comment) @comment.line

[
  (directive)
  (unknownDirective)
] @variable.other.member

(directive
  (userAgent) @keyword)

(value) @string

((value) @string.special.path
  (#match? @string.special.path "^/"))

((value) @string.regexp
  (#match? @string.regexp "\\*"))

(rule
  (directive
    (sitemap))
  (value) @string.special.url)

(rule
  (directive
    (host))
  (value) @string.special.url)

(rule
  (directive
    (crawlDelay))
  (value) @constant.numeric.integer)

":" @punctuation.delimiter
