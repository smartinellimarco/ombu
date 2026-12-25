<c:if test="a">
    <a:b
        c='<%=
            D.<String, Object>e(
                "f", g
            ).h(
                "i", j
            )
        %>'
    />
</c:if>
<aui:script>
    function <portlet:namespace />a() {
        b(
            c,
            {
                d: '<%= e %>',
            }
        );
    }
</aui:script>
