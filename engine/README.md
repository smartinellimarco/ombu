# ombu

The syntax trees of a text that is being edited, over [tree-sitter](https://tree-sitter.github.io) grammars
in WebAssembly. The languages, with their grammars and queries, are the packages of
[the same repository](https://github.com/smartinellimarco/ombu), and any other grammar works too.

```rust,no_run
use std::collections::HashMap;
use std::path::Path;
use std::sync::Arc;
use std::sync::atomic::AtomicBool;

use ombu::{Edit, Language, Languages, Syntax};
use ropey::Rope;

fn main() -> anyhow::Result<()> {
    let highlights = std::fs::read_to_string("lua/queries/highlights.scm")?;
    let queries = HashMap::from([("highlights".to_string(), highlights)]);
    let lua = Arc::new(Language::load(Path::new("lua/lua.wasm"), queries)?);
    let languages = Languages::from([("lua".to_string(), Some(lua))]);
    let never = AtomicBool::new(false);

    let mut text = Rope::from_str("local a = 1");
    let mut syntax = Syntax::parse(&text, "lua", &Syntax::default(), &languages, &never)?.syntax;

    for capture in syntax.captures(&text, "highlights", 0, text.len()) {
        println!("{} {}..{}", capture.name, capture.from, capture.to);
    }

    text.insert(6, "b, ");
    syntax.shift(&text, &[Edit { from: 6, removed: String::new(), new_to: 9 }]);
    syntax = Syntax::parse(&text, "lua", &syntax, &languages, &never)?.syntax;

    Ok(())
}
```

- `Language::load` reads a grammar, named by its file, and its queries by kind.
- `Syntax::parse` parses a text and the languages inside of it, from the last `Syntax` of it, or from
  nothing with `Syntax::default()`. What it answers in `missing` are languages the text has and that
  weren't in `languages`: load them and parse again, or put `None` for one there isn't. It can run in
  another thread, and stops when the `AtomicBool` is true.
- `Syntax::shift` moves the trees with an edit at once, so they are good to draw with until the next
  parse, which reads again only what changed.
- `Syntax::captures` is what the queries of a kind say of a range, in the order to paint them, across
  all the languages in it. In `highlights`, a name has the color of its definition.
- `Node::at` is the smallest node over a range, and from it its parent, children and siblings, across
  languages too.

What the queries mean, and the predicates there are, is in
[`languages/README.md`](https://github.com/smartinellimarco/ombu/blob/main/languages/README.md).
