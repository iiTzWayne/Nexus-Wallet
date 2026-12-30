<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% String currentPage=(String) request.getAttribute("currentPage"); if (currentPage==null) currentPage="dashboard" ;
        %>
        <aside class="sidebar">
            <div class="sidebar-logo">
                <div class="sidebar-logo-icon" style="background:var(--slate-900); border-radius:12px;">
                    <img src="${pageContext.request.contextPath}/images/nexus-logo.png" alt="Nexus Logo"
                        style="width:100%; height:100%; object-fit:contain;">
                </div>
                <div>
                    <h1>Nexus</h1>
                    <p>Admin Portal</p>
                </div>
            </div>

            <div class="sidebar-profile">
                <div class="sidebar-profile-card">
                    <div class="sidebar-avatar"
                        style="background:var(--slate-900);display:flex;align-items:center;justify-content:center;color:white;font-weight:700;font-size:1rem"
                        id="sidebar-avatar-initials">A</div>
                    <div style="overflow:hidden">
                        <h1 id="sidebar-user-name">Loading...</h1>
                        <p id="sidebar-user-sub">Administrator</p>
                    </div>
                </div>
            </div>

            <nav class="sidebar-nav">
                <a href="${pageContext.request.contextPath}/admin/dashboard"
                    class='nav-item <%= "dashboard".equals(currentPage) ? "active" : "" %>'>
                    <span
                        class='material-symbols-outlined <%= "dashboard".equals(currentPage) ? "fill" : "" %>'>dashboard</span>
                    <span>Dashboard</span>
                </a>
                <a href="${pageContext.request.contextPath}/admin/users"
                    class='nav-item <%= "users".equals(currentPage) ? "active" : "" %>'>
                    <span
                        class='material-symbols-outlined <%= "users".equals(currentPage) ? "fill" : "" %>'>group</span>
                    <span>Customers</span>
                </a>
                <a href="${pageContext.request.contextPath}/admin/merchants"
                    class='nav-item <%= "merchants".equals(currentPage) ? "active" : "" %>'>
                    <span
                        class='material-symbols-outlined <%= "merchants".equals(currentPage) ? "fill" : "" %>'>storefront</span>
                    <span>Merchants</span>
                </a>
                <a href="${pageContext.request.contextPath}/admin/transactions"
                    class='nav-item <%= "transactions".equals(currentPage) ? "active" : "" %>'>
                    <span
                        class='material-symbols-outlined <%= "transactions".equals(currentPage) ? "fill" : "" %>'>receipt_long</span>
                    <span>Transactions</span>
                </a>
                <a href="${pageContext.request.contextPath}/admin/support"
                    class='nav-item <%= "support".equals(currentPage) ? "active" : "" %>'>
                    <span
                        class='material-symbols-outlined <%= "support".equals(currentPage) ? "fill" : "" %>'>support_agent</span>
                    <span>Support</span>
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