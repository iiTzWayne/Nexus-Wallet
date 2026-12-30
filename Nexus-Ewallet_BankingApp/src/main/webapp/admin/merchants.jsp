<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% request.setAttribute("currentPage", "merchants" ); request.setAttribute("pageTitle", "Merchant Management" ); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Merchants - Nexus Admin</title>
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
                                    <h1 class="text-2xl font-bold text-slate-900">Merchant Management</h1>
                                    <p class="text-sm text-slate-500 mt-1">Approve and manage merchant accounts</p>
                                </div>
                                <span id="admin-merchants-count"
                                    class="text-sm font-medium text-slate-500">Loading...</span>
                            </div>

                            <!-- Search -->
                            <div class="mb-6">
                                <div class="admin-search-bar">
                                    <span class="material-symbols-outlined">search</span>
                                    <input type="text" placeholder="Search merchants..."
                                        oninput="filterAdminMerchants(this.value)" />
                                </div>
                            </div>

                            <!-- Table -->
                            <div class="card">
                                <div class="overflow-x-auto">
                                    <table class="data-table">
                                        <thead>
                                            <tr>
                                                <th>Merchant</th>
                                                <th>Phone</th>
                                                <th>Status</th>
                                                <th>Balance</th>
                                                <th>Transactions</th>
                                                <th>Joined</th>
                                                <th>Action</th>
                                            </tr>
                                        </thead>
                                        <tbody id="admin-merchants-tbody">
                                            <tr>
                                                <td colspan="7" class="text-center p-6 text-slate-400">
                                                    <span class="material-symbols-outlined"
                                                        style="font-size:40px;display:block;margin-bottom:0.5rem">hourglass_empty</span>
                                                    Loading merchants...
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
                    initAdminMerchants();
                }
            </script>
        </body>

        </html>