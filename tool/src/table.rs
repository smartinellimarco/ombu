use std::collections::{BTreeMap, HashMap};
use std::path::{Path, PathBuf};

use anyhow::{Context, Result, bail};
use serde::{Deserialize, Serialize};

use crate::detector::Detector;

// `languages/<name>/language.toml`: what an editor has to know of a language, and where its grammar
// comes from.
#[derive(Deserialize, Serialize)]
#[serde(rename_all = "kebab-case", deny_unknown_fields)]
pub struct Entry {
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub names: Vec<String>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub files: Vec<Files>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub after: Vec<String>,
    #[serde(default, skip_serializing_if = "std::ops::Not::not")]
    pub template: bool,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub shebangs: Vec<String>,
    #[serde(default, skip_serializing_if = "Comments::is_empty")]
    pub comments: Comments,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub indent: Option<Indent>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub pairs: Option<Vec<(String, String)>>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub roots: Vec<String>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub servers: Vec<Use>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub language_id: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub formatter: Option<toml::Table>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub format_on_save: Option<bool>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub text_width: Option<u32>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub rulers: Vec<u32>,
    #[serde(skip_serializing)]
    pub grammar: Option<Grammar>,
}

// The files of a glob, or only the ones whose text has something or lacks it: both are a regex.
#[derive(Deserialize, Serialize)]
#[serde(untagged, deny_unknown_fields)]
pub enum Files {
    All(String),
    With {
        glob: String,
        #[serde(skip_serializing_if = "Option::is_none")]
        contains: Option<String>,
        #[serde(skip_serializing_if = "Option::is_none")]
        lacks: Option<String>,
    },
}

// A server, or only some of what it does.
#[derive(Deserialize, Serialize)]
#[serde(untagged)]
pub enum Use {
    Whole(String),
    #[serde(rename_all = "kebab-case")]
    Part {
        name: String,
        #[serde(default, skip_serializing_if = "Vec::is_empty")]
        only_features: Vec<String>,
        #[serde(default, skip_serializing_if = "Vec::is_empty")]
        except_features: Vec<String>,
    },
}

#[derive(Default, Deserialize, Serialize)]
#[serde(deny_unknown_fields)]
pub struct Comments {
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub line: Vec<String>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub block: Vec<(String, String)>,
}

#[derive(Deserialize, Serialize)]
#[serde(deny_unknown_fields)]
pub struct Indent {
    pub width: usize,
    pub unit: String,
}

#[derive(Deserialize)]
#[serde(untagged, deny_unknown_fields)]
pub enum Grammar {
    Of { of: String },
    Own(Source),
}

// The name is the one its parser exports: `tree_sitter_` and it. The licence is an SPDX expression
// (https://spdx.org/licenses). One with no `git` is written here.
#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
pub struct Source {
    pub name: String,
    git: Option<String>,
    rev: Option<String>,
    path: Option<String>,
    pub license: String,
}

// A commit of a repository, and the folder in it.
pub struct Upstream<'a> {
    pub git: &'a str,
    pub rev: &'a str,
    pub path: &'a str,
}

pub struct Table {
    pub folder: PathBuf,
    pub entries: BTreeMap<String, Entry>,
    pub servers: BTreeMap<String, toml::Table>,
    known: HashMap<String, String>,
    files: Detector,
}

impl Source {
    pub fn upstream(&self) -> Option<Upstream<'_>> {
        let (git, rev) = (self.git.as_deref()?, self.rev.as_deref()?);

        Some(Upstream { git, rev, path: self.path.as_deref().unwrap_or_default() })
    }
}

impl Files {
    pub fn glob(&self) -> &str {
        match self {
            Files::All(glob) | Files::With { glob, .. } => glob,
        }
    }

    pub fn contains(&self) -> Option<&str> {
        match self {
            Files::All(_) => None,
            Files::With { contains, .. } => contains.as_deref(),
        }
    }

    pub fn lacks(&self) -> Option<&str> {
        match self {
            Files::All(_) => None,
            Files::With { lacks, .. } => lacks.as_deref(),
        }
    }
}

impl Use {
    fn name(&self) -> &str {
        match self {
            Use::Whole(name) | Use::Part { name, .. } => name,
        }
    }
}

impl Comments {
    fn is_empty(&self) -> bool {
        self.line.is_empty() && self.block.is_empty()
    }
}

impl Table {
    // A folder with no `language.toml` has queries that others inherit.
    pub fn read(folder: &Path) -> Result<Table> {
        let mut entries = BTreeMap::new();

        for language in std::fs::read_dir(folder)? {
            let path = language?.path();
            let file = path.join("language.toml");

            if !file.exists() {
                continue;
            }

            let name = path.file_name().unwrap().to_str().context("a name is text")?.to_string();
            let entry = toml::from_str(&std::fs::read_to_string(&file)?).with_context(|| name.clone())?;

            entries.insert(name, entry);
        }

        let servers = toml::from_str(&std::fs::read_to_string(folder.join("servers.toml"))?)?;
        let known = known(&entries);
        let files = Detector::new(&entries)?;
        let table = Table { folder: folder.to_path_buf(), entries, servers, known, files };
        let wrong = table.wrong();

        if !wrong.is_empty() {
            bail!("the table has {} wrong\n{}", wrong.len(), wrong.join("\n"));
        }

        Ok(table)
    }

