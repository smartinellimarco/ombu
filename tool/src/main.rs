mod detector;
mod each;
mod grammars;
mod indents;
mod library;
mod pack;
mod rainbows;
mod read;
mod table;
mod tree;
mod unread;

mod test;

use std::path::{Path, PathBuf};

use anyhow::{Result, bail};

use crate::table::Table;

const HELP: &str = "\
ombu <command> [language ...]

    build   the grammars to wasm, in `grammars`. It needs git, and the WASI SDK in the folder WASI_SDK
    test    the queries over the files of each language. ACCEPT=1 writes them again with what is found
    type    edits at random over the same files. SEED is a number, for others
    pack    a package per language and the index, in `dist`. It is always all of them

With no language it is all of them.

ombu read <folder> [language ...]

    What the languages make of real code: the lines a grammar doesn't read, the ones that aren't where
    enter would leave them, the words of a language with no color, and the slowest file. It is a row per
    language, and with some named, every place

ombu which <folder>

    The language of each file

ombu tree <kind> <file> [language]

    The tree of a file, and what a kind of query says of each node: `ombu tree highlights a.lua`";

fn main() -> Result<()> {
    let arguments: Vec<String> = std::env::args().skip(1).collect();
    let Some((command, names)) = arguments.split_first() else { bail!("{HELP}") };
    let table = Table::read(&root().join("languages"))?;

    match (command.as_str(), names) {
        ("read", [folder, names @ ..]) => return read::read(table, folder, names),
        ("which", [folder]) => return read::which(&table, folder),
        ("tree", [kind, path, language @ ..]) => return tree::tree(table, path, language.first(), kind),
        _ => {}
    }

    let names = table.names_of(names)?;

    match command.as_str() {
        "build" => grammars::build(&table, &names),
        "test" => test::over(table, names, test::queries),
        "type" => test::over(table, names, test::typed),
        "pack" => pack::pack(&table),
        _ => bail!("{HELP}"),
    }
}

fn root() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("..")
}
