<!-- a -->
^^^^^^^^^^ @comment.around
^^^^^^^^^^ @comment.inside
<template>
^ @fold +2
^ @xml-element.around +2
  <h1 b="c" :d="e">f</h1>
  ^^^^^^^^^^^^^^^^^^^^^^^ @definition.section
  ^^^^^^^^^^^^^^^^^^^^^^^ @xml-element.around
  ^^^^^^^^^^^^^^^^^^^^^^^ @xml-element.inside
      ^^^^^ @entry.around
        ^^^ @entry.inside
            ^^^^^^ @entry.around
               ^^^ @entry.inside
                   ^ @name
                   ^ @xml-element.inside
</template>
