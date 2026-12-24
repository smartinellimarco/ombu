use std::path::Path;
use std::sync::Arc;

use anyhow::Result;
use ombu::{Edit, Syntax};
use ropey::Rope;

use crate::indents::{Indents, Place};
use crate::library::Library;
use crate::table::Entry;

const TAB: usize = 4;

// `indents*.*`: a file indented as it should be. Each line is where its levels say, and enter at the
// end of a line leaves the cursor where the next one starts. Where that isn't so, or in the middle of
// a line, a caret says the column: `^ 4`, and with `eof` as if the text ended there.
struct File {
    code: Vec<String>,
    places: Vec<usize>,
    carets: Vec<Caret>,
}

struct Caret {
    line: usize,
    column: usize,
    want: usize,
    ends: bool,
    place: usize,
}

struct Report<'a> {
    file: &'a File,
    wrong: Vec<String>,
}

pub fn indents(library: &Library, language: &str, path: &Path) -> Result<Vec<String>> {
    let file = File::read(path)?;
    let entry = &library.table.entries[language];
    let size = match &entry.indent {
        Some(indent) if indent.unit == "\t" => TAB,
        Some(indent) => indent.unit.len(),
        None => TAB,
    };
    let text = Rope::from_str(&(file.code.join("\n") + "\n"));
    let syntax = Arc::new(library.parse(&text, language, &Syntax::default())?);
    let mut report = Report { file: &file, wrong: Vec::new() };

    for caret in &file.carets {
        let mut found = enter(&text, &syntax, caret.line, caret.column, size);

        if caret.ends {
            let text = Rope::from_str(&file.code[..=caret.line].join("\n"));
            let syntax = Arc::new(library.parse(&text, language, &Syntax::default())?);

            found = enter(&text, &syntax, caret.line, caret.column, size);
        }

        if found != caret.want {
            report.wrong.push(format!("{}: enter at the caret goes to {found}, and not {}", caret.place, caret.want));
        }
    }

    for line in 0..file.code.len() {
        if file.is_code(line, entry) {
            report.the_line(&text, &syntax, line, size);
            report.enter_at_the_end(&text, &syntax, line, size, entry);
        }
    }

    Ok(report.wrong)
}

impl Report<'_> {
    fn the_line(&mut self, text: &Rope, syntax: &Arc<Syntax>, line: usize, size: usize) {
        let indents = Indents { text, syntax, tab: TAB };
        let found = match indents.place(line) {
            Place::Margin { column } => column as isize,
            Place::Text { .. } | Place::Aside(_) => return,
            Place::Code(depth) => {
                depth.aligned.map_or(0, |aligned| aligned.column) as isize + depth.levels * size as isize
            }
        };
        let want = indents.columns(indents.first(line));

        if found != want as isize {
            self.wrong.push(format!("{}: the line goes in {found}, and not {want}", self.file.places[line]));
        }
    }

    fn enter_at_the_end(&mut self, text: &Rope, syntax: &Arc<Syntax>, line: usize, size: usize, entry: &Entry) {
        let indents = Indents { text, syntax, tab: TAB };
        let next = line + 1;
        let is_said = self.file.carets.iter().any(|it| it.line == line && it.column >= self.file.code[line].len());

        if is_said
            || next == self.file.code.len()
            || !self.file.is_code(next, entry)
            || matches!(indents.place(next), Place::Text { .. } | Place::Aside(_))
        {
            return;
        }

        let at = indents.first(next);
        let want = indents.columns(at);
        let found = enter(text, syntax, line, usize::MAX, size);
        let captures = syntax.captures(text, "indents", at, at + 1);
        let closes = captures.iter().any(|c| (c.name == "outdent" || c.name == "margin") && c.from == at);

        // What closes goes back when it is typed.
        if found != want && !(closes && found > want) {
            self.wrong.push(format!("{}: enter at the end goes to {found}, and not {want}", self.file.places[line]));
        }
    }
}

impl File {
    fn read(path: &Path) -> Result<File> {
        let source = std::fs::read_to_string(path)?;
        let mut file = File { code: Vec::new(), places: Vec::new(), carets: Vec::new() };

        for (i, line) in source.lines().enumerate() {
            match caret(line) {
                Some((column, want, ends)) if !file.code.is_empty() => {
                    file.carets.push(Caret { line: file.code.len() - 1, column, want, ends, place: i + 1 });
                }
                _ => {
                    file.code.push(line.to_string());
                    file.places.push(i + 1);
                }
            }
        }

        Ok(file)
    }

    fn is_code(&self, line: usize, entry: &Entry) -> bool {
        let text = self.code[line].trim_start();

        !text.is_empty() && !entry.comments.line.iter().any(|token| text.starts_with(token.as_str()))
    }
}

fn caret(line: &str) -> Option<(usize, usize, bool)> {
    let (before, after) = line.split_once("^ ")?;
    let digits = after.chars().take_while(char::is_ascii_digit).count();

    if before.contains(|c: char| c.is_ascii_alphanumeric()) {
        return None;
    }

    Some((before.len(), after[..digits].parse().ok()?, after[digits..].starts_with(" eof")))
}

// The columns enter leaves the cursor in. The trees move with the line break, and there is no need to
// parse again.
fn enter(text: &Rope, syntax: &Arc<Syntax>, line: usize, column: usize, size: usize) -> usize {
    let indents = Indents { text, syntax, tab: TAB };
    let mut at = indents.start(line);

    while at < indents.end(line) && indents.columns(at) < column {
        at = text.ceil_char_boundary(at + 1);
    }

    let mut text = text.clone();
    let mut syntax = Syntax::clone(syntax);

    text.insert(at, "\n");
    syntax.shift(&text, &[Edit { from: at, removed: String::new(), new_to: at + 1 }]);

    Indents { text: &text, syntax: &Arc::new(syntax), tab: TAB }.columns_of(line + 1, size)
}
