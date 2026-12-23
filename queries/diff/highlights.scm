; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(comment) @comment.line

[
  (addition)
  (new_file)
] @diff.plus

[
  (deletion)
  (old_file)
] @diff.minus

(change) @diff.delta

(location) @attribute

(command) @markup.bold

(filename) @string.special.path

(commit) @constant

(mode) @constant.numeric.integer

(size) @constant.numeric.integer

(score) @constant.numeric.integer

(special) @string.special

[
  (binary_change)
  (dissimilarity)
  (file_change)
  (similarity)
] @label

(binary_change
  (filename) @string.special.path)

(file_change
  [
    (filename) @string.special.path
    (mode) @constant.numeric.integer
  ])

(similarity
  (score) @constant.numeric.integer)

(dissimilarity
  (score) @constant.numeric.integer)

(index
  "index" @keyword)

(binary_patch
  [
    "GIT"
    "binary"
    "patch"
  ] @label)

(binary_hunk
  [
    "delta"
    "literal"
  ] @keyword)

(binary_patch
  forward: (binary_hunk
    (payload) @diff.plus))

(binary_patch
  reverse: (binary_hunk
    (payload) @diff.minus))
