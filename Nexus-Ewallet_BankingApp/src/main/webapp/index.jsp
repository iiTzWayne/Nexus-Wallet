<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%-- Check if user has a token in client-side sessionStorage // We redirect to login and let the JS check handle
        auth --%>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Nexus Wallet</title>
        </head>

        <body>
            <script>
                if (sessionStorage.getItem('nexus_token')) {
                    window.location.href = '${pageContext.request.contextPath}/customer/dashboard';
                } else {
                    window.location.href = '${pageContext.request.contextPath}/login.jsp';
                }
            </script>
            <noscript>
                <p>Please <a href="${pageContext.request.contextPath}/login.jsp">click here</a> to login.</p>
            </noscript>
        </body>

        </html>
