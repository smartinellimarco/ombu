# One
^ @class.around +22
^ @fold +22
^^^^^ @definition.section
  ^^^ @name

a
^ @class.inside +20

## Two
^ @class.around +18
^ @fold +18
^^^^^^ @definition.section
   ^^^ @name

- a
^ @fold +3
^ @class.inside +16
^^^ @entry.around
  ^ @entry.inside
- b
^ @entry.around +2
^ @fold +2
  ^ @entry.inside +1
  c

```rust
^ @fold +3
^ @function.around +3
let a;
^ @function.inside +1
let b;
```

| a | b |
^ @fold +2
  ^^ @entry.around
  ^^ @entry.inside
      ^^ @entry.around
      ^^ @entry.inside
|---|---|
| c | d |
  ^^ @entry.around
  ^^ @entry.inside
      ^^ @entry.around
      ^^ @entry.inside

Three
^ @definition.section +1
^^^^^ @name
=====

<!-- x -->
^^^^^^^^^^ @comment.around
^^^^^^^^^^ @comment.inside
