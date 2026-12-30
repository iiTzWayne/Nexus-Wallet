package Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet({
        "/admin",
        "/admin/",
        "/admin/dashboard",
        "/admin/users",
        "/admin/merchants",
        "/admin/transactions",
        "/admin/support"
})
public class AdminPortalServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();
        if (path == null || path.equals("/admin") || path.equals("/admin/")) {
            path = "/admin/dashboard";
        }

        String jspPage;
        switch (path) {
            case "/admin/dashboard":
                jspPage = "/admin/dashboard.jsp";
                break;
            case "/admin/users":
                jspPage = "/admin/users.jsp";
                break;
            case "/admin/merchants":
                jspPage = "/admin/merchants.jsp";
                break;
            case "/admin/transactions":
                jspPage = "/admin/transactions.jsp";
                break;
            case "/admin/support":
                jspPage = "/admin/support.jsp";
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
        }

        request.getRequestDispatcher(jspPage).forward(request, response);
    }
}
