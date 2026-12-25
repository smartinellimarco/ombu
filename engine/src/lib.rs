#![doc = include_str!("../README.md")]

mod diff;
mod parents;
mod parsers;
mod query;
mod stretches;
mod text;

mod kept;
mod language;
mod layer;
mod locals;

mod captures;
mod injections;
mod node;
mod syntax;
mod whole;

pub use captures::Capture;
pub use language::Language;
pub use node::Node;
pub use syntax::{Languages, Parsed, Syntax};
pub use text::Edit;

#[cfg(test)]
mod tests;
