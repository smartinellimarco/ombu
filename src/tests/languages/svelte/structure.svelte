<!-- a -->
^^^^^^^^^^ @comment.around
^^^^^^^^^^ @comment.inside
<h1>b</h1>
^^^^^^^^^^ @definition.section
^^^^^^^^^^ @xml-element.around
    ^ @name
    ^ @xml-element.inside
{#snippet c(d, e)}
^ @definition.function +2
^ @fold +2
^ @function.around +2
          ^ @name
            ^ @parameter.around
            ^ @parameter.inside
               ^ @parameter.around
               ^ @parameter.inside
  <p f="g">h</p>
  ^^^^^^^^^^^^^^ @xml-element.around
     ^^^^^ @entry.around
       ^^^ @entry.inside
           ^ @xml-element.inside
{/snippet}
