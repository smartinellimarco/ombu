# ombu

Languages for editors: what tree-sitter needs to color, indent, fold and move through each one, tested,
in packages that need nothing else.

An editor that wants tree-sitter has to find a grammar per language, build it for each platform, and
get the queries that match that version of it. Here that is done once:

- **Packages.** One per language: the grammar in WebAssembly, which is the same file everywhere, its
  queries and its licence. `languages.json` says which files are of each language, which package it has,
  how it comments and indents, and which servers and formatters it has.
- **Queries.** Colors, locals, injections, indentation, folds, text objects, symbols and rainbow
  brackets. They come from [Helix](https://github.com/helix-editor/helix) and
  [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter), read side by side and merged by
  hand under one set of rules, which `languages/README.md` has.
- **Tests.** Every query of every language runs over files of code that say what it has to find.
- **An engine.** The crate `ombu` keeps the trees of a text while it is edited, with the languages that
  are inside of others, and answers what the queries say of a range of it.

## Using the packages

Each [release](https://github.com/smartinellimarco/ombu/releases) has `languages.json` and a `.tar.gz`
per language:

```
lua.wasm            the grammar: it exports `tree_sitter_lua`
LICENSE             the one of the grammar
queries/*.scm       whole, with the ones they inherit
queries/LICENSE
```

The packages of a release are for the index of the same release, which has the SHA-256 of each one.

## Using the engine

```rust
let language = Language::load(Path::new("lua.wasm"), queries)?;
let languages = Languages::from([("lua".to_string(), Some(Arc::new(language)))]);
let parsed = Syntax::parse(&text, "lua", &Syntax::default(), &languages, &AtomicBool::new(false))?;

for capture in parsed.syntax.captures(&text, "highlights", 0, text.len()) {
    println!("{} {}..{}", capture.name, capture.from, capture.to);
}
```

`parsed.missing` has the languages the text has inside and that weren't given. After an edit,
`Syntax::shift` moves the trees with the text, and the next parse reads again only what changed.

## Adding a language, or fixing one

`languages/README.md` says how a language is written and tested.

## Licence

The code is under the MIT License. The queries have the one of where they come from, which
`languages/LICENSE` says, and each grammar has its own.
