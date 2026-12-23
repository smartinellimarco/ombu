mod diff;
mod parsers;
mod queries;
mod query;
mod text;

mod kept;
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
pub use queries::queries;
pub use syntax::{Languages, Parsed, Syntax};

#[cfg(test)]
mod tests;
