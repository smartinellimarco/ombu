use std::collections::BTreeMap;

use ombu::Syntax;
use ropey::{LineType, Rope};

// The lines a grammar doesn't read, from 1: of the file, or of what is inside of it.
pub fn unread(text: &Rope, syntax: &Syntax) -> BTreeMap<usize, String> {
    let mut unread = BTreeMap::new();

    for (language, stretch) in syntax.unread() {
        let mut at = stretch.start;

        for line in text.slice(stretch.clone()).lines(LineType::LF) {
            if stretch.is_empty() || line.chars().any(|c| !c.is_whitespace()) {
                let row = text.byte_to_line_idx(at, LineType::LF) + 1;

                unread.entry(row).or_insert_with(|| format!("{language} doesn't read it"));
            }

            at += line.len();
        }
    }

    unread
}
