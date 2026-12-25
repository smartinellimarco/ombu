enum A {
^^^^ @keyword.storage.type
     ^ @type
  b: "//c",
  ^ @type.enum.variant
     ^^^^^ @string
  d: "\n//e",
  ^ @type.enum.variant
     ^ @string
      ^^ @constant.character.escape
        ^^^^ @string
}
