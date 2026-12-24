<div>
  <button
    type="a"
    onclick={b}
  >
    {#if a}
      <B class="c" />
    {:else if b}
      <C class="c" />
      {d ? "a" : "b"}
    {:else}
      <D class="c" />
    {/if}
  </button>
</div>
