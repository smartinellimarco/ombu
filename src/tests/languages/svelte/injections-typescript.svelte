<script lang="ts">
  let a: number = 1;
         ^^^^^^ @typescript
</script>
<p class={a}>{a}</p>
          ^ @typescript
<style lang="scss">
  .a { &:hover { color: red } }
         ^^^^^ @scss
</style>
