use std::sync::{LazyLock, Mutex, PoisonError};

use tree_sitter::{Parser, WasmStore};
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

    let mut parser = Parser::new();

    parser.set_wasm_store(store()?)?;

    Ok(parser)
}

pub(crate) fn give(mut parser: Parser) {
    parser.reset();
    IDLE.lock().unwrap_or_else(PoisonError::into_inner).push(parser);
}
