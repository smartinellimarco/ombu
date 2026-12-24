use std::path::Path;

use anyhow::Result;
use ropey::{LineType, Rope};

// A file of code where a line of carets says what the code above it is. The lines of carets are taken
// out before parsing, so no language needs a comment for them, and `places` is the line of the file each one is.
//
//     local n = 1
//     ^^^^^ @keyword
//           ^ !constant
pub struct Fixture {
    pub text: Rope,
    pub places: Vec<usize>,
    pub checks: Vec<Check>,
}

pub struct Check {
    pub line: usize,
    pub from: usize,
    pub to: usize,
    pub below: usize,
    pub name: String,
    pub wanted: bool,
}

// What a line of carets says of the columns of a line.
pub struct Said {
    pub line: usize,
    pub from: usize,
    pub to: usize,
    pub what: String,
}

impl Fixture {
    pub fn read(path: &Path) -> Result<Fixture> {
        let source = std::fs::read_to_string(path)?;
        let mut code = String::new();
        let mut checks = Vec::new();
        let mut places = Vec::new();

        for (i, line) in source.split_inclusive('\n').enumerate() {
            if let Some(check) = check(line.trim_end()).filter(|_| !places.is_empty()) {
                checks.push(Check { line: places.len() - 1, ..check });
            } else {
                code.push_str(line);
                places.push(i + 1);
            }
        }

        Ok(Fixture { text: Rope::from_str(&code), places, checks })
    }

    // The code with its lines of carets, below the lines they are about.
    pub fn write(&self, path: &Path, said: &[Said]) -> Result<()> {
        let mut out = String::new();

        for (i, line) in self.text.lines(LineType::LF).enumerate() {
            out += &line.to_string();

            for Said { from, to, what, .. } in said.iter().filter(|said| said.line == i) {
                out += &format!("{}{} {what}\n", " ".repeat(*from), "^".repeat((to - from).max(1)));
            }
        }

        std::fs::write(path, out)?;

        Ok(())
    }

    pub fn place(&self, line: usize, column: usize) -> usize {
        let start = self.text.line_to_byte_idx(line, LineType::LF);
        let line = self.text.line(line, LineType::LF).to_string();

        start + line.char_indices().nth(column).map_or(line.len(), |(at, _)| at)
    }
}

pub fn accepts() -> bool {
    std::env::var("ACCEPT").is_ok()
}

fn check(line: &str) -> Option<Check> {
    let start = line.find(|c| c != ' ')?;
    let carets = line[start..].chars().take_while(|c| *c == '^').count();
    let said = line[start + carets..].strip_prefix(' ')?;
    let (wanted, said) = match (said.strip_prefix('@'), said.strip_prefix('!')) {
        (Some(name), _) => (true, name),
        (_, Some(name)) => (false, name),
        _ => return None,
    };
    let (name, below) = said.split_once(" +").unwrap_or((said, "0"));
    let is_name = !name.is_empty() && name.chars().all(|c| c.is_alphanumeric() || "._-".contains(c));

    if carets == 0 || !is_name {
        return None;
    }

    Some(Check { line: 0, from: start, to: start + carets, below: below.parse().ok()?, name: name.into(), wanted })
}
