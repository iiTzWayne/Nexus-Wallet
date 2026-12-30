package Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet({
        "/customer",
        "/customer/",
        "/customer/dashboard",
        "/customer/transactions",
        "/customer/billpay",
        "/customer/cards",
        "/customer/savings",
        "/customer/ai",
        "/customer/settings"
})
public class CustomerPortalServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();
        if (path == null || path.equals("/customer") || path.equals("/customer/")) {
            path = "/customer/dashboard";
        }

        String jspPage;
        String currentPage;
        switch (path) {
            case "/customer/dashboard":
                jspPage = "/customer/dashboard.jsp";
                currentPage = "dashboard";
                break;
            case "/customer/transactions":
                jspPage = "/customer/transactions.jsp";
                currentPage = "transactions";
                break;
            case "/customer/billpay":
                jspPage = "/customer/billpay.jsp";
                currentPage = "billpay";
                break;
            case "/customer/cards":
                jspPage = "/customer/cards.jsp";
                currentPage = "cards";
                break;
            case "/customer/savings":
                jspPage = "/customer/savings.jsp";
                currentPage = "savings";
                break;
            case "/customer/ai":
                jspPage = "/customer/ai.jsp";
                currentPage = "ai";
                break;
            case "/customer/settings":
                jspPage = "/customer/settings.jsp";
                currentPage = "settings";
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
        }

        request.setAttribute("currentPage", currentPage);
        request.getRequestDispatcher(jspPage).forward(request, response);
    }
}
