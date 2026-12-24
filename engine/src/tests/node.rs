use std::sync::Arc;

use super::{fresh, language, languages};
use crate::Node;

fn say(node: &Node) -> (String, usize, usize) {
    (node.kind().to_string(), node.from(), node.to())
}

fn syntax() -> Arc<crate::Syntax> {
    let source = r#"((string_content) @injection.content (#set! injection.language "json"))"#;
    let known = languages(&[&language("lua", &[("injections", source)]), &language("json", &[])]);

    Arc::new(fresh("x = '[1, 2]' .. y", "lua", &known).1)
}

#[test]
fn a_node_is_the_smallest_of_the_deepest_layer_that_holds_the_range() {
    let syntax = syntax();
    let one = Node::at(&syntax, 6, 7).unwrap();

    assert_eq!((say(&one), one.language(), one.is_named()), (("number".into(), 6, 7), "json", true));
    assert_eq!(say(&Node::at(&syntax, 4, 7).unwrap()), ("string".into(), 4, 12));
    assert_eq!(say(&Node::at(&syntax, 16, 16).unwrap()), ("identifier".into(), 16, 17));
    assert_eq!(say(&Node::at(&syntax, 0, 17).unwrap()), ("assignment_statement".into(), 0, 17));
    assert!(!Node::at(&syntax, 5, 6).unwrap().is_named());
}

#[test]
fn a_comment_is_of_nothing_around_it() {
    let known = languages(&[&language("lua", &[])]);
    let syntax = Arc::new(fresh("x = 1 -- a", "lua", &known).1);

    assert!(Node::at(&syntax, 6, 10).unwrap().is_extra());
    assert!(!Node::at(&syntax, 4, 5).unwrap().is_extra());
}

#[test]
fn a_node_says_the_name_its_language_was_found_by() {
    let source = r#"((string_content) @injection.content (#set! injection.language "jsonc"))"#;
    let (lua, json) = (language("lua", &[("injections", source)]), language("json", &[]));
    let known = [("luau".to_string(), Some(lua)), ("jsonc".to_string(), Some(json))].into();
    let syntax = Arc::new(fresh("x = '[1]'", "luau", &known).1);

    assert_eq!(Node::at(&syntax, 0, 1).unwrap().language(), "luau");
    assert_eq!(Node::at(&syntax, 6, 7).unwrap().language(), "jsonc");
}

#[test]
fn the_walk_up_and_down_crosses_layers() {
    let syntax = syntax();
    let mut at = Node::at(&syntax, 6, 7);
    let mut up = Vec::new();

    while let Some(node) = at {
        up.push(node.kind().to_string());
        at = node.parent();
    }

    assert_eq!(up[..5], ["number", "array", "document", "string_content", "string"]);
    assert_eq!(up.last().unwrap(), "chunk");

    let content = Node::at(&syntax, 4, 5).unwrap().parent().unwrap().children().remove(1);

    assert_eq!(say(&content), ("string_content".into(), 5, 11));
    assert_eq!(content.children().iter().map(say).collect::<Vec<_>>(), [("document".into(), 5, 11)]);
}

#[test]
fn siblings_are_the_ones_of_a_tree() {
    let syntax = syntax();
    let one = Node::at(&syntax, 6, 7).unwrap();
    let comma = one.next().unwrap();

    assert_eq!(say(&comma), (",".into(), 7, 8));
    assert_eq!(say(&comma.next().unwrap()), ("number".into(), 9, 10));
    assert!(comma.prev().unwrap() == one);
    assert!(one.parent().unwrap().parent().unwrap().next().is_none());
}
