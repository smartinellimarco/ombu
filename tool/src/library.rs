use std::collections::HashMap;
use std::path::PathBuf;
use std::sync::atomic::AtomicBool;
use std::sync::{Arc, Mutex};

use anyhow::Result;
use ombu::{Language, Languages, Syntax};
use ropey::Rope;

use crate::table::Table;

// The languages of the table, each loaded the first time something asks for it.
pub struct Library {
    pub table: Table,
    folder: PathBuf,
    loaded: Mutex<Languages>,
}

impl Library {
    pub fn new(table: Table, folder: PathBuf) -> Library {
        Library { table, folder, loaded: Mutex::default() }
    }

    pub fn load(&self, said: &str) -> Result<Option<Arc<Language>>> {
        if let Some(language) = self.loaded.lock().unwrap().get(said) {
            return Ok(language.clone());
        }

        let mut language = None;

        if let Some(name) = self.table.named(said)
            && let Some((_, source)) = self.table.source(name)
        {
            let path = self.folder.join(format!("{}.wasm", source.name));

            language = Some(Arc::new(Language::load(&path, self.table.queries(name)?)?));
        }

        self.loaded.lock().unwrap().insert(said.to_string(), language.clone());

        Ok(language)
    }

    pub fn parse(&self, text: &Rope, name: &str, old: &Syntax) -> Result<Syntax> {
        let mut languages = HashMap::from([(name.to_string(), self.load(name)?)]);

        loop {
            let parsed = Syntax::parse(text, name, old, &languages, &AtomicBool::new(false))?;

            if parsed.missing.is_empty() {
                return Ok(parsed.syntax);
            }

            for name in parsed.missing {
                let language = self.load(&name)?;

                languages.insert(name, language);
            }
        }
    }
}
