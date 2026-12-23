mod parsers;
mod query;
mod text;

mod language;
mod layer;
mod locals;

mod captures;
mod injections;
mod node;
mod syntax;

pub use captures::Capture;
pub use language::Language;
pub use node::Node;
pub use syntax::{Languages, Parsed, Syntax};

#[cfg(test)]
mod tests;
