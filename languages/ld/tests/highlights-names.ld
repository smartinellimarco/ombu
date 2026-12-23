/* c */
^^^^^^^ @comment.block
ENTRY(_start)
^^^^^ @keyword
     ^ @punctuation.bracket
      ^^^^^^ @variable
OUTPUT_FORMAT("elf64")
^^^^^^^^^^^^^ @keyword
              ^^^^^^^ @string
INCLUDE a.ld
^^^^^^^ @keyword.control.import
        ^^^^ @string.special.path
MEMORY
^^^^^^ @keyword
{
  FLASH (rx) : ORIGIN = 0x0, LENGTH = 256K
  ^^^^^ @namespace
         ^^ @constant.builtin
               ^^^^^^ @keyword
                      ^ @operator
                        ^^^ @constant.numeric.integer
                             ^^^^^^ @keyword
}
x = 1 + 2;
^ @variable
      ^ @operator
SECTIONS
^^^^^^^^ @keyword
{
  . = 0x100;
  ^ @variable.builtin
  .text : ALIGN(4) {
  ^^^^^ @label
          ^^^^^ @function.builtin
    *(.text .text.*)
    ^ @string.special.path
      ^^^^^ @label
    KEEP(*(SORT(.init)))
    ^^^^ @function.builtin
           ^^^^ @function.builtin
    PROVIDE(z = .);
    ^^^^^^^ @function.builtin
                ^ @variable.builtin
  } > FLASH AT> RAM :phdr
    ^ @operator
      ^^^^^ @namespace
            ^^ @keyword
                     ^^^^ @label
}
PHDRS { text PT_LOAD; }
^^^^^ @keyword
        ^^^^ @label
             ^^^^^^^ @type.builtin
VERSION { V1 { global: a; }; }
^^^^^^^ @keyword
          ^^ @label
               ^^^^^^ @keyword
                       ^ @variable
ASSERT(x > 1, "m")
^^^^^^ @function.builtin
       ^ @variable
