<%-- a --%>
^^^^^^^^^^^ @comment.around
^^^^^^^^^^^ @comment.inside
<c:if test="${a}">
^ @fold +2
^ @xml-element.around +2
      ^^^^^^^^^^^ @entry.around
           ^^^^^^ @entry.inside
                  ^ @xml-element.inside +1
  <c:out value="b" />
  ^^^^^^^^^^^^^^^^^^^ @xml-element.around
         ^^^^^^^^^ @entry.around
               ^^^ @entry.inside
</c:if>
<%
^ @fold +2
  a();
%>
