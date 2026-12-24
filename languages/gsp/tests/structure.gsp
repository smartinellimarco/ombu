<g:if test="${a}">
^ @fold +2
^ @xml-element.around +2
      ^^^^^^^^^^^ @entry.around
           ^^^^^^ @entry.inside
                  ^ @xml-element.inside +1
  <g:link controller="b" />
  ^^^^^^^^^^^^^^^^^^^^^^^^^ @xml-element.around
          ^^^^^^^^^^^^^^ @entry.around
                     ^^^ @entry.inside
</g:if>
<%
^ @fold +2
  a()
%>
