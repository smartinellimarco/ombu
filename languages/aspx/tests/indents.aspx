<%@ Page Language="C#" %>
<script runat="server">
	void a(object b) {
		c = 1;
	}
</script>
<asp:Repeater
    ID="b"
    runat="server"
>
    <ItemTemplate>
        <p>
            <%: a.b %>
        </p>
    </ItemTemplate>
</asp:Repeater>
<% foreach (var a in b) { %>
    <p>c</p>
<% } %>
<%
if (a) {
	b();
}
%>
