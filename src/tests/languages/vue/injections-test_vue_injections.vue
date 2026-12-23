<template>
  <span>{{"Text inside interpolation"}}</span>
             ^ @typescript

  <template lang="pug"> a(:href="url") some link title in pug: </template>
                                              ^ @vue

  <template v-if="'text inside directives'"></template>
                   ^ @typescript
</template>
<script> const foo = "1" </script>
           ^ @javascript
<script defer> const foo = "1" </script>
                   ^ @javascript
<script lang="js">function x(){ return 1;}</script>
                                   ^ @javascript
<script lang="ts"> const foo: number = "1" </script>
                                 ^ @typescript
<script lang="ts" defer>const foo: number = 1 </script>
                                 ^ @typescript
<script lang="tsx" defer>const foo: number = 1</script>
                                     ^ @tsx
<style> .bar { .foo{ } } </style>
                     ^ @css
<style scoped> .page.page--news { background: rebeccapurple; } </style>
                     ^ @css
<style lang="css"> .bar { justify-content: center; } </style>
                     ^ @css
<style lang="scss"> .bar { &-baz { } } </style>
                            ^ @scss
<style scoped lang="scss">body{} </style>
                            ^ @scss