    // What a language says that isn't there, or that another one says too.
    fn wrong(&self) -> Vec<String> {
        let mut owners = HashMap::new();
        let mut wrong = Vec::new();

        for (name, entry) in &self.entries {
            let names = std::iter::once(name).chain(&entry.names).map(|word| ("name", word.as_str()));
            let files = entry.files.iter().filter(|file| file.contains().is_none()).map(|file| ("file", file.glob()));
            let shebangs = entry.shebangs.iter().map(|word| ("shebang", word.as_str()));
            let grammar = match &entry.grammar {
                Some(Grammar::Own(source)) => Some(("grammar", source.name.as_str())),
                _ => None,
            };

            for said in names.chain(files).chain(shebangs).chain(grammar) {
                if let Some(other) = owners.insert(said, name) {
                    wrong.push(format!("the {} {} is of {other} and of {name}", said.0, said.1));
                }
            }

            for server in &entry.servers {
                if !self.servers.contains_key(server.name()) {
                    wrong.push(format!("{name}: there is no server {}", server.name()));
                }
            }

            if entry.grammar.is_some() && self.source(name).is_none() {
                wrong.push(format!("{name}: its grammar is of a language with none"));
            }

            if let Some(Grammar::Own(Source { git, rev, .. })) = &entry.grammar {
                if git.is_some() != rev.is_some() {
                    wrong.push(format!("{name}: a git needs a rev, and a rev a git"));
                }

                // A tag can be moved
                if rev.as_ref().is_some_and(|rev| rev.len() != 40 || !rev.bytes().all(|b| b.is_ascii_hexdigit())) {
                    wrong.push(format!("{name}: its rev isn't a commit"));
                }
            }
        }

        wrong
    }

    pub fn names_of(&self, some: &[String]) -> Result<Vec<String>> {
        for name in some {
            if !self.entries.contains_key(name) {
                bail!("{name} is no language");
            }
        }

        if some.is_empty() {
            return Ok(self.entries.keys().cloned().collect());
        }

        Ok(some.to_vec())
    }

    // The language whose folder has the grammar of this one, and where it comes from.
    pub fn source(&self, language: &str) -> Option<(&str, &Source)> {
        let (name, entry) = self.entries.get_key_value(language)?;

        match entry.grammar.as_ref()? {
            Grammar::Own(source) => Some((name, source)),
            Grammar::Of { of } => match self.entries.get_key_value(of)? {
                (name, Entry { grammar: Some(Grammar::Own(source)), .. }) => Some((name, source)),
                _ => None,
            },
        }
    }

    pub fn grammar(&self, said: &str) -> Option<&str> {
        self.source(self.named(said)?).map(|(_, source)| source.name.as_str())
    }

    // `SQL`, `rs`, `python3`, `a.py` and `#!/usr/bin/env ruby` say which language they are.
    pub fn named(&self, said: &str) -> Option<&str> {
        let word = said.trim().rsplit(['/', ' ']).next()?.to_lowercase();
        let program = word.trim_end_matches(|c: char| c.is_ascii_digit() || c == '.');
        let extension = word.rsplit('.').next()?;

        [word.as_str(), program, extension].iter().find_map(|name| self.known.get(*name)).map(String::as_str)
    }

    pub fn of_file(&self, path: &str, text: &str) -> Option<String> {
        self.files.of(path, text)
    }

    // The queries of a language by kind. A file whose first line is `; inherits:` goes after the ones of
    // the languages it names.
    pub fn queries(&self, language: &str) -> Result<HashMap<String, String>> {
        let mut out = HashMap::new();
        let Ok(files) = std::fs::read_dir(self.folder.join(language).join("queries")) else { return Ok(out) };

        for file in files {
            let path = file?.path();
            let kind = path.file_stem().and_then(|stem| stem.to_str()).context("a kind of query is text")?;

            out.insert(kind.to_string(), self.query(language, kind)?);
        }

        Ok(out)
    }

    fn query(&self, language: &str, kind: &str) -> Result<String> {
        let path = self.folder.join(language).join("queries").join(format!("{kind}.scm"));
        let mut out = String::new();

        if !path.exists() {
            return Ok(out);
        }

        let own = std::fs::read_to_string(path)?;

        if let Some(names) = own.lines().next().and_then(|line| line.strip_prefix("; inherits: ")) {
            for name in names.split(',') {
                out.push_str(&self.query(name.trim(), kind)?);
            }
        }

        out.push_str(&own);
        out.push('\n');

        Ok(out)
    }
}

// The name of a language goes before what others are called by, and that before programs and
// extensions.
fn known(entries: &BTreeMap<String, Entry>) -> HashMap<String, String> {
    let mut known: HashMap<String, String> = entries.keys().map(|name| (name.to_lowercase(), name.clone())).collect();
    let mut say = |word: &str, name: &String| {
        known.entry(word.to_lowercase()).or_insert_with(|| name.clone());
    };

    for (name, entry) in entries {
        entry.names.iter().for_each(|word| say(word, name));
    }

    for (name, entry) in entries {
        entry.shebangs.iter().for_each(|word| say(word, name));
    }

    for (name, entry) in entries {
        entry
            .files
            .iter()
            .filter(|file| file.contains().is_none())
            .filter_map(|file| file.glob().strip_prefix("*."))
            .for_each(|word| say(word, name));
    }

    known
}
