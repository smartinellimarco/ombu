use std::sync::{LazyLock, Mutex, PoisonError};

use tree_sitter::{Language, Parser, WasmStore};
use wasmtime::Engine;

static ENGINE: LazyLock<Engine> = LazyLock::new(Engine::default);
static IDLE: Mutex<Vec<Parser>> = Mutex::new(Vec::new());

pub(crate) fn store() -> anyhow::Result<WasmStore> {
    WasmStore::new(&ENGINE).map_err(|e| anyhow::anyhow!(e.message))
}

// A parser keeps an instance of every grammar it ran, so the ones not in use are kept for the next
// parse. One whose grammar failed is dropped with what it left behind.
pub(crate) fn take() -> anyhow::Result<Parser> {
    if let Some(parser) = IDLE.lock().unwrap_or_else(PoisonError::into_inner).pop() {
        return Ok(parser);
    }

    fresh()
}

fn fresh() -> anyhow::Result<Parser> {
    let mut parser = Parser::new();

    parser.set_wasm_store(store()?)?;

    Ok(parser)
}

// A parser has memory for a hundred or two grammars: a full one is left for a new one.
pub(crate) fn speak(parser: &mut Parser, grammar: &Language) -> anyhow::Result<()> {
    if parser.set_language(grammar).is_err() {
        *parser = fresh()?;
        parser.set_language(grammar)?;
    }

    Ok(())
}

// A reset leaves a parser where its first range starts, with the row and the column that place had, and a parse that
// starts to read there takes them for its own. With no ranges it goes to the start of the text.
pub(crate) fn rewind(parser: &mut Parser) -> anyhow::Result<()> {
    parser.set_included_ranges(&[])?;
    parser.reset();

    Ok(())
}

pub(crate) fn give(mut parser: Parser) {
    parser.reset();
    IDLE.lock().unwrap_or_else(PoisonError::into_inner).push(parser);
}
