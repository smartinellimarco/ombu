<!-- TODO -->
     ^^^^ @comment
<script lang="ts">
const a: number = 1
         ^^^^^^ @typescript
</script>
<template>
  <p @click="go(1)" :a="b" style="color: red">{{ a + 1 }}</p>
             ^^ @typescript
                        ^ @typescript
                                  ^^^^^ @css
                                                 ^ @typescript
</template>
<style lang="scss">
.a { &:hover { color: red } }
       ^^^^^ @scss
</style>
