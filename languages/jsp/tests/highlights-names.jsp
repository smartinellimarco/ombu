<%@ page language="java" import="a.b.*" %>
    ^^^^ @keyword.directive
         ^^^^^^^^ @attribute
                 ^ @operator
                  ^^^^^^ @string
                         ^^^^^^ @attribute
                               ^ @operator
                                ^^^^^^^ @string
<%@ taglib prefix="c" uri='http://a.b/c' %>
    ^^^^^^ @keyword.directive
           ^^^^^^ @attribute
                 ^ @operator
                  ^^^ @string
                      ^^^ @attribute
                         ^ @operator
                          ^^^^^^^^^^^^^^ @string
<%-- a
^^^^^^ @comment.block
  -- b --%>
  ^^^^^^^^^ @comment.block
<%! private int x; %>
    ^^^^^^^ @keyword.storage.modifier
            ^^^ @type.builtin
                ^ @variable
<% if (a > b) { %>
   ^^ @keyword.control.conditional
       ^ @variable
         ^ @operator
           ^ @variable
<a href="<c:url value="/x"/>" class="<%= foo("a") %> ${a['b']}">${b} $x</a>
 ^ @tag
   ^^^^ @attribute
        ^ @string
          ^^^^^ @tag
                ^^^^^ @attribute
                     ^ @operator
                      ^^^^ @string
                            ^ @string
                              ^^^^^ @attribute
                                    ^ @string
                                         ^^^ @function.method
                                             ^^^ @string
                                                       ^ @variable
                                                         ^^^ @string
                                                              ^ @string
                                                                  ^ @variable
                                                                     ^^ @markup.link.text
                                                                         ^ @tag
<% } %>
<c:forEach var="i" items="${list}">
 ^^^^^^^^^ @keyword.control.repeat
           ^^^ @attribute
              ^ @operator
               ^^^ @string
                   ^^^^^ @attribute
                        ^ @operator
                         ^ @string
                            ^^^^ @variable
                                 ^ @string
  <option <c:if test='${i == "a"}'>selected</c:if>>#{i.name}</option>
   ^^^^^^ @tag
           ^^^^ @keyword.control.conditional
                ^^^^ @attribute
                    ^ @operator
                     ^ @string
                        ^ @variable
                          ^^ @operator
                             ^^^ @string
                                 ^ @string
                                   ^^^^^^^^ @attribute
                                             ^^^^ @keyword.control.conditional
                                                     ^ @variable
                                                       ^^^^ @variable.other.member
                                                              ^^^^^^ @tag
</c:forEach>
  ^^^^^^^^^ @keyword.control.repeat
<aui:script use="a">
 ^^^^^^^^^^ @tag
            ^^^ @attribute
               ^ @operator
                ^^^ @string
  let a = "<portlet:namespace />b";
  ^^^ @keyword.storage.type
      ^ @variable
        ^ @operator
          ^ @string
            ^^^^^^^^^^^^^^^^^ @tag
                                ^^ @string
</aui:script>
  ^^^^^^^^^^ @tag
<b a="${\"c\"}"></b>
 ^ @tag
   ^ @attribute
     ^ @string
        ^^^^^ @string
              ^ @string
                  ^ @tag
<c:d e="${\"f\".g('h')}" />
 ^^^ @tag
     ^ @attribute
      ^ @operator
       ^ @string
          ^^^^^ @string
                ^ @function.method
                  ^^^ @string
                       ^ @string
