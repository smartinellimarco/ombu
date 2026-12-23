use std::path::Path;

use anyhow::{Context, Result};
use flate2::Compression;
use flate2::write::GzEncoder;
use serde_json::{Map, Value, json};
use sha2::{Digest, Sha256};
use tar::{Builder, Header};

use crate::root;
use crate::table::Table;

// Writes `dist`: `lua.tar.gz` for each language, with all it needs to be used, and `languages.json`,
// which says what each one is and which package has it. A package is the same bytes for the same
// contents.
//
//     lua.wasm
//     LICENSE              the one of the grammar
//     queries/*.scm        whole, with the ones they inherit
//     queries/LICENSE
pub fn pack(table: &Table) -> Result<()> {
    let dist = root().join("dist");
    let mut languages = Map::new();

    std::fs::create_dir_all(&dist)?;

    for (name, entry) in &table.entries {
        let mut entry = serde_json::to_value(entry)?;

        if let Some((owner, source)) = table.source(name) {
            let from = match source.upstream() {
                Some(it) => format!("{}#{}", it.git, it.rev),
                None => format!("{}/tree/main/languages/{owner}", env!("CARGO_PKG_REPOSITORY")),
            };
            let file = format!("{name}.tar.gz");
            let package = package(table, name, &source.name).with_context(|| name.clone())?;

            std::fs::write(dist.join(&file), &package)?;

            entry["grammar"] = json!({
                "name": source.name,
                "license": source.license,
                "source": from,
                "package": file,
                "size": package.len(),
                "sha256": sha256(&package),
            });
        }

        languages.insert(name.clone(), entry);
    }

    let index = json!({ "version": env!("CARGO_PKG_VERSION"), "languages": Value::Object(languages), "servers": table.servers });

    std::fs::write(dist.join("languages.json"), serde_json::to_string_pretty(&index)?)?;

    Ok(())
}

fn package(table: &Table, language: &str, grammar: &str) -> Result<Vec<u8>> {
    let built = root().join("grammars");
    let mut out = Builder::new(GzEncoder::new(Vec::new(), Compression::best()));
    let mut queries = Vec::from_iter(table.queries(language)?);

    queries.sort();

    put(&mut out, &format!("{grammar}.wasm"), &read(&built.join(format!("{grammar}.wasm")))?)?;
    put(&mut out, "LICENSE", &read(&built.join(format!("{grammar}.license")))?)?;

    for (kind, query) in queries {
        put(&mut out, &format!("queries/{kind}.scm"), query.as_bytes())?;
    }

    put(&mut out, "queries/LICENSE", &read(&table.folder.join("LICENSE"))?)?;

    Ok(out.into_inner()?.finish()?)
}

fn read(path: &Path) -> Result<Vec<u8>> {
    std::fs::read(path).with_context(|| path.display().to_string())
}

fn put(out: &mut Builder<GzEncoder<Vec<u8>>>, name: &str, bytes: &[u8]) -> Result<()> {
    let mut header = Header::new_gnu();

    header.set_size(bytes.len() as u64);
    header.set_mode(0o644);
    out.append_data(&mut header, name, bytes)?;

    Ok(())
}

pub fn sha256(bytes: &[u8]) -> String {
    Sha256::digest(bytes).iter().map(|byte| format!("{byte:02x}")).collect()
}
