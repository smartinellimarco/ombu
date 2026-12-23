; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (begin_command)
  (command)
  (cut_command)
  (end_command)
  (for_command)
  (pod_command)
] @keyword.directive

((command) @markup.heading.marker
  (#match? @markup.heading.marker "^=head"))

((command) @markup.list.unnumbered
  (#match? @markup.list.unnumbered "^=(over|item|back)"))

((command_paragraph
  (command) @_command
  (content) @constant.numeric.integer)
  (#eq? @_command "=over"))

((command_paragraph
  (command) @_command
  (content) @markup.list.unnumbered)
  (#eq? @_command "=item"))

((command_paragraph
  (command) @_command
  (content) @string.special)
  (#eq? @_command "=encoding"))

(format_name) @label

((command_paragraph
  (command) @_command
  (content) @markup.heading.1)
  (#eq? @_command "=head1"))

((command_paragraph
  (command) @_command
  (content) @markup.heading.2)
  (#eq? @_command "=head2"))

((command_paragraph
  (command) @_command
  (content) @markup.heading.3)
  (#eq? @_command "=head3"))

((command_paragraph
  (command) @_command
  (content) @markup.heading.4)
  (#eq? @_command "=head4"))

((command_paragraph
  (command) @_command
  (content) @markup.heading.5)
  (#eq? @_command "=head5"))

((command_paragraph
  (command) @_command
  (content) @markup.heading.6)
  (#eq? @_command "=head6"))

(verbatim_paragraph) @markup.raw.block

; B<bold>
[
  (escape_sequence
    [
      "<"
      ">"
    ] @punctuation.special)
  (interior_sequence
    [
      "<"
      ">"
    ] @punctuation.special)
]

(sequence_letter) @punctuation.special

((interior_sequence
  (sequence_letter) @_letter
  (content) @markup.bold)
  (#eq? @_letter "B"))

((interior_sequence
  (sequence_letter) @_letter
  (content) @markup.raw.inline)
  (#eq? @_letter "C"))

((interior_sequence
  (sequence_letter) @_letter
  (content) @string.special.path)
  (#eq? @_letter "F"))

((interior_sequence
  (sequence_letter) @_letter
  (content) @markup.italic)
  (#eq? @_letter "I"))

((interior_sequence
  (sequence_letter) @_letter
  (content) @markup.link.url)
  (#eq? @_letter "L"))

((interior_sequence
  (sequence_letter) @_letter
  (content) @markup.link.label)
  (#eq? @_letter "X"))

(escape_sequence) @constant.character.escape
