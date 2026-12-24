class A {
  <template>
    <b class="x">{{@name}}</b>
    ^^^^^^^^^^^^^ @html
                 ^^^^^^^^^ @handlebars
                          ^^^^ @html
  </template>
}
const c = hbs`<i>d</i>`;
              ^^^^^^^^ @html
