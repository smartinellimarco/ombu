#include <asm/page.h>
^^^^^^^^ @keyword.control.import
         ^^^^^^^^^^^^ @string.special.path
#ifdef CONFIG_64BIT
^^^^^^^ @keyword.directive
       ^^^^^^^^^^^^ @constant
OUTPUT_ARCH(mips)
^^^^^^^^^^^ @keyword
            ^^^^ @variable
#endif
^^^^^^ @keyword.directive
#define SIZE 1
^^^^^^^^ @keyword.directive
        ^^^^ @constant
             ^ @constant.numeric.integer
SECTIONS
^^^^^^^^ @keyword
{
  .text : {
  ^^^^^ @label
    _stext = .;
    ^^^^^^ @variable
           ^ @operator
             ^ @variable.builtin
    TEXT_TEXT
    ^^^^^^^^^ @variable
    *(.fixup)
    ^ @string.special.path
      ^^^^^^ @label
  } :text = 0
     ^^^^ @label
          ^ @operator
            ^ @constant.numeric.integer
  RO_DATA(PAGE_SIZE)
  ^^^^^^^ @function.macro
          ^^^^^^^^^ @variable
#if SIZE > 0
^^^^ @keyword.directive
    ^^^^ @constant
         ^ @operator
           ^ @constant.numeric.integer
  DWARF_DEBUG
  ^^^^^^^^^^^ @function.macro
#endif
^^^^^^ @keyword.directive
}
