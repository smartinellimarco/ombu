<!-- TODO -->
     ^^^^ @comment
<script>
  let a = 1;
          ^ @javascript
</script>
<p on:click={() => go()} style="color: red">{a}</p>
                   ^^ @javascript
                                ^^^^^ @css
                                             ^ @javascript
{#each xs as x}
       ^^ @javascript
             ^ @javascript
{/each}
<style>
  .a { color: red }
       ^^^^^ @css
</style>
