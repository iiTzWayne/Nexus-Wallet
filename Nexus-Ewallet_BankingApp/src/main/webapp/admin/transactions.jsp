<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% request.setAttribute("currentPage", "transactions" ); request.setAttribute("pageTitle", "All Transactions" ); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Transactions - Nexus Admin</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
        </head>

        <body>
            <div class="app-layout">
                <jsp:include page="/WEB-INF/includes/admin-sidebar.jsp" />
                <div class="main-content">
                    <jsp:include page="/WEB-INF/includes/header.jsp" />
                    <main class="main-scroll">
                        <div class="container-xl">
                            <!-- Page Header -->
                            <div class="flex items-center justify-between mb-6">
                                <div>
                                    <h1 class="text-2xl font-bold text-slate-900">All Transactions</h1>
                                    <p class="text-sm text-slate-500 mt-1">Monitor all platform transactions</p>
                                </div>
                                <span id="admin-tx-count" class="text-sm font-medium text-slate-500">Loading...</span>
                            </div>

                            <!-- Search -->
                            <div class="mb-6">
                                <div class="admin-search-bar">
                                    <span class="material-symbols-outlined">search</span>
                                    <input type="text" placeholder="Search by user, type, or ID..."
                                        oninput="filterAdminTx(this.value)" />
                                </div>
                            </div>

                            <!-- Table -->
                            <div class="card">
                                <div class="overflow-x-auto">
                                    <table class="data-table">
                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>From</th>
                                                <th>To</th>
                                                <th>Type</th>
                                                <th>Amount</th>
                                                <th>Status</th>
                                                <th>Date</th>
                                            </tr>
                                        </thead>
                                        <tbody id="admin-tx-tbody">
                                            <tr>
                                                <td colspan="7" class="text-center p-6 text-slate-400">
                                                    <span class="material-symbols-outlined"
                                                        style="font-size:40px;display:block;margin-bottom:0.5rem">hourglass_empty</span>
                                                    Loading transactions...
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </main>
                </div>
            </div>
            <script src="${pageContext.request.contextPath}/js/api.js?v=2"></script>
            <script src="${pageContext.request.contextPath}/js/app.js?v=5"></script>
            <script>
                if (!requireAdminAuth('${pageContext.request.contextPath}')) { /* redirected */ }
                else {
                    initAdminSidebar();
                    initAdminTransactions();
                }
            </script>
        </body>

        </html>