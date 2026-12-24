<%! int a; %>
^^^ @jsp
    ^^^^^^^ @java
           ^^ @jsp
<% if (a.b()) { %>
^^ @jsp
   ^^^^^^^^^^^^^ @java
                ^^ @jsp
<p class="<%= a.b() %>">${a.b}</p>
^^^^^^^^^^ @html
          ^^^ @jsp
              ^^^^^^ @java
                    ^^ @jsp
                      ^^ @html
                        ^^ @jsp
                          ^^^ @el
                             ^ @jsp
                              ^^^^ @html
<% } else { %>
^^ @jsp
   ^^^^^^^^^ @java
            ^^ @jsp
<c:out value="${empty a}" />
^^^^^^^^^^^^^^^^ @jsp
                ^^^^^^^ @el
                       ^^^^^ @jsp
<%-- TODO: a --%>
^^^^^^^^^^^^^^^^^ @comment
<% } %>
^^ @jsp
   ^^ @java
     ^^ @jsp
<script>
^^^^^^^^ @html
  let a = ${b};
  ^^^^^^^^ @javascript
          ^^ @jsp
            ^ @el
             ^ @jsp
              ^ @javascript
</script>
^^^^^^^^^ @html
<aui:script>
^^^^^^^^^^^^ @jsp
  <c:if test="${a}">
  ^^^^^^^^^^^^^^ @jsp
                ^ @el
                 ^^^ @jsp
    f("<portlet:namespace />");
    ^^^ @javascript
       ^^^^^^^^^^^^^^^^^^^^^ @jsp
                            ^^^ @javascript
  </c:if>
  ^^^^^^^ @jsp
</aui:script>
^^^^^^^^^^^^^ @jsp
<aui:style>
^^^^^^^^^^^ @jsp
  a { color: red }
  ^^^^^^^^^^^^^^^^ @css
</aui:style>
^^^^^^^^^^^^ @jsp
