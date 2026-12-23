; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; The words themes have a color for, with a `:` after them or not

((name) @hint
  (#any-of? @hint
    "HINT" "MARK" "MOCK" "PASSED" "STUB" "TIP"))

((name) @info
  (#any-of? @info
    "ASK" "CR" "DOCS" "INFO" "NOTE" "OPTIMIZE" "PERF" "PERFORMANCE" "PR" "QUESTION" "REVIEW" "TO-DO" "TODO"
    "WIP"))

((name) @warning
  (#any-of? @warning
    "HACK" "TEMP" "TEST" "WARN" "WARNING"))

((name) @error
  (#any-of? @error
    "BUG" "COMPLIANCE" "DEBUG" "ERROR" "FAILED" "FIX" "FIXIT" "FIXME" "INVARIANT" "ISSUE" "PANIC"
    "SAFETY" "SECURITY" "XXX"))

(tag
  (user) @constant)

(tag
  ":" @punctuation.delimiter)

(tag
  [
    "("
    ")"
  ] @punctuation.bracket)

(issue) @constant.numeric.integer

(uri) @markup.link.url
