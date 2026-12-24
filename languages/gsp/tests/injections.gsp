<%@ page import="a.B" %>
^^^^^^^^^^^^^^^^^^^^^^^^ @gsp
<% if (a) { %>
^^ @gsp
   ^^^^^^^^^ @groovy
            ^^ @gsp
<p class="${a ? "b" : "c"}">${b.collect { "${it}" }}</p>
^^^^^^^^^^ @html
          ^^ @gsp
            ^^^^^^^^^^^^^ @groovy
                         ^ @gsp
                          ^^ @html
                            ^^ @gsp
                              ^^^^^^^^^^^^^^^^^^^^^ @groovy
                                                   ^ @gsp
                                                    ^^^^ @html
<% } %>
^^ @gsp
   ^^ @groovy
     ^^ @gsp
<g:if test="a == 'b'"><b>c</b></g:if>
^^^^^^^^^^^^ @gsp
            ^^^^^^^^ @groovy
                    ^^ @gsp
                      ^^^^^^^^ @html
                              ^^^^^^^ @gsp
<g:link params="[c: 1]" action="d">e</g:link>
^^^^^^^^^^^^^^^^ @gsp
                ^^^^^^ @groovy
                      ^^^^^^^^^^^^^ @gsp
                                   ^ @html
                                    ^^^^^^^^^ @gsp
%{-- TODO: a --}%
^^^^^^^^^^^^^^^^^ @comment
<asset:script type="text/javascript">
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @gsp
  let a = "${b}";
  ^^^^^^^^^ @javascript
           ^^ @gsp
             ^ @groovy
              ^ @gsp
               ^^ @javascript
</asset:script>
^^^^^^^^^^^^^^^ @gsp
