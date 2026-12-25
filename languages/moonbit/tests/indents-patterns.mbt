pub fn Char::is_whitespace(self : Self) -> Bool {
  self
  is ('\u{85}'
              ^ 4 eof
  | '\u{A0}'
  | '\u{1680}')
}

fn b() -> Unit {
  if self
         ^ 2 eof
    is ('\u{00AD}'
                  ^ 6 eof
    | '\u{0600}'..<='\u{0605}'
    | '\u{061C}') {
    return false
  }
}
