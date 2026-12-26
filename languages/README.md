# The languages

A folder per language, by its name:

```
lua/
  language.toml   what an editor has to know of it, and where its grammar comes from
  queries/        what its tree says: one file per kind
  tests/          files of code that say what the queries find in them
  grammar.js      what is different in the grammar of its repository, or a whole one
  scanner.c       the scanner, when it isn't the one of its repository
  scanner.h       what of its scanner the ones that inherit from it have
  patches/        what was changed in the scanner of its repository
```

A folder with no `language.toml` has what others inherit: its queries, its grammar or both.

## language.toml

| Field | What |
|---|---|
| `names` | what else the language is called, in lower case: `rs` for `rust` |
| `files` | globs of its files, from the end of their path. `{ glob = "*.v", contains = "..." }` is only the ones with that regex in their text, and `lacks` the ones without it |
| `after` | the languages that go first in a file whose `contains` are of both |
| `template` | its files are a text in another language with code in it |
| `shebangs` | the programs of a `#!` line that run it, with no version: `python` is `python3.12` too |
| `comments` | `line`, the signs of a line comment, the usual one first, and `block`, pairs of signs |
| `indent` | the `unit` of a level and the `width` of a tab |
| `pairs` | what closes what, where it isn't the usual |
| `roots` | the files that are at the top of a project |
| `servers` | the language servers, by the names of `servers.toml`, best first. One can have `only-features` or `except-features` |
| `language-id` | how the protocol of the servers calls it, where it isn't its name |
| `formatter` | the program that formats it from stdin to stdout |
| `format-on-save` | the language has one format, its own, and its files are kept in it |
| `text-width`, `rulers` | the columns its text is kept in, where that is a rule of it |
| `grammar` | `name`, what its parser exports after `tree_sitter_`, `git`, `rev`, the `path` inside of the repository and its `license`. One that is written here has no `git`. Or `of`, the language whose grammar it has |

A name, a shebang, the name of a grammar or a glob with no `contains` is of one language only, and a
`rev` is a commit.

Of the globs that match a file the longest wins, and of the ones as long, the one whose `contains` is in the
first 50 KB of the file goes before the one with none. When it is the one of several, a language goes after the ones of its `after`.
A file no glob knows is what its `#!` says.

