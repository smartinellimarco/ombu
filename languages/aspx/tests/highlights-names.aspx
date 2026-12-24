<%@ Page Language="C#" Inherits="A.B" %>
    ^^^^ @keyword.directive
         ^^^^^^^^ @attribute
                 ^ @operator
                  ^^^^ @string
                       ^^^^^^^^ @attribute
                               ^ @operator
                                ^^^^^ @string
<% @Import Namespace="System.Data" %>
    ^^^^^^ @keyword.directive
           ^^^^^^^^^ @attribute
                    ^ @operator
                     ^^^^^^^^^^^^^ @string
<%-- a --%>
^^^^^^^^^^^ @comment.block
<script runat="server">
 ^^^^^^ @tag
        ^^^^^ @attribute
             ^ @operator
              ^^^^^^^^ @string
  void Page_Load(object a, EventArgs e) { b = 1; }
  ^^^^ @type.builtin
       ^^^^^^^^^ @function
                 ^^^^^^ @type.builtin
                        ^ @variable.parameter
                           ^^^^^^^^^ @type
                                     ^ @variable.parameter
                                          ^ @variable
                                            ^ @operator
                                              ^ @constant.numeric.integer
</script>
  ^^^^^^ @tag
<form runat="server">
 ^^^^ @tag
      ^^^^^ @attribute
            ^^^^^^^^ @string
  <asp:TextBox ID="a" runat=server Text='<%# Eval("b") %>' />
   ^^^^^^^^^^^ @tag
               ^^ @attribute
                 ^ @operator
                  ^^^ @string
                      ^^^^^ @attribute
                           ^ @operator
                            ^^^^^^ @string
                                   ^^^^ @attribute
                                       ^ @operator
                                        ^ @string
                                             ^^^^ @function
                                                  ^^^ @string
                                                         ^ @string
  <asp:Repeater ID="b" runat="server">
   ^^^^^^^^^^^^ @tag
                ^^ @attribute
                  ^ @operator
                   ^^^ @string
                       ^^^^^ @attribute
                            ^ @operator
                             ^^^^^^^^ @string
    <ItemTemplate><%: a.b %> <%$ Resources: c %></ItemTemplate>
     ^^^^^^^^^^^^ @constructor
                      ^ @variable
                        ^ @variable.other.member
                                                  ^^^^^^^^^^^^ @constructor
  </asp:Repeater>
    ^^^^^^^^^^^^ @tag
</form>
  ^^^^ @tag
