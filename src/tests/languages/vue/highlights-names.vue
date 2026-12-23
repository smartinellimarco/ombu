<template>
^ @punctuation.bracket
 ^^^^^^^^ @tag
         ^ @punctuation.bracket
  <!-- c -->
  ^^^^^^^^^^ @comment.block
  <FooBar v-for="i in xs" :key="i" @click.prevent="go" #item="a" v-model.trim="b" class="x" v-if="a" />
   ^^^^^^ @type
          ^^^^^ @keyword.control.repeat
               ^ @punctuation.delimiter
                          ^ @punctuation.delimiter
                           ^^^ @attribute
                                   ^ @punctuation.delimiter
                                    ^^^^^ @function.method
                                         ^ @punctuation.delimiter
                                          ^^^^^^^ @keyword.storage.modifier
                                                        ^^^^ @variable
                                                                 ^^^^^^^ @keyword
                                                                         ^^^^ @keyword.storage.modifier
                                                                                  ^^^^^ @attribute
                                                                                        ^^^ @string
                                                                                            ^^^^ @keyword.control.conditional
                                                                                                     ^^ @punctuation.bracket
  <p v-bind:[key]="v">{{ a }} x</p>
   ^ @tag
     ^^^^^^ @keyword
            ^ @punctuation.bracket
             ^^^ @variable
                      ^^ @punctuation.special
                           ^^ @punctuation.special
  <h1>Title</h1>
      ^^^^^ @markup.heading.1
</template>
