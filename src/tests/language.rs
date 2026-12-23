use std::collections::HashMap;

use super::grammar;
use crate::Language;

fn failure(name: &str, kind: &str, source: &str) -> String {
    match Language::load(&grammar(name), HashMap::from([(kind.to_string(), source.to_string())])) {
        Ok(_) => panic!("it loaded"),
        Err(e) => format!("{e:#}"),
    }
}

#[test]
fn a_query_that_does_not_compile_says_which_and_where() {
    assert_eq!(
        failure("lua", "highlights", "(comment) @comment\n\n(nope) @x"),
        "highlights: Query error at 3:2. Invalid node type \"nope\""
    );
}

#[test]
fn a_predicate_nobody_knows_is_refused_and_so_is_one_badly_written() {
    let says = |predicate: &str| failure("lua", "folds", &format!("\n((comment) @c {predicate})"));

    assert_eq!(says("(#nope? @c)"), "folds: Query error at 2:1. unknown predicate #nope?");
    assert_eq!(says("(#is-not? global)"), "folds: Query error at 2:1. unknown predicate #is-not? global");
    assert_eq!(says("(#one-line? \"x\")"), "folds: Query error at 2:1. #one-line? takes a capture first");
    assert_eq!(says("(#offset! @c 1 2)"), "folds: Query error at 2:1. #offset! takes a capture and four numbers");
}

#[test]
fn a_file_that_is_no_grammar_or_is_not_there_is_refused() {
    let dir = std::env::temp_dir().join(format!("gauchito-syntax-{}", std::process::id()));
    let path = dir.join("lua.wasm");

    std::fs::create_dir_all(&dir).unwrap();
    std::fs::write(&path, "not wasm").unwrap();

    assert!(Language::load(&path, HashMap::new()).is_err());
    assert!(Language::load(&dir.join("gone.wasm"), HashMap::new()).is_err());

    std::fs::remove_dir_all(&dir).unwrap();
}
