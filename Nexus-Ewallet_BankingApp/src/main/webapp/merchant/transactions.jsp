<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% request.setAttribute("currentPage", "transactions" ); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Transactions - Merchant - Nexus Wallet</title>
            <!-- Fonts -->
            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
            <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap"
                rel="stylesheet">
            <!-- Icons -->
            <link
                href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200"
                rel="stylesheet" />
            <!-- Global CSS -->
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">

            <style>
                /* ===== Merchant Transactions Premium Overrides ===== */
                .app-layout {
                    font-family: 'Outfit', 'Inter', sans-serif;
                }

                .main-scroll {
                    background: linear-gradient(180deg, #f8fafc 0%, #f1f5f9 100%);
                }

                .dash-welcome {
                    margin-bottom: 2rem;
                    display: flex;
                    justify-content: space-between;
                    align-items: flex-end;
                }

                .dash-welcome h1 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.75rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    letter-spacing: -0.02em;
                }

                .dash-welcome p {
                    font-size: 0.9375rem;
                    color: var(--slate-500);
                    margin-top: 0.25rem;
                }

                .dash-card {
                    background: white;
                    border-radius: 16px;
                    border: 1px solid var(--slate-200);
                    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.03);
                    overflow: hidden;
                }

                /* Filters Bar */
                .filters-bar {
                    padding: 1.25rem 1.5rem;
                    background: #f8fafc;
                    border-bottom: 1px solid var(--slate-100);
                    display: flex;
                    gap: 1rem;
                    align-items: center;
                    justify-content: space-between;
                    flex-wrap: wrap;
                }

                .filter-group {
                    display: flex;
                    gap: 0.75rem;
                    flex: 1;
                    align-items: center;
                }

                .search-wrapper {
                    position: relative;
                    flex: 1;
                    max-width: 320px;
                }

                .search-icon {
                    position: absolute;
                    left: 1rem;
                    top: 50%;
                    transform: translateY(-50%);
                    color: var(--slate-400);
                    font-size: 1.25rem;
                }

                .search-input {
                    width: 100%;
                    padding: 0.625rem 1rem 0.625rem 2.75rem;
                    border: 1px solid var(--slate-200);
                    border-radius: 99px;
                    font-family: 'Outfit', sans-serif;
                    font-size: 0.875rem;
                    background: white;
                    transition: all 0.2s;
                }

                .search-input:focus {
                    outline: none;
                    border-color: #10b981;
                    box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
                }

                .filter-select {
                    padding: 0.625rem 2.5rem 0.625rem 1rem;
                    border: 1px solid var(--slate-200);
                    border-radius: 99px;
                    font-family: 'Outfit', sans-serif;
                    font-size: 0.875rem;
                    background: white;
                    color: var(--slate-700);
                    cursor: pointer;
                    appearance: none;
                    background-image: url("data:image/svg+xml;charset=US-ASCII,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20width%3D%22292.4%22%20height%3D%22292.4%22%3E%3Cpath%20fill%3D%22%2394a3b8%22%20d%3D%22M287%2069.4a17.6%2017.6%200%200%200-13-5.4H18.4c-5%200-9.3%201.8-12.9%205.4A17.6%2017.6%200%200%200%200%2082.2c0%205%201.8%209.3%205.4%2012.9l128%20127.9c3.6%203.6%207.8%205.4%2012.8%205.4s9.2-1.8%2012.8-5.4L287%2095c3.5-3.5%205.4-7.8%205.4-12.8%200-5-1.9-9.2-5.5-12.8z%22%2F%3E%3C%2Fsvg%3E");
                    background-repeat: no-repeat;
                    background-position: right 1rem top 50%;
                    background-size: 0.65rem auto;
                }

                .filter-select:focus {
                    outline: none;
                    border-color: #10b981;
                }

                .btn-export {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.5rem;
                    padding: 0.625rem 1rem;
                    border: 1px solid var(--slate-200);
                    border-radius: 99px;
                    background: white;
                    color: var(--slate-700);
                    font-family: 'Outfit', sans-serif;
                    font-size: 0.875rem;
                    font-weight: 600;
                    cursor: pointer;
                    transition: all 0.2s;
                }

                .btn-export:hover {
                    background: #10b981;
                    border-color: #10b981;
                    color: white;
                }

                /* Datatable */
                .table-responsive {
                    overflow-x: auto;
                    min-height: 400px;
                }

                .data-table {
                    width: 100%;
                    border-collapse: collapse;
                    text-align: left;
                }

                .data-table th,
                .data-table td {
                    padding: 1rem 1.5rem;
                    border-bottom: 1px solid var(--slate-50);
                }

                .data-table th {
                    font-size: 0.75rem;
                    font-weight: 700;
                    color: var(--slate-500);
                    text-transform: uppercase;
                    letter-spacing: 0.05em;
                    background: white;
                    border-bottom: 2px solid var(--slate-100);
                }

                .data-table td {
                    font-size: 0.875rem;
                    color: var(--slate-700);
                    vertical-align: middle;
                }

                .data-table tr:last-child td {
                    border-bottom: none;
                }

                .data-table tbody tr:hover {
                    background: #f8fafc;
                }

                .tx-type-badge {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.375rem;
                    padding: 0.25rem 0.5rem;
                    border-radius: 6px;
                    font-size: 0.75rem;
                    font-weight: 600;
                    background: #f1f5f9;
                    color: var(--slate-700);
                }

                .tx-type-badge .material-symbols-outlined {
                    font-size: 1rem;
                }

                .tx-type-in {
                    background: #ecfdf5;
                    color: #10b981;
                }

                .tx-type-out {
                    background: #eff6ff;
                    color: #2563eb;
                }

                .cell-amount {
                    font-weight: 700;
                    color: var(--slate-900);
                    text-align: right;
                }

                .cell-amount.positive {
                    color: #10b981;
                }

                .cell-date {
                    font-weight: 600;
                    color: var(--slate-900);
                }

                .cell-time {
                    font-size: 0.75rem;
                    color: var(--slate-500);
                    display: block;
                    margin-top: 0.125rem;
                }

                .cell-empty {
                    text-align: center;
                    padding: 4rem 2rem !important;
                    color: var(--slate-400);
                }

                .status-dot {
                    display: inline-block;
                    width: 8px;
                    height: 8px;
                    border-radius: 50%;
                    margin-right: 0.375rem;
                }

                .status-completed {
                    background: #10b981;
                }

                .status-pending {
                    background: #f59e0b;
                }

                .status-failed {
                    background: #ef4444;
                }
            </style>
        </head>

        <body>
            <div class="app-layout">
                <jsp:include page="/WEB-INF/includes/merchant-sidebar.jsp" />

                <div class="main-content">
                    <jsp:include page="/WEB-INF/includes/header.jsp" />

                    <main class="main-scroll">
                        <div class="container-xl">

                            <div class="dash-welcome">
                                <div>
                                    <h1>Transaction History 📊</h1>
                                    <p>Track payments, view details, and monitor all your sales in real-time.</p>
                                </div>
                                <button class="btn-export" onclick="window.print()">
                                    <span class="material-symbols-outlined" style="font-size:18px">download</span>
                                    Export
                                </button>
                            </div>

                            <div class="dash-card">

                                <div class="filters-bar">
                                    <div class="filter-group">
                                        <div class="search-wrapper">
                                            <span class="material-symbols-outlined search-icon">search</span>
                                            <input type="text" id="searchTx" class="search-input"
                                                placeholder="Search by reference or description..."
                                                oninput="MerchantAPI.filterTransactions()">
                                        </div>
                                        <select id="typeFilter" class="filter-select"
                                            onchange="MerchantAPI.filterTransactions()">
                                            <option value="ALL">All Types</option>
                                            <option value="Payment">Payment Received</option>
                                            <option value="Withdrawal">Withdrawal</option>
                                            <option value="TopUp">Top-Up</option>
                                        </select>
                                    </div>
                                    <div style="font-size: 0.8125rem; font-weight: 600; color: var(--slate-500);">
                                        <span id="tx-count">0</span> entries found
                                    </div>
                                </div>

                                <div class="table-responsive">
                                    <table class="data-table" id="transactionsTable">
                                        <thead>
                                            <tr>
                                                <th>Date & Time</th>
                                                <th>Ref Number</th>
                                                <th>Type</th>
                                                <th style="min-width: 180px;">Description</th>
                                                <th>Status</th>
                                                <th style="text-align: right;">Amount</th>
                                            </tr>
                                        </thead>
                                        <tbody id="transactionsBody">
                                            <tr>
                                                <td colspan="6" class="cell-empty">
                                                    <span class="material-symbols-outlined"
                                                        style="font-size:32px;display:block;margin-bottom:0.5rem;opacity:0.5">hourglass_empty</span>
                                                    Loading transactions...
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>

                                    <div id="noDataMessage" class="cell-empty" style="display:none; padding:4rem 2rem;">
                                        <span class="material-symbols-outlined"
                                            style="font-size:40px;display:block;margin-bottom:0.75rem;color:var(--slate-300)">receipt_long</span>
                                        <h3
                                            style="font-size:1.125rem;font-weight:600;color:var(--slate-700);margin:0 0 0.25rem 0">
                                            No transactions found</h3>
                                        <p style="margin:0;font-size:0.875rem">Try adjusting your filters or search
                                            terms.</p>
                                    </div>
                                </div>

                            </div>

                        </div>
                    </main>
                </div>
            </div>

            <!-- Scripts -->
            <script src="${pageContext.request.contextPath}/js/api.js?v=2?v=1.1"></script>
            <script src="${pageContext.request.contextPath}/js/app.js?v=1.1"></script>
            <script src="${pageContext.request.contextPath}/js/merchant.js"></script>

            <script>
                document.addEventListener('DOMContentLoaded', () => {
                    if (!requireAuth('${pageContext.request.contextPath}')) return;
                    initSidebar();

                    const user = API.getUserInfo();
                    if (user && user.role !== 'Merchant') {
                        window.location.href = '${pageContext.request.contextPath}/customer/dashboard';
                        return;
                    }

                    overrideMerchantJSRender();
                    MerchantAPI.loadTransactions();
                });

                // Use custom rendering logic matching the new Emerald theme table structure
                function overrideMerchantJSRender() {
                    MerchantAPI.renderTransactions = function (transactions) {
                        const tbody = document.getElementById('transactionsBody');
                        const noData = document.getElementById('noDataMessage');
                        const table = document.getElementById('transactionsTable');
                        const countEl = document.getElementById('tx-count');

                        tbody.innerHTML = '';
                        countEl.textContent = transactions.length;

                        if (transactions.length === 0) {
                            table.style.display = 'none';
                            noData.style.display = 'block';
                            return;
                        }

                        table.style.display = 'table';
                        noData.style.display = 'none';

                        transactions.forEach(tx => {
                            const typeRaw = tx.type || tx.transactionType || 'UNKNOWN';
                            const isPositive = typeRaw === 'Payment' || typeRaw === 'Received' || typeRaw === 'TopUp' || typeRaw === 'PAYMENT_RECEIVED';

                            const amountClass = isPositive ? 'positive' : '';
                            const sign = isPositive ? '+' : '-';

                            const stRaw = tx.status || 'Completed';
                            const stDot = stRaw.toLowerCase() === 'completed' || stRaw.toLowerCase() === 'success' ? 'completed' : (stRaw.toLowerCase() === 'pending' ? 'pending' : 'failed');

                            const iconName = isPositive ? 'arrow_downward' : 'arrow_upward';
                            const badgeClass = isPositive ? 'tx-type-in' : 'tx-type-out';

                            const dt = new Date(tx.timestamp || tx.transactionDate || Date.now());

                            tbody.innerHTML += `
                        <tr>
                            <td>
                                <span class="cell-date">\${dt.toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' })}</span>
                                <span class="cell-time">\${dt.toLocaleTimeString('en-US', { hour: 'numeric', minute: '2-digit', hour12: true })}</span>
                            </td>
                            <td style="font-family:monospace;font-size:0.875rem;color:var(--slate-500)">
                                #\${tx.transactionID || tx.referenceNumber || '000'}
                            </td>
                            <td>
                                <span class="tx-type-badge \${badgeClass}">
                                    <span class="material-symbols-outlined">\${iconName}</span>
                                    \${typeRaw.replace('_', ' ')}
                                </span>
                            </td>
                            <td>
                                <div style="font-weight:500;color:var(--slate-900)">\${tx.description || tx.otherParty || 'Transaction'}</div>
                                \${tx.otherParty ? '<div style="font-size:0.75rem;color:var(--slate-500)">From: ' + tx.otherParty + '</div>' : ''}
                            </td>
                            <td>
                                <div style="display:flex;align-items:center;font-weight:600;font-size:0.8125rem;color:var(--slate-700)">
                                    <span class="status-dot status-\${stDot}"></span> \${stRaw}
                                </div>
                            </td>
                            <td class="cell-amount \${amountClass}">\${sign}\${API.formatCurrency(tx.amount)}</td>
                        </tr>
                    `;
                        });
                    };
                }
            </script>
        </body>

        </html>
