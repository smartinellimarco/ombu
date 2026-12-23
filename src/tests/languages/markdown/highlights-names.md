# One
^ @markup.heading.marker
  ^^^ @markup.heading.1

Two
===
^^^ @markup.heading.marker

> quote *it*
  ^^^^^ @markup.quote
        ^^^^ @punctuation.bracket

- a **b**
^^ @markup.list.unnumbered
      ^ @markup.bold
1. c
^^^ @markup.list.numbered
- [x] done `raw` ~~no~~
  ^^^ @markup.list.checked
            ^^^ @markup.raw.inline
                   ^^ @markup.strikethrough
- [ ] todo \* &amp;
  ^^^ @markup.list.unchecked
           ^^ @constant.character.escape
              ^^^^^ @constant.character.escape

```rust
   ^^^^ @label
let a;
```

[ref]: https://a.b "t"
^^^^^^ @markup.link.label
       ^^^^^^^^^^^ @markup.link.url
                   ^^^ @string

| A | B |
  ^ @markup.heading
|---|---|
^^^^^^^^^ @punctuation.special
| c | d |

***
^^^ @punctuation.special
