<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% String currentPage=(String) request.getAttribute("currentPage"); if (currentPage==null) currentPage="dashboard" ;
        %>
        <aside class="sidebar">
            <div class="sidebar-logo">
                <div class="sidebar-logo-icon">
                    <img src="${pageContext.request.contextPath}/images/nexus-logo.png" alt="Nexus Logo"
                        style="width:100%;height:100%;object-fit:contain;" />
                </div>
                <div>
                    <h1>Nexus</h1>
                    <p>Customer Portal</p>
                </div>
            </div>

            <div class="sidebar-profile">
                <div class="sidebar-profile-card">
                    <div class="sidebar-avatar"
                        style="background:var(--primary);display:flex;align-items:center;justify-content:center;color:white;font-weight:700;font-size:1rem;background-size:cover;background-position:center;"
                        id="sidebar-avatar-initials">U</div>
                    <div style="overflow:hidden">
                        <h1 id="sidebar-user-name">Loading...</h1>
                        <p id="sidebar-user-sub">Customer</p>
                    </div>
                </div>
            </div>

            <nav class="sidebar-nav">
                <a href="${pageContext.request.contextPath}/customer/dashboard"
                    class='nav-item <%= "dashboard".equals(currentPage) ? "active" : "" %>'>
                    <span
                        class='material-symbols-outlined <%= "dashboard".equals(currentPage) ? "fill" : "" %>'>dashboard</span>
                    <span>Dashboard</span>
                </a>
                <a href="${pageContext.request.contextPath}/customer/transactions.jsp"
                    class='nav-item <%= "transactions".equals(currentPage) ? "active" : "" %>'>
                    <span
                        class='material-symbols-outlined <%= "transactions".equals(currentPage) ? "fill" : "" %>'>receipt_long</span>
                    <span>Transactions</span>
                </a>
                <!-- <a href="${pageContext.request.contextPath}/customer/billpay.jsp"
                    class='nav-item <%= "billpay".equals(currentPage) ? "active" : "" %>'>
                    <span
                        class='material-symbols-outlined <%= "billpay".equals(currentPage) ? "fill" : "" %>'>payments</span>
                    <span>Bill Pay</span>
                </a> -->
                <a href="${pageContext.request.contextPath}/customer/cards.jsp"
                    class='nav-item <%= "cards".equals(currentPage) ? "active" : "" %>'>
                    <span
                        class='material-symbols-outlined <%= "cards".equals(currentPage) ? "fill" : "" %>'>credit_card</span>
                    <span>Cards</span>
                </a>
                <!-- <a href="${pageContext.request.contextPath}/customer/savings.jsp"
                    class='nav-item <%= "savings".equals(currentPage) ? "active" : "" %>'>
                    <span
                        class='material-symbols-outlined <%= "savings".equals(currentPage) ? "fill" : "" %>'>savings</span>
                    <span>Savings Goals</span>
                </a> -->
                <a href="${pageContext.request.contextPath}/customer/ai.jsp"
                    class='nav-item <%= "ai".equals(currentPage) ? "active" : "" %>'>
                    <span
                        class='material-symbols-outlined <%= "ai".equals(currentPage) ? "fill" : "" %>'>smart_toy</span>
                    <span>AI Assistant</span>
                </a>
                <a href="${pageContext.request.contextPath}/customer/settings.jsp"
                    class='nav-item <%= "settings".equals(currentPage) ? "active" : "" %>'>
                    <span
                        class='material-symbols-outlined <%= "settings".equals(currentPage) ? "fill" : "" %>'>settings</span>
                    <span>Settings</span>
                </a>
            </nav>

            <div class="sidebar-footer">
                <a href="javascript:void(0)" class="nav-item"
                    onclick="API.logout('${pageContext.request.contextPath}')">
                    <span class="material-symbols-outlined">logout</span>
                    <span>Sign Out</span>
                </a>
            </div>
        </aside>