use std::collections::HashMap;

use include_dir::{Dir, include_dir};

static QUERIES: Dir = include_dir!("$CARGO_MANIFEST_DIR/queries");

// The queries of a language, by kind. A file that starts with `; inherits:` goes after the ones of
// the languages it names.
pub fn queries(language: &str) -> Option<HashMap<String, String>> {
    let mut out = HashMap::new();

    for file in QUERIES.get_dir(language)?.files() {
        let kind = file.path().file_stem()?.to_str()?;

        out.insert(kind.to_string(), text(language, kind));
    }

    Some(out)
}

fn text(language: &str, kind: &str) -> String {
    let Some(file) = QUERIES.get_file(format!("{language}/{kind}.scm")) else { return String::new() };
    let own = file.contents_utf8().expect("a query is text");
    let mut out = String::new();

    if let Some(names) = own.lines().next().and_then(|line| line.strip_prefix("; inherits: ")) {
        for name in names.split(',') {
            out.push_str(&text(name.trim(), kind));
        }
    }

    out.push_str(own);
    out.push('\n');

    out
}
