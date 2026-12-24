<%@ Language=VBScript %>
    ^^^^^^^^ @attribute
            ^ @operator
             ^^^^^^^^ @string
<!--#include file="a.inc"-->
^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @comment.block
<% Dim a %>
<p class="<%= a %>">b</p>
 ^ @tag
   ^^^^^ @attribute
         ^ @string
              ^^ @string
                  ^ @string
                       ^ @tag
