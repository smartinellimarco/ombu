<%@ page import="a" %>
<g:if test="${a}">
    <g:link
        controller="b"
        params="[c: 1]"
    >
        d
    </g:link>
</g:if>
<g:else>
    <g:each in="${b}" var="c">
        <p>${c}</p>
    </g:each>
</g:else>
<%
if (a) {
	b()
}
%>
<% b.each { c -> %>
    <p>d</p>
<% } %>
<div>
    ${b.collect {
        it.c
    }}
</div>
