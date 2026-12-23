class A {
  <template>
    <b class="x">{{@name}}</b>
     ^ @glimmer
       ^^^^^ @glimmer
                   ^^^^^ @glimmer
  </template>
}
const c = hbs`<i>d</i>`;
               ^ @glimmer
