<!-- c -->
^^^^^^^^^^ @comment.block
<Foo.Bar bind:value={x} on:click|once={go} class="a" {short} {@attach f} />
^ @punctuation.bracket
 ^^^ @type
    ^ @punctuation.delimiter
     ^^^ @type
         ^^^^ @keyword
             ^ @punctuation.delimiter
              ^^^^^ @attribute
                   ^ @punctuation.delimiter
                    ^ @punctuation.special
                      ^ @punctuation.special
                           ^^^^^ @attribute
                                ^ @punctuation.delimiter
                                 ^^^^ @keyword.storage.modifier
                                           ^^^^^ @attribute
                                                 ^^^ @string
                                                               ^^^^^^ @keyword.directive
                                                                         ^^ @punctuation.bracket
{#if a}
^^ @punctuation.special
  ^^ @keyword.control.conditional
      ^ @punctuation.special
  <p class:active={on}>hi {name}</p>
   ^ @tag
{:else if b}
  ^^^^^^^ @keyword.control.conditional
  <h1>Title</h1>
      ^^^^^ @markup.heading.1
{:else}
  ^^^^ @keyword.control.conditional
  {@html raw}
    ^^^^ @keyword.directive
{/if}
  ^^ @keyword.control.conditional
{#each items as item}
  ^^^^ @keyword.control.repeat
             ^^ @keyword.control.repeat
  <br>
{/each}
  ^^^^ @keyword.control.repeat
{#await p}
  ^^^^^ @keyword.control
{:then v}
  ^^^^ @keyword.control
{:catch e}
  ^^^^^ @keyword.control.exception
{/await}
  ^^^^^ @keyword.control
{#snippet row(d)}
  ^^^^^^^ @keyword.function
          ^^^ @function
{/snippet}
  ^^^^^^^ @keyword.function
