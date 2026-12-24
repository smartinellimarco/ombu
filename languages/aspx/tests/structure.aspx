<form runat="server">
^ @fold +2
^ @xml-element.around +2
      ^^^^^^^^^^^^^^ @entry.around
            ^^^^^^^^ @entry.inside
  <asp:TextBox ID="a" />
  ^^^^^^^^^^^^^^^^^^^^^^ @xml-element.around
  ^^^^^^^^^^^^^^^^^^^^^^ @xml-element.inside
               ^^^^^^ @entry.around
                  ^^^ @entry.inside
</form>
<%
^ @fold +2
  a();
%>