A template is of two languages, and it is called as [Pygments](https://pygments.org/docs/lexers/) does: `yaml+jinja` is
Jinja that writes YAML. What it writes is what the rest of its name says, `a.yml` in `a.yml.j2`, and can be another
template: `x.html.erb.j2` is `html+erb+jinja`. When it says nothing, the language has its own answer, most of the times HTML. The
`indent` of such a file is the one of what it writes.
`../tool/src/detector.rs` is this rule in code.

`servers.toml` has how each server is started, and what it is told in `config`. It has a few more than the
languages name, for who prefers them.

## grammar.js

A [grammar of tree-sitter](https://tree-sitter.github.io/tree-sitter/creating-parsers/3-writing-the-grammar.html).
When the language has a `git`, `upstream` is the grammar of that repository, and the file says what is
different:

```js
module.exports = grammar(upstream, {
  name: "lua",
  rules: { number: ($, original) => choice(original, /0b[01]+/) },
});
```

`upstream` is read from its `src/grammar.json`, so nothing it is written with is needed.

A first line of `// inherits: a,b` puts before a file the ones of `a` and `b`: what `a` exports is in
`module.exports`, and what it defines has its name. Their `patches/` go with it, and next to the scanner
there is a `.h` with the name of each of those folders, which is its `scanner.h`: a dialect of C has
`#include "_c.h"`.

## Queries

The [queries of tree-sitter](https://tree-sitter.github.io/tree-sitter/using-parsers/queries/index.html).
A first line of `; inherits: a,b` puts before a file the ones of the same kind of `a` and `b`. The
later pattern wins over the earlier, and the inner node over the outer.

Besides `#eq?`, `#match?`, `#any-of?` and `#is-not? local`, which are of tree-sitter, there are these.
All have a `not-` too, and when a capture has many nodes, it is true when it is of each of them:

| Predicate | True when |
|---|---|
| `(#kind-eq? @a "x" "y")` | `@a` is one of those kinds of node |
| `(#has-parent? @a "x" "y")` | the parent of `@a` is one of them |
| `(#has-ancestor? @a "x" "y")` | something around `@a` is one of them |
| `(#held-by? @a "x" "y")` | the innermost node that has `@a` and starts before it is one of them: `if (a && b && c)` holds `a && b` |
| `(#breaks-in? @a "x" "y")` | one of them starts where `@a` does and has two children in lines of their own: a chain that is cut at a dot, with a call `f(⏎a)⏎.b()` first or not. With no kinds, one of the kind of `@a` |
| `(#breaks-first-in? @a "x" "y")` | the first line break of `@a` is right in one of them: `a⏎.b()` breaks in the chain, and `f(⏎a)⏎.b()` in the arguments |
| `(#next-to? @a @b)` | there are only blanks between the first and the second: `. (_)` goes over what has no name |
| `(#same-line? @a @b)` | the two start on the same line |
| `(#one-line? @a)` | `@a` starts and ends on the same line |
| `(#first-on-line? @a)` | `@a` is the first thing on its line |
| `(#outermost? @a)` | the parent of `@a` isn't of its kind, as `a + b + c` around `a + b` |

`(#offset! @a 0 1 0 -1)` moves the start and the end of `@a`, by rows and columns.

### highlights

The names are the scopes of Helix: https://docs.helix-editor.com/themes.html#scopes. Where Helix and
nvim-treesitter disagree, or a language has a choice, these are the rules:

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

### locals

`local.scope` is a stretch with names of its own, `local.definition.` and a name of `highlights` defines
one, and `local.reference` uses it: it is colored as its definition. `(#set! local.scope "parent")`
defines it in the scope around the one it is in, and `(#set! local.scope-inherits "false")` makes a
scope that doesn't see the ones around it. A pattern of `highlights` with `(#is-not? local)` is only for
the names no definition reaches.

### injections

`injection.content` is a stretch in another language. `(#set! injection.language "sql")` says which, or
`injection.language` captures the text that does, by any name `language.toml` has. Three more, in patterns
of their own, are of the text they are beside, with blanks between or not, whatever language it is in: `injection.escape` is an escape
that stands for what is after its first character, as `\\` and `\"`, `injection.word` is what the text reads
as a name, as the `${width}` of `margin: ${width}px`, and `injection.break` starts a line of the text it is
before, as the `<%` of a template does with its code, and as a `\n`. A language where a name alone on a
line is nothing, as the `{{ labels }}` between two keys of YAML, has a pattern with
`(#set! injection.alone "break")`, and there such a word is a break. One where the name of a class has to
start with a capital, as Ruby, has `(#set! injection.word "capital")`, and so has HTML, whose scanner knows
by them the `<div{{ attributes }}>` of a `<div>`. In TOML, where a word alone is no value, it is `"number"`. The
rest says what the stretch is:

| Setting | What |
|---|---|
| `injection.combined` | all the ones of the pattern are one text, as the HTML of a template is |
| `injection.combined "parent"` | the ones in one same node are, as the pieces of a string with an interpolation |
| `injection.combined "x"` | the ones in one same `x` are, and outside of one it is as `"parent"`: the strings one after the other that Python joins |
| `injection.combined "lines"` | the ones whose lines follow one another are, as those of a `///` comment |
| `injection.written` | they are what a template writes: the language that the name of the file says goes before `injection.language` |
| `injection.include-children` | the text of its children is of it too |
| `injection.include-unnamed-children` | the one of the children with no name is |

### indents

A line is as many levels in as there are lines above it where a node that holds it opens, and the end of a long string
counts as the line it starts in. A bracket (`(`, `${`, `{{-`, `[|`, and a `<` with its `>` in the same node) opens a
level up to its closer, and a line that starts with the closer is out of it, unless the query says that its node is an
`indent` or an `align`, or something with the bracket as an `opener`: what it says, or nothing, as
`(switch_statement "{" @opener)` where the cases are at the level of the `switch`. What a query says is the rest, and a
language whose levels are all of brackets has an empty one:

| Capture | What |
|---|---|
| `indent` | its lines after the first go one level in |
| `indent.always` | the same, and it counts apart from the others that open on its line, the bracket its node starts with too |
| `indent.twice` | two levels in, one when something else that opens on its line already says one: the arguments of GDScript |
| `indent.always.twice` | the same as `indent.always`, two levels: what goes on of an expression in Dart |
| `outdent` | a line that starts with it goes one level out |
| `outdent.twice` | the same, two levels: the `):` of an `if (` of GDScript |
| `extend` | it goes on after its end, as a Python function does |
| `extend.prevent-once` | nothing comes after it in the block, as after a `return` |
| `align` | its lines below the `anchor` of the match go under it |
| `align.always` | the same, also when something further in opens on its line, whose levels count from there |
| `anchor` | where an `align` aligns, and where an `indent` opens when it isn't on its own first line |
| `margin` | a line that starts with it goes in the first column of its text, as a `#if` of C: the one of the file, or of the first line of what is inside of another language |
| `aside` | a line that starts with it goes as far from the code as the last one is, or in the first column if that one does, and one that is a `closer` where its `opener` is, as an `#endif`. The ones below don't count from where it is, unless it is an `outdent` too, whole levels in |
| `join` | it makes one line of its own and the one below, as a `\` at the end does: all the ones after the first go one level in from it |
| `join.twice` | the ones joined to a line that starts with it go two levels in, so that they aren't where its body goes |
| `continued.thrice` | a line that starts with it goes on with the one above, as with the `\` of Vim, and it goes three levels in from the first of them, or under the last one that starts with it, whatever they open |
| `opener` | where what the match says starts, when that is further in than its node, and in an error the piece that opens it, until one closes it |
| `closer` | where what the match says ends, as `(for_statement "(" @opener ")" @closer) @indent` does. In an error, `"if" @opener` and the `"{" @closer` after its condition say that the head ends there |
| `opaque` | its lines are text, as those of a long string or of a block comment: they stay as they are |

Where an `extend` has an `anchor` further out, it goes on from there. For a same node, the later pattern says.

What is below an `end` counts from the line that opened what it ends, when that one is where its code goes: some write
the `where` of a `module` further in, and the `end` of `a = if b` under the `if`.

A comment goes where the line below it does, unless that one closes something or is further out, and one right below
another, in its column, stays under it: `a = 1 # b`, and `# c` under the `#`. The last one of a `case` is of it when it
is deeper than the `case`. One in the first column of a file, as code commented out is, doesn't move what is below it.
Nothing is aligned to a comment, so what `f( # why` has in the lines below goes one level in. The parser puts a comment
between any two nodes, and a `.` of a query doesn't look past it: name the one after a sign by its field, or write the
comments between them.

Enter is typed in code that isn't finished, and the parser leaves what it can't end in an error with its pieces
loose. A loose bracket opens a level by itself, and the rest of the language says what it leaves open in
the last section of its query:

```scheme
; What is left open
(ERROR
  [
    "if"
    "while"
  ] @opener) @indent @extend

(ERROR
  [
    "="
    "else"
  ] @indent @extend)
```

The first are words that open until the error ends, and the second signs that open only when they are the last thing.

A block of a template goes by what is around it. Among elements it is one more, and what it holds goes one level in. In
any other text its tags are as an `aside`, and what is in it goes where that text says:

```yaml
a:
  b: c
{% if d %}
  e: f
{% endif %}
```

The language that is written says which: one of elements has `(#set! injection.block "element")` in its `injections`.

A language whose statements end in a `;` inherits `_semicolon`, where one that has none yet goes on below.

`../tool/src/indents` is these rules in code.

### folds, textobjects and tags

A `fold` can be closed to its first line. The text objects are `function`, `class`, `parameter`,
`comment`, `test`, `entry` and `xml-element`, each one `.around` and `.inside`: with what separates it
from the next one or without it. In `tags`, `name` is the name of a symbol and `definition.` and its kind
is all of it.

### rainbows

A `rainbow.bracket` has the color of its depth: how many `rainbow.scope` are around it.
Every bracket of `rainbows` is right under its scope, so the scopes around it are its depth. A node that
can go without its brackets is a scope only with them, `(function_type "(")`, and a sign that is also
an operator is a bracket only where it is one.

### A trap

Anchors have a trap: `. (x)* . (y)` finds nothing when there is no `x` and the node starts with a sign.
Naming the sign does, `"(" . (x)* . (y)`.

## Tests

The name of a file starts with what it tests, and a line of carets says what the code above it is:

```lua
local n = 1
^^^^^ @keyword
      ^ !constant
```

| File | What |
|---|---|
| `highlights*` | the name that shows there, or with `!` one that doesn't |
| `injections*` | the grammar the code is in |
| `structure*` | every fold, text object and symbol. `+3` is one that ends three lines below |
| `indents*` | a file indented as it should be. Enter at the end of a line goes where the next one is, with the lines below and while they aren't there yet. Where it doesn't, `^ 4` is the column it goes to, and `^ 4 eof` the one when the text ends there |

The grammar reads the whole text of a test, and also when its last line has no end, or the test is wrong. One
about code that isn't finished, or that has something wrong, says so in its name: `indents-broken.c`.

    cargo run --release build lua
    cargo run --release test lua

    cargo run --release read ../some-project lua

`read` goes over real code, and says the lines the grammar doesn't read, the ones that aren't where enter would
leave them, and the words of the language with no color. With no language it is a table of all of them, and
`which` says the language of each file.

`build` needs git and the [WASI SDK](https://github.com/WebAssembly/wasi-sdk), in the folder the
variable `WASI_SDK` says. With `ACCEPT=1`, `test` writes in the files what the queries find, to read it in
the diff.
