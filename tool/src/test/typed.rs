use std::path::Path;

use anyhow::Result;
use ombu::{Edit, Syntax};
use ropey::Rope;

use super::Tests;
use super::fixture::Fixture;

const ROUNDS: usize = 100;

struct Rng(u64);

// What was kept of the queries through edits made at random is what they say of the whole tree.
pub fn at_random(tests: &Tests, language: &str, path: &Path) -> Result<Option<String>> {
    let seed: u64 = std::env::var("SEED").map_or(Ok(0), |seed| seed.parse())?;
    let mut rng = Rng(0x9e3779b97f4a7c15 ^ (seed << 32) ^ path.file_name().unwrap().len() as u64);
    let mut text = Fixture::read(path)?.text;
    let mut syntax = tests.library.parse(&text, language, &Syntax::default())?;

    for round in 0..ROUNDS {
        for _ in 0..1 + rng.next(2) {
            let edit = edit(&mut text, &mut rng);

            syntax.shift(&text, &[edit]);
        }

        tests.reading(language, &text);
        syntax = tests.library.parse(&text, language, &syntax)?;

        if let Some(layer) = syntax.stale(&text).first() {
            return Ok(Some(format!("round {round}: what was kept of {layer} is wrong in\n{text}")));
        }
    }

    Ok(None)
}

// Puts a stretch of the text over another.
fn edit(text: &mut Rope, rng: &mut Rng) -> Edit {
    let (from, to) = stretch(text, rng);
    let (some, more) = stretch(text, rng);
    let put = text.slice(some..more).to_string();
    let removed = text.slice(from..to).to_string();

    text.remove(from..to);
    text.insert(from, &put);

    Edit { from, removed, new_to: from + put.len() }
}

fn stretch(text: &Rope, rng: &mut Rng) -> (usize, usize) {
    let from = text.floor_char_boundary(rng.next(text.len() + 1));
    let to = text.floor_char_boundary((from + rng.next(12)).min(text.len()));

    (from, to.max(from))
}

impl Rng {
    fn next(&mut self, n: usize) -> usize {
        self.0 ^= self.0 << 13;
        self.0 ^= self.0 >> 7;
        self.0 ^= self.0 << 17;

        self.0 as usize % n
    }
}
