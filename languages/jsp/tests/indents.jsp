<%@ page import="a" %>
<%
if (a) {
	b();
}
%>
<c:choose>
    <c:when test="a">
        <p>
            a
        </p>
    </c:when>
    <a:b
        c="d"
        e="f"
    />
    <a:b
        c="d"
    >
        <p>a</p>
    </a:b>
</c:choose>
<%
for (int i : a) {
%>
    <p>b</p>
<%
}
%>
<div>
    <%= a(
        b
    ) %>
</div>
