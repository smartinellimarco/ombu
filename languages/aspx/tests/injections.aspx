<%@ Page Language="C#" %>
^^^^^^^^^^^^^^^^^^^^^^^^^ @aspx
<script language="C#" runat="server">
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @aspx
  [Bindable(true)]
  ^^^^^^^^^^^^^^^^ @c_sharp
  public int A { get; set; }
  ^^^^^^^^^^^^^^^^^^^^^^^^^^ @c_sharp
  public int b = 1;
  ^^^^^^^^^^^^^^^^^ @c_sharp
</script>
^^^^^^^^^ @aspx
<script>
^^^^^^^^ @html
  let a = "<%= b %>";
  ^^^^^^^^^ @javascript
           ^^^ @aspx
               ^^ @c_sharp
                 ^^ @aspx
                   ^^ @javascript
</script>
^^^^^^^^^ @html
<% if (a) { %>
^^ @aspx
   ^^^^^^^^^ @c_sharp
            ^^ @aspx
<p class="<%# Eval("a") %>">a</p>
^^^^^^^^^^ @html
          ^^^ @aspx
              ^^^^^^^^^^ @c_sharp
                        ^^ @aspx
                          ^^^^^^^ @html
<% } %>
^^ @aspx
   ^^ @c_sharp
     ^^ @aspx
