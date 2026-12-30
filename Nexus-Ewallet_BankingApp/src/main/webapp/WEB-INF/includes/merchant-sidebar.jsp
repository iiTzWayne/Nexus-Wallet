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
                    <p>Merchant Portal</p>
                </div>
            </div>

            <div class="sidebar-profile">
                <div class="sidebar-profile-card">
                    <div class="sidebar-avatar"
                        style="background:var(--primary);display:flex;align-items:center;justify-content:center;color:white;font-weight:700;font-size:1rem"
                        id="sidebar-avatar-initials">M</div>
                    <div style="overflow:hidden">
                        <h1 id="sidebar-user-name">Loading...</h1>
                        <p id="sidebar-user-sub">Merchant</p>
                    </div>
                </div>
            </div>

            <nav class="sidebar-nav">
                <a href="${pageContext.request.contextPath}/merchant/dashboard.jsp"
                    class='nav-item <%= "dashboard".equals(currentPage) ? "active" : "" %>'>
                    <span
                        class='material-symbols-outlined <%= "dashboard".equals(currentPage) ? "fill" : "" %>'>dashboard</span>
                    <span>Dashboard</span>
                </a>
                <a href="${pageContext.request.contextPath}/merchant/payment-codes.jsp"
                    class='nav-item <%= "payment-codes".equals(currentPage) ? "active" : "" %>'>
                    <span
                        class='material-symbols-outlined <%= "payment-codes".equals(currentPage) ? "fill" : "" %>'>qr_code_2</span>
                    <span>Payment Codes</span>
                </a>
                <a href="${pageContext.request.contextPath}/merchant/transactions.jsp"
                    class='nav-item <%= "transactions".equals(currentPage) ? "active" : "" %>'>
                    <span
                        class='material-symbols-outlined <%= "transactions".equals(currentPage) ? "fill" : "" %>'>receipt_long</span>
                    <span>Transactions</span>
                </a>
                <a href="${pageContext.request.contextPath}/merchant/withdraw.jsp"
                    class='nav-item <%= "withdraw".equals(currentPage) ? "active" : "" %>'>
                    <span
                        class='material-symbols-outlined <%= "withdraw".equals(currentPage) ? "fill" : "" %>'>account_balance</span>
                    <span>Withdrawals</span>
                </a>
                <a href="${pageContext.request.contextPath}/merchant/settings.jsp"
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
