# The queries

One folder per language of `languages.toml`, one file per kind. They are the queries of
[Helix](https://github.com/helix-editor/helix) (MPL-2.0) and
[nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) (Apache-2.0), read side by side
and merged by hand, language by language. The first line of each file says where it comes from, and
the files are under the licence of what they come from: MPL-2.0 for the ones that have something of
Helix's.

The names of the captures are Helix's scopes: https://docs.helix-editor.com/themes.html#scopes. Where
the two projects disagree, or a language has a choice, these are the rules:

- A name is colored for what it is where it is defined, and the same where it is used, as far as one
  file can tell. `locals` carries it from the definition to the use.
- What is called is a `function`, a parameter too, a `function.method` when it is called on something, and
  `function.builtin` when the language brings it.
- What a type, a struct or an object has is `variable.other.member`, read or written.
- `self`, `this` and the like are `variable.builtin`.
- A name with a capital that is called builds something: `constructor`.
- `_`, where it stands for what nobody uses, is `variable.builtin`.
- An operator that is a word is `keyword.operator`, and one that is signs is `operator`: the `?` and
  the `:` of a condition too.
- A decorator, an annotation or an attribute is `attribute`, its sign and its name.
- A name all in capitals is a `constant` when the language writes them so.
- `keyword.control.*` is for what decides what runs next: a condition, a loop, a return, an exception,
  an import. `keyword.storage.*` declares, `keyword.function` declares a function, and `keyword` is
  the rest.
- What belongs to a loop is `keyword.control.repeat`: its `in`, its `do`, a `break` and a `continue`.
- A variant of an enum is `type.enum.variant`, where it is defined, built and matched.
- The brackets of an interpolation are `punctuation.special`, and what is inside keeps its own colors:
  `none` takes off the one of the string around it.
- A comment that documents is `comment.line.documentation` or `comment.block.documentation`, and a
  string that documents too.
- Nothing is colored as an error: a text half typed doesn't flash.
- Every bracket of `rainbows` is right under its scope, so the scopes around it are its depth. A node that
  can go without its brackets is a scope only with them, `(function_type "(")`, and a sign that is also
  an operator is a bracket only where it is one.

Anchors have a trap: `. (x)* . (y)` finds nothing when there is no `x` and the node starts with a sign.
Naming the sign does, `"(" . (x)* . (y)`.

The tests are in `../src/tests/languages`. They need the grammars built, at the versions of
`../grammars.toml`:

    cargo run --release --example grammars -- grammars.toml <sources> <grammars>
    GRAMMARS=<grammars> cargo test --release every_language -- --ignored
