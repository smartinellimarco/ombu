<%@ page import="a.B" %>
    ^^^^ @keyword.directive
         ^^^^^^ @attribute
               ^ @operator
                ^^^^^ @string
%{-- a -- }% --}%
^^^^^^^^^^^^^^^^^ @comment.block
<%-- b --%>
^^^^^^^^^^^ @comment.block
<% def a = 1 %>
   ^^^ @keyword.storage.type
       ^ @variable
         ^ @operator
           ^ @constant.numeric.integer
<g:if test="${a}">
 ^^^^ @keyword.control.conditional
      ^^^^ @attribute
          ^ @operator
           ^ @string
              ^ @variable
                ^ @string
  <g:link controller="b" params="[c: 1]">${b.collect { it.c }}</g:link>
   ^^^^^^ @tag
          ^^^^^^^^^^ @attribute
                    ^ @operator
                     ^^^ @string
                         ^^^^^^ @attribute
                               ^ @operator
                                ^ @string
                                  ^ @variable.other.member
                                     ^ @constant.numeric.integer
                                       ^ @string
                                           ^ @variable
                                             ^^^^^^^ @function.method
                                                       ^^ @variable.builtin
                                                          ^ @variable.other.member
                                                                ^^^^^^ @tag
</g:if>
  ^^^^ @keyword.control.conditional
<g:elseif test="a == 'b'">c</g:elseif>
 ^^^^^^^^ @keyword.control.conditional
          ^^^^ @attribute
              ^ @operator
               ^ @string
                ^ @variable
                  ^^ @operator
                     ^^^^ @string
                             ^^^^^^^^ @keyword.control.conditional
<g:each in="${list}" var="i"><%= i %> \${b} $c</g:each>
 ^^^^^^ @keyword.control.repeat
        ^^ @attribute
          ^ @operator
           ^ @string
              ^^^^ @variable
                   ^ @string
                     ^^^ @attribute
                        ^ @operator
                         ^^^ @string
                                 ^ @variable
                                      ^^ @constant.character.escape
                                                ^^^^^^ @keyword.control.repeat
