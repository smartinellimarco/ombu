use std::path::Path;
use std::sync::Arc;

use anyhow::Result;
use ombu::{Edit, Syntax};
use ropey::Rope;

use crate::indents::{Indents, Place};
use crate::library::Library;
use crate::table::Entry;

use super::{Code, broken};

const TAB: usize = 4;

// A line that starts with one goes on with the one above, which nobody knows until it is written.
const GOES_ON: &[&str] = &["&&", "*", "+", ",", "->", ".", "/", ":", "<<", "=", ">", "?", "^", "|>", "||"];

// `indents*.*`: a file indented as it should be. Each line is where its levels say, and enter at the end of a line
// leaves the cursor where the next one starts, with what is below it and while it isn't written yet. Where that isn't
// so, or in the middle of a line, a caret says the column: `^ 4`, and `^ 4 eof` for when the text ends there.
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
    library: &'a Library,
    language: &'a str,
    file: &'a File,
    wrong: Vec<String>,
}

pub fn indents(library: &Library, language: &str, path: &Path, name: &str) -> Result<Vec<String>> {
    let file = File::read(path)?;
    let entry = &library.table.entries[language.split('+').next().unwrap_or(language)];
    let size = match &entry.indent {
        Some(indent) if indent.unit == "\t" => TAB,
        Some(indent) => indent.unit.len(),
        None => TAB,
    };
    let text = Rope::from_str(&(file.code.join("\n") + "\n"));
    let syntax = Arc::new(library.parse(&text, language, &Syntax::default())?);
    let code = Code { text: &text, places: &file.places };
    let wrong = broken(library, language, name, &code, &syntax)?;
    let mut report = Report { library, language, file: &file, wrong };

    for caret in &file.carets {
        let found = match caret.ends {
            true => report.typed(caret.line, size)?.to_vec(),
            false => vec![("enter at the caret", enter(&text, &syntax, caret.line, caret.column, size))],
        };

        for (when, found) in found.into_iter().filter(|(_, found)| *found != caret.want) {
            report.wrong.push(format!("{}: {when} goes to {found}, and not {}", caret.place, caret.want));
        }
    }

    for line in 0..file.code.len() {
        if file.is_code(line, entry) {
            report.the_line(&text, &syntax, line, size);
            report.enter_at_the_end(&text, &syntax, line, size, entry)?;
        }
    }

    Ok(report.wrong)
}

impl Report<'_> {
    fn the_line(&mut self, text: &Rope, syntax: &Arc<Syntax>, line: usize, size: usize) {
        let indents = Indents::new(text, syntax, TAB);

        if indents.is_under_a_comment(line) {
            return;
        }

        let found = match &*indents.place(line) {
            Place::Margin { column } => *column as isize,
            Place::Text { .. } => return,
            Place::Continued { .. } => indents.columns_of(line, size) as isize,
            Place::Aside(_) if indents.row_it_ends(line).is_none() => return,
            Place::Aside(_) => indents.columns_of(line, size) as isize,
            Place::Code(depth) => {
                depth.aligned.map_or(0, |aligned| aligned.column) as isize + depth.levels * size as isize
            }
        };
        let columns = indents.columns(indents.first(line));
        let elsewhere = line.checked_sub(1).and_then(|above| self.file.said_at_the_end(above, false));

        if found != columns as isize && elsewhere.is_none() {
            self.wrong.push(format!("{}: the line goes in {found}, and not {columns}", self.file.places[line]));
        }
    }

    // Enter at the end of a line goes where the next one starts, and it does so too while the text ends there.
    fn enter_at_the_end(
        &mut self,
        text: &Rope,
        syntax: &Arc<Syntax>,
        line: usize,
        size: usize,
        entry: &Entry,
    ) -> Result<()> {
        let indents = Indents::new(text, syntax, TAB);
        let next = line + 1;

        if next == self.file.code.len()
            || !self.file.is_code(next, entry)
            || indents.is_under_a_comment(next)
            || matches!(*indents.place(next), Place::Text { .. } | Place::Continued { .. } | Place::Aside(_))
        {
            return Ok(());
        }

        let at = indents.first(next);
        let starts = indents.columns(at);
        let closes = match &*indents.place(next) {
            Place::Code(depth) => depth.closes,
            Place::Margin { .. } => true,
            _ => false,
        };
        let said = self.file.said_at_the_end(line, false);
        let place = self.file.places[line];
        let found = enter(text, syntax, line, usize::MAX, size);

        // What closes goes back when it is typed.
        if said.is_none() && found != starts && !(closes && found > starts) {
            self.wrong.push(format!("{place}: enter at the end goes to {found}, and not {starts}"));
        }

        let want = said.unwrap_or(starts);
        let goes_out = want < indents.columns(indents.first(line));

        if goes_out
            || !matches!(*indents.place(line), Place::Code(_))
            || self.file.said_at_the_end(line, true).is_some()
        {
            return Ok(());
        }

        let opens = self.file.code[next].trim_start();
        let goes_on = GOES_ON.iter().any(|sign| opens.starts_with(sign));
        let goes_back = closes || opens.starts_with('{') || opens == "(" || opens.eq_ignore_ascii_case("begin");

        for (when, found) in self.typed(line, size)? {
            if found != want && !(goes_back && found > want) && !(goes_on && found < want) {
                self.wrong.push(format!("{place}: with nothing below, {when} goes to {found}, and not {want}"));
            }
        }

        Ok(())
    }

    // Where enter goes at the end of a line that is the last one yet: when it is typed, once the text is read again, and
    // where the line break of the last line is the one of the blank.
    fn typed(&self, line: usize, size: usize) -> Result<[(&'static str, usize); 3]> {
        let last = self.file.code[..=line].join("\n") + "\n";
        let columns = |text: &Rope, syntax| Indents::new(text, &Arc::new(syntax), TAB).columns_of(line + 1, size);
        let parse = |text: &Rope| self.library.parse(text, self.language, &Syntax::default());
        let (text, longer) = (Rope::from_str(&last), Rope::from_str(&(last + "\n")));
        let syntax = parse(&text)?;
        let typed = enter(&text, &Arc::new(syntax.clone()), line, usize::MAX, size);

        Ok([
            ("enter at the end", columns(&text, syntax)),
            ("enter as it is typed", typed),
            ("enter with a line break after it", columns(&longer, parse(&longer)?)),
        ])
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

    // Where a caret at the end of a line says enter goes, with the text below or without it.
    fn said_at_the_end(&self, line: usize, ends: bool) -> Option<usize> {
        let end = self.code[line].len();

        self.carets.iter().find(|it| it.line == line && it.ends == ends && it.column >= end).map(|it| it.want)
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
    let indents = Indents::new(text, syntax, TAB);
    let mut at = indents.start(line);

    while at < indents.end(line) && indents.columns(at) < column {
        at = text.ceil_char_boundary(at + 1);
    }

    let mut text = text.clone();
    let mut syntax = Syntax::clone(syntax);

    text.insert(at, "\n");
    syntax.shift(&text, &[Edit { from: at, removed: String::new(), new_to: at + 1 }]);

    Indents::new(&text, &Arc::new(syntax), TAB).columns_of(line + 1, size)
}
