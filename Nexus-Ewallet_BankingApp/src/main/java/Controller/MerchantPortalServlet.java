package Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet({
        "/merchant",
        "/merchant/",
        "/merchant/dashboard",
        "/merchant/payment-codes",
        "/merchant/settings",
        "/merchant/transactions",
        "/merchant/withdraw"
})
public class MerchantPortalServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();
        if (path == null || path.equals("/merchant") || path.equals("/merchant/")) {
            path = "/merchant/dashboard";
        }

        String jspPage;
        switch (path) {
            case "/merchant/dashboard":
                jspPage = "/merchant/dashboard.jsp";
                break;
            case "/merchant/payment-codes":
                jspPage = "/merchant/payment-codes.jsp";
                break;
            case "/merchant/settings":
                jspPage = "/merchant/settings.jsp";
                break;
            case "/merchant/transactions":
                jspPage = "/merchant/transactions.jsp";
                break;
            case "/merchant/withdraw":
                jspPage = "/merchant/withdraw.jsp";
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
        }

        request.getRequestDispatcher(jspPage).forward(request, response);
    }
}
