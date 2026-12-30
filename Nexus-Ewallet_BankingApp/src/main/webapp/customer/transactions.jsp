<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% request.setAttribute("currentPage", "transactions" ); request.setAttribute("pageTitle", "" ); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Transactions - Nexus Wallet</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
            <style>
                .app-layout {
                    font-family: 'Outfit', 'Inter', sans-serif;
                }

                .main-scroll {
                    background: linear-gradient(180deg, #f8fafc 0%, #f1f5f9 100%);
                }

                /* Page Header */
                .page-title-section {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    flex-wrap: wrap;
                    gap: 1rem;
                    margin-bottom: 1.5rem;
                }

                .page-title-section h1 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.75rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    letter-spacing: -0.02em;
                }

                .page-title-section p {
                    color: var(--slate-500);
                    font-size: 0.9375rem;
                    margin-top: 0.25rem;
                }

                .page-actions {
                    display: flex;
                    gap: 0.75rem;
                }

                .btn-gradient {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.5rem;
                    background: linear-gradient(135deg, #2563eb, #4f46e5);
                    color: white;
                    font-weight: 700;
                    font-size: 0.875rem;
                    padding: 0.75rem 1.25rem;
                    border-radius: 12px;
                    border: none;
                    cursor: pointer;
                    box-shadow: 0 4px 14px rgba(37, 99, 235, 0.3);
                    transition: transform 0.2s, box-shadow 0.2s;
                    font-family: inherit;
                }

                .btn-gradient:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4);
                }

                /* Stats Row */
                .stats-row {
                    display: grid;
                    grid-template-columns: repeat(4, 1fr);
                    gap: 1rem;
                    margin-bottom: 1.5rem;
                }

                .stat-card {
                    background: white;
                    border-radius: 16px;
                    padding: 1.25rem 1.5rem;
                    border: 1px solid var(--slate-200);
                    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
                }

                .stat-card-icon {
                    width: 40px;
                    height: 40px;
                    border-radius: 10px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    margin-bottom: 0.75rem;
                }

                .stat-card-value {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.5rem;
                    font-weight: 700;
                    color: var(--slate-900);
                }

                .stat-card-label {
                    font-size: 0.8125rem;
                    color: var(--slate-500);
                    font-weight: 500;
                    margin-top: 0.125rem;
                }

                /* Data Table Card */
                .table-card {
                    background: white;
                    border-radius: 16px;
                    border: 1px solid var(--slate-200);
                    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
                    overflow: hidden;
                }

                .table-toolbar {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    padding: 1rem 1.5rem;
                    border-bottom: 1px solid var(--slate-100);
                    flex-wrap: wrap;
                    gap: 0.75rem;
                }

                .search-box {
                    position: relative;
                    flex: 1;
                    max-width: 360px;
                }

                .search-box .material-symbols-outlined {
                    position: absolute;
                    left: 12px;
                    top: 50%;
                    transform: translateY(-50%);
                    color: var(--slate-400);
                    font-size: 20px;
                }

                .search-box input {
                    width: 100%;
                    height: 42px;
                    border-radius: 10px;
                    border: 1px solid var(--slate-200);
                    background: var(--slate-50);
                    padding-left: 40px;
                    padding-right: 12px;
                    font-size: 0.875rem;
                    font-family: inherit;
                    color: var(--slate-900);
                    outline: none;
                    transition: all 0.2s;
                }

                .search-box input:focus {
                    border-color: var(--primary);
                    box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
                }

                .filter-chips {
                    display: flex;
                    gap: 0.5rem;
                    flex-wrap: wrap;
                }

                .chip {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.375rem;
                    padding: 0.5rem 1rem;
                    border-radius: 999px;
                    font-size: 0.8125rem;
                    font-weight: 600;
                    cursor: pointer;
                    border: 1px solid var(--slate-200);
                    background: white;
                    color: var(--slate-600);
                    font-family: inherit;
                    transition: all 0.2s;
                }

                .chip:hover {
                    border-color: var(--primary);
                    color: var(--primary);
                }

                .chip.active {
                    background: var(--primary);
                    color: white;
                    border-color: var(--primary);
                }

                /* Table */
                .data-table {
                    width: 100%;
                    border-collapse: collapse;
                }

                .data-table thead th {
                    padding: 0.75rem 1.5rem;
                    text-align: left;
                    font-size: 0.75rem;
                    font-weight: 700;
                    text-transform: uppercase;
                    letter-spacing: 0.05em;
                    color: var(--slate-500);
                    background: var(--slate-50);
                    border-bottom: 1px solid var(--slate-200);
                }

                .data-table tbody tr {
                    transition: background 0.15s;
                }

                .data-table tbody tr:hover {
                    background: #f8fafc;
                }

                .data-table tbody td {
                    padding: 1rem 1.5rem;
                    font-size: 0.875rem;
                    border-bottom: 1px solid var(--slate-100);
                    vertical-align: middle;
                }

                .tx-cell {
                    display: flex;
                    align-items: center;
                    gap: 0.75rem;
                }

                .tx-cell-icon {
                    width: 40px;
                    height: 40px;
                    border-radius: 10px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    flex-shrink: 0;
                }

                .tx-cell-name {
                    font-weight: 600;
                    color: var(--slate-900);
                }

                .tx-cell-desc {
                    font-size: 0.75rem;
                    color: var(--slate-500);
                    margin-top: 0.125rem;
                }

                .type-badge {
                    display: inline-flex;
                    align-items: center;
                    padding: 0.25rem 0.75rem;
                    border-radius: 999px;
                    font-size: 0.75rem;
                    font-weight: 600;
                }

                .status-indicator {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.375rem;
                }

                .status-dot {
                    width: 8px;
                    height: 8px;
                    border-radius: 50%;
                }

                .status-dot.green {
                    background: #22c55e;
                }

                .status-dot.orange {
                    background: #f97316;
                }

                .status-dot.red {
                    background: #ef4444;
                }

                .amount-positive {
                    color: #16a34a;
                    font-weight: 700;
                }

                .amount-negative {
                    color: var(--slate-900);
                    font-weight: 700;
                }

                .table-footer {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    padding: 1rem 1.5rem;
                    border-top: 1px solid var(--slate-100);
                    font-size: 0.875rem;
                    color: var(--slate-500);
                }

                .empty-state {
                    text-align: center;
                    padding: 4rem 2rem;
                    color: var(--slate-400);
                }

                .empty-state .material-symbols-outlined {
                    font-size: 56px;
                    opacity: 0.4;
                    margin-bottom: 1rem;
                    display: block;
                }

                .empty-state h3 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.125rem;
                    font-weight: 600;
                    color: var(--slate-600);
                    margin-bottom: 0.5rem;
                }

                .empty-state p {
                    font-size: 0.875rem;
                    color: var(--slate-400);
                }

                /* Export Button */
                .btn-export {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.5rem;
                    padding: 0.625rem 1rem;
                    border-radius: 10px;
                    border: 1px solid var(--slate-200);
                    background: white;
                    color: var(--slate-700);
                    font-size: 0.8125rem;
                    font-weight: 600;
                    cursor: pointer;
                    font-family: inherit;
                    transition: all 0.15s;
                }

                .btn-export:hover {
                    background: var(--slate-50);
                    border-color: var(--slate-300);
                }

                /* ===== Modal Styles (from dashboard) ===== */
                .qa-modal-overlay {
                    position: fixed;
                    inset: 0;
                    background: rgba(0, 0, 0, 0.5);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    padding: 1rem;
                    z-index: 1000;
                    opacity: 0;
                    pointer-events: none;
                    transition: opacity 0.25s ease;
                }

                .qa-modal-overlay.active {
                    opacity: 1;
                    pointer-events: all;
                }

                .qa-modal {
                    background: white;
                    border-radius: 24px;
                    padding: 2rem;
                    max-width: 420px;
                    width: 100%;
                    box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
                    transform: translateY(10px) scale(0.98);
                    transition: transform 0.3s cubic-bezier(0.16, 1, 0.3, 1);
                }

                .qa-modal-overlay.active .qa-modal {
                    transform: translateY(0) scale(1);
                }

                .qa-modal-header {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    margin-bottom: 1.5rem;
                }

                .qa-modal-header h2 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.375rem;
                    font-weight: 700;
                    color: var(--slate-900);
                }

                .qa-close-btn {
                    width: 36px;
                    height: 36px;
                    border-radius: 10px;
                    border: none;
                    background: var(--slate-100);
                    color: var(--slate-600);
                    cursor: pointer;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    transition: all 0.2s;
                }

                .qa-close-btn:hover {
                    background: var(--slate-200);
                    color: var(--slate-800);
                }

                .qa-form-group {
                    margin-bottom: 1rem;
                }

                .qa-form-group label {
                    display: block;
                    font-size: 0.8125rem;
                    font-weight: 600;
                    color: var(--slate-600);
                    margin-bottom: 0.5rem;
                }

                .qa-input,
                .qa-textarea {
                    width: 100%;
                    height: 44px;
                    border-radius: 10px;
                    border: 1px solid var(--slate-200);
                    background: white;
                    padding: 0 0.875rem;
                    font-size: 0.9375rem;
                    color: var(--slate-900);
                    font-family: inherit;
                    outline: none;
                    transition: all 0.2s;
                }

                .qa-input:focus,
                .qa-textarea:focus {
                    border-color: #3b5bdb;
                    box-shadow: 0 0 0 3px rgba(59, 91, 219, 0.1);
                }

                .qa-textarea {
                    height: auto;
                    min-height: 80px;
                    padding: 0.75rem 0.875rem;
                    resize: vertical;
                }

                .qa-btn-primary {
                    width: 100%;
                    height: 48px;
                    border-radius: 12px;
                    border: none;
                    background: linear-gradient(135deg, #3b5bdb, #5468ff);
                    color: white;
                    font-weight: 600;
                    font-size: 0.9375rem;
                    font-family: inherit;
                    cursor: pointer;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    gap: 0.5rem;
                    transition: all 0.2s;
                    box-shadow: 0 4px 12px rgba(59, 91, 219, 0.25);
                }

                .qa-btn-primary:hover:not(:disabled) {
                    transform: translateY(-1px);
                    box-shadow: 0 6px 16px rgba(59, 91, 219, 0.35);
                }

                .qa-btn-primary:disabled {
                    opacity: 0.7;
                    cursor: not-allowed;
                }

                .topup-preset-btn.selected {
                    background: #e0e7ff !important;
                    border-color: #3b5bdb !important;
                    color: #3b5bdb !important;
                }

                .hidden {
                    display: none !important;
                }

                /* Success Overlay */
                .topup-success-overlay {
                    position: fixed;
                    inset: 0;
                    background: rgba(255, 255, 255, 0.98);
                    display: flex;
                    flex-direction: column;
                    align-items: center;
                    justify-content: center;
                    z-index: 2000;
                    opacity: 0;
                    pointer-events: none;
                    transition: opacity 0.4s ease;
                }

                .topup-success-overlay.active {
                    opacity: 1;
                    pointer-events: all;
                }

                .success-check-wrap {
                    position: relative;
                    width: 120px;
                    height: 120px;
                    margin-bottom: 1.5rem;
                }

                .success-circle {
                    fill: none;
                    stroke: #22c55e;
                    stroke-width: 4;
                    stroke-dasharray: 326;
                    stroke-dashoffset: 326;
                    transform-origin: center;
                    transform: rotate(-90deg);
                }

                .topup-success-overlay.active .success-circle {
                    animation: successCircle 0.5s ease forwards;
                }

                .success-check {
                    fill: none;
                    stroke: #22c55e;
                    stroke-width: 4;
                    stroke-linecap: round;
                    stroke-linejoin: round;
                    stroke-dasharray: 80;
                    stroke-dashoffset: 80;
                }

                .topup-success-overlay.active .success-check {
                    animation: successCheck 0.4s ease 0.3s forwards;
                }

                .success-pulse {
                    position: absolute;
                    inset: -10px;
                    border-radius: 50%;
                    background: rgba(34, 197, 94, 0.15);
                    transform: scale(0.5);
                    opacity: 0;
                }

                .topup-success-overlay.active .success-pulse {
                    animation: pulseRing 0.6s ease 0.5s forwards;
                }

                @keyframes successCircle {
                    to {
                        stroke-dashoffset: 0;
                    }
                }

                @keyframes successCheck {
                    to {
                        stroke-dashoffset: 0;
                    }
                }

                @keyframes pulseRing {
                    0% {
                        transform: scale(0.5);
                        opacity: 0.8;
                    }

                    100% {
                        transform: scale(1.5);
                        opacity: 0;
                    }
                }

                .success-title {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.5rem;
                    font-weight: 700;
                    color: #166534;
                    margin-bottom: 0.5rem;
                }

                .success-amount-display {
                    font-family: 'Outfit', sans-serif;
                    font-size: 2.5rem;
                    font-weight: 800;
                    color: #15803d;
                    margin-bottom: 0.5rem;
                }

                .success-subtitle {
                    font-size: 0.9375rem;
                    color: #4b5563;
                }

                .confetti-container {
                    position: fixed;
                    inset: 0;
                    pointer-events: none;
                    z-index: 2001;
                    overflow: hidden;
                }

                .confetti-piece {
                    position: absolute;
                    top: -10px;
                    animation: confettiFall linear forwards;
                }

                @keyframes confettiFall {
                    0% {
                        transform: translateY(0) rotate(0deg);
                        opacity: 1;
                    }

                    100% {
                        transform: translateY(100vh) rotate(720deg);
                        opacity: 0;
                    }
                }

                @media (max-width: 768px) {
                    .stats-row {
                        grid-template-columns: repeat(2, 1fr);
                    }

                    .table-toolbar {
                        flex-direction: column;
                        align-items: stretch;
                    }

                    .search-box {
                        max-width: 100%;
                    }
                }
            </style>
        </head>

        <body>
            <div class="app-layout">
                <jsp:include page="/WEB-INF/includes/sidebar.jsp" />
                <div class="main-content">
                    <jsp:include page="/WEB-INF/includes/header.jsp" />
                    <main class="main-scroll">
                        <div class="container-xl">
                            <!-- Page Header -->
                            <div class="page-title-section">
                                <div>
                                    <h1>Transaction History</h1>
                                    <p>View and manage your recent financial activity.</p>
                                </div>
                                <div class="page-actions">
                                    <button class="btn-export" onclick="exportTransactions()">
                                        <span class="material-symbols-outlined" style="font-size:18px">download</span>
                                        Export
                                    </button>
                                    <button class="btn-gradient" onclick="handleSendMoney()">
                                        <span class="material-symbols-outlined" style="font-size:18px">send</span>
                                        Send Money
                                    </button>
                                    <button class="btn-gradient" onclick="handleTopUp()"
                                        style="background:linear-gradient(135deg,#059669,#10b981);">
                                        <span class="material-symbols-outlined" style="font-size:18px">add_circle</span>
                                        Top Up
                                    </button>
                                </div>
                            </div>

                            <!-- Stats Cards -->
                            <div class="stats-row">
                                <div class="stat-card">
                                    <div class="stat-card-icon" style="background:#eff6ff;color:#2563eb;">
                                        <span class="material-symbols-outlined">receipt_long</span>
                                    </div>
                                    <div class="stat-card-value" id="stat-total-count">0</div>
                                    <div class="stat-card-label">Total Transactions</div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-card-icon" style="background:#f0fdf4;color:#16a34a;">
                                        <span class="material-symbols-outlined">arrow_downward</span>
                                    </div>
                                    <div class="stat-card-value" id="stat-income">RM 0.00</div>
                                    <div class="stat-card-label">Total Income</div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-card-icon" style="background:#fef2f2;color:#dc2626;">
                                        <span class="material-symbols-outlined">arrow_upward</span>
                                    </div>
                                    <div class="stat-card-value" id="stat-expense">RM 0.00</div>
                                    <div class="stat-card-label">Total Expenses</div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-card-icon" style="background:#faf5ff;color:#9333ea;">
                                        <span class="material-symbols-outlined">trending_up</span>
                                    </div>
                                    <div class="stat-card-value" id="stat-net">RM 0.00</div>
                                    <div class="stat-card-label">Net Flow</div>
                                </div>
                            </div>

                            <!-- Transactions Table -->
                            <div class="table-card">
                                <div class="table-toolbar">
                                    <div class="search-box">
                                        <span class="material-symbols-outlined">search</span>
                                        <input type="text" id="tx-search" placeholder="Search transactions..."
                                            oninput="filterTransactions(this.value)" />
                                    </div>
                                    <div class="filter-chips">
                                        <button class="chip active" onclick="setTypeFilter('all', this)">All</button>
                                        <button class="chip" onclick="setTypeFilter('TopUp', this)">Top Up</button>
                                        <button class="chip" onclick="setTypeFilter('Send', this)">Sent</button>
                                        <button class="chip" onclick="setTypeFilter('Received', this)">Received</button>
                                        <button class="chip" onclick="setTypeFilter('Payment', this)">Payment</button>
                                    </div>
                                </div>

                                <div class="overflow-x-auto">
                                    <table class="data-table">
                                        <thead>
                                            <tr>
                                                <th>Transaction</th>
                                                <th>Type</th>
                                                <th>Date</th>
                                                <th>Status</th>
                                                <th style="text-align:right">Amount</th>
                                            </tr>
                                        </thead>
                                        <tbody id="tx-table-body">
                                            <tr>
                                                <td colspan="5">
                                                    <div class="empty-state">
                                                        <span class="material-symbols-outlined">hourglass_empty</span>
                                                        <h3>Loading transactions...</h3>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>

                                <div class="table-footer">
                                    <span id="tx-count">Loading...</span>
                                </div>
                            </div>
                        </div>
                    </main>
                </div>
            </div>

            <script src="${pageContext.request.contextPath}/js/api.js?v=2"></script>
            <script src="${pageContext.request.contextPath}/js/app.js"></script>
            <script>
                let currentTypeFilter = 'all';

                if (requireAuth('${pageContext.request.contextPath}')) {
                    initSidebar();
                    initTransactionsPage();
                }

                async function initTransactionsPage() {
                    try {
                        allTransactions = await API.getTransactions();
                        renderTransactionTable(allTransactions);
                        updateStats(allTransactions);
                    } catch (e) {
                        console.error('Transactions error:', e);
                        const tbody = document.getElementById('tx-table-body');
                        if (tbody) tbody.innerHTML = '<tr><td colspan="5"><div class="empty-state"><span class="material-symbols-outlined">error_outline</span><h3>Failed to load transactions</h3><p>' + e.message + '</p></div></td></tr>';
                    }
                }

                function updateStats(txList) {
                    const totalCount = txList.length;
                    let income = 0, expense = 0;
                    txList.forEach(tx => {
                        const isPositive = tx.type === 'TopUp' || tx.type === 'Received';
                        if (isPositive) income += tx.amount;
                        else expense += tx.amount;
                    });

                    document.getElementById('stat-total-count').textContent = totalCount;
                    document.getElementById('stat-income').textContent = formatCurrency(income);
                    document.getElementById('stat-expense').textContent = formatCurrency(expense);
                    const net = income - expense;
                    const netEl = document.getElementById('stat-net');
                    netEl.textContent = (net >= 0 ? '+' : '-') + ' ' + formatCurrency(Math.abs(net));
                    netEl.style.color = net >= 0 ? '#16a34a' : '#dc2626';
                }

                function setTypeFilter(type, btn) {
                    currentTypeFilter = type;
                    document.querySelectorAll('.chip').forEach(c => c.classList.remove('active'));
                    btn.classList.add('active');

                    const searchVal = document.getElementById('tx-search').value.trim();
                    applyFilters(searchVal);
                }

                function filterTransactions(query) {
                    applyFilters(query);
                }

                function applyFilters(query) {
                    let filtered = [...allTransactions];
                    if (currentTypeFilter !== 'all') {
                        filtered = filtered.filter(tx => tx.type === currentTypeFilter);
                    }
                    if (query) {
                        const q = query.toLowerCase();
                        filtered = filtered.filter(tx =>
                            (tx.otherParty && tx.otherParty.toLowerCase().includes(q)) ||
                            (tx.description && tx.description.toLowerCase().includes(q)) ||
                            (tx.type && tx.type.toLowerCase().includes(q)) ||
                            String(tx.amount).includes(q)
                        );
                    }
                    renderTransactionTable(filtered);
                }

                function renderTransactionTable(txList) {
                    const tbody = document.getElementById('tx-table-body');
                    const countEl = document.getElementById('tx-count');
                    if (!tbody) return;

                    if (txList.length === 0) {
                        tbody.innerHTML = '<tr><td colspan="5"><div class="empty-state"><span class="material-symbols-outlined">search_off</span><h3>No transactions found</h3><p>Try adjusting your search or filters.</p></div></td></tr>';
                        if (countEl) countEl.textContent = 'Showing 0 results';
                        return;
                    }

                    const typeColorMap = {
                        'TopUp': { bg: '#f0fdf4', color: '#16a34a', badge: '#dcfce7' },
                        'SendMoney': { bg: '#eff6ff', color: '#2563eb', badge: '#dbeafe' },
                        'Received': { bg: '#f0fdf4', color: '#059669', badge: '#d1fae5' },
                        'Payment': { bg: '#fff7ed', color: '#ea580c', badge: '#ffedd5' },
                        'Withdrawal': { bg: '#faf5ff', color: '#9333ea', badge: '#f3e8ff' },
                        'Conversion': { bg: '#eff6ff', color: '#2563eb', badge: '#dbeafe' }
                    };

                    tbody.innerHTML = txList.map(tx => {
                        const icon = getTxIcon(tx.type);
                        const isPositive = tx.type === 'TopUp' || tx.type === 'Received';
                        const statusCls = getStatusClass(tx.status);
                        const dotCls = statusCls === 'completed' ? 'green' : statusCls === 'pending' ? 'orange' : 'red';
                        const statusLabel = { completed: 'Completed', pending: 'Pending', failed: 'Failed' }[statusCls] || tx.status;
                        const tc = typeColorMap[tx.type] || { bg: '#f1f5f9', color: '#475569', badge: '#e2e8f0' };

                        return '<tr>' +
                            '<td><div class="tx-cell">' +
                            '<div class="tx-cell-icon" style="background:' + icon.bg + ';color:' + icon.color + '"><span class="material-symbols-outlined" style="font-size:20px">' + icon.icon + '</span></div>' +
                            '<div><div class="tx-cell-name">' + (tx.otherParty || tx.type) + '</div><div class="tx-cell-desc">' + (tx.description || '') + '</div></div>' +
                            '</div></td>' +
                            '<td><span class="type-badge" style="background:' + tc.badge + ';color:' + tc.color + '">' + tx.type + '</span></td>' +
                            '<td><span style="color:var(--slate-900)">' + formatDate(tx.timestamp) + '</span><br><span style="font-size:0.75rem;color:var(--slate-500)">' + formatTime(tx.timestamp) + '</span></td>' +
                            '<td><span class="status-indicator"><span class="status-dot ' + dotCls + '"></span><span style="font-weight:500;color:var(--slate-700)">' + statusLabel + '</span></span></td>' +
                            '<td style="text-align:right"><span class="' + (isPositive ? 'amount-positive' : 'amount-negative') + '">' + (isPositive ? '+' : '-') + ' ' + formatCurrency(tx.amount) + '</span></td>' +
                            '</tr>';
                    }).join('');

                    if (countEl) countEl.textContent = 'Showing ' + txList.length + ' results';
                }

                function exportTransactions() {
                    if (!allTransactions || allTransactions.length === 0) {
                        API.showNotification('No transactions to export.', 'info');
                        return;
                    }
                    let csv = 'Date & Time,Type,Description,Other Party,Amount,Status\n';
                    allTransactions.forEach(tx => {
                        const isPositive = tx.type === 'TopUp' || tx.type === 'Received';
                        csv += '"' + formatDateTimeCSV(tx.timestamp) + '","' + tx.type + '","' + (tx.description || '') + '","' + (tx.otherParty || '') + '","' + (isPositive ? '+' : '-') + tx.amount + '","' + (tx.status || 'Completed') + '"\n';
                    });
                    const blob = new Blob([csv], { type: 'text/csv' });
                    const url = window.URL.createObjectURL(blob);
                    const a = document.createElement('a');
                    a.href = url;
                    a.download = 'nexus_transactions_' + new Date().toISOString().slice(0, 10) + '.csv';
                    a.click();
                    window.URL.revokeObjectURL(url);
                }

                // ===== Handle Send Money Button =====
                function handleSendMoney() {
                    openSendModal();
                }

                // ===== Handle Top Up Button =====
                function handleTopUp() {
                    openTopUpModal();
                }

                // ===== SEND MONEY MODAL =====
                async function openSendModal() {
                    let savedCards = [];
                    try {
                        savedCards = await API.getCards();
                    } catch (e) {
                        console.error('Failed to load virtual cards:', e);
                    }
                    const hasActiveCard = savedCards.some(c => c.status === 'Active' && !c.isFrozen);
                    if (!hasActiveCard) {
                        API.showNotification('You need an active (unfrozen) virtual card to send money.', 'error');
                        if (savedCards.length === 0) {
                            setTimeout(() => { window.location.href = contextPath + '/customer/cards.jsp'; }, 1500);
                        }
                        return;
                    }
                    document.getElementById('send-recipient').value = '';
                    document.getElementById('send-amount').value = '';
                    document.getElementById('send-note').value = '';
                    document.getElementById('send-confirm-btn').disabled = false;
                    document.getElementById('send-confirm-btn').innerHTML = '<span class="material-symbols-outlined" style="font-size:20px">send</span> Send Money';
                    document.getElementById('send-overlay').classList.add('active');
                    setTimeout(() => document.getElementById('send-recipient').focus(), 150);
                }

                function closeSendModal() {
                    document.getElementById('send-overlay').classList.remove('active');
                }

                async function processSend() {
                    const recipient = document.getElementById('send-recipient').value.trim();
                    const amount = parseFloat(document.getElementById('send-amount').value);
                    const note = document.getElementById('send-note').value.trim();
                    const btn = document.getElementById('send-confirm-btn');

                    if (!recipient) { API.showNotification('Please enter a recipient.', 'warning'); return; }
                    if (isNaN(amount) || amount < 1) { API.showNotification('Please enter a valid amount (min RM 1).', 'warning'); return; }

                    const originalHTML = btn.innerHTML;
                    btn.disabled = true;
                    btn.innerHTML = '<span class="material-symbols-outlined" style="font-size:20px;animation:spin 1s linear infinite">autorenew</span> Sending...';

                    try {
                        await API.sendMoney(recipient, amount, note || 'Transfer');
                        closeSendModal();
                        showSuccessAnimation(amount, null, 'Money Sent!', 'Sent to ' + recipient);
                    } catch (e) {
                        API.showNotification('Send failed: ' + e.message, 'error');
                        btn.disabled = false;
                        btn.innerHTML = originalHTML;
                    }
                }

                // ===== TOP UP MODAL =====
                let topUpAmount = 50;
                let topUpCustomMode = false;

                async function openTopUpModal() {
                    let savedCards = [];
                    try {
                        savedCards = await API.getCards();
                    } catch (e) {
                        console.error('Failed to load virtual cards:', e);
                    }
                    const hasActiveCard = savedCards.some(c => c.status === 'Active' && !c.isFrozen);
                    if (!hasActiveCard) {
                        API.showNotification('You need an active (unfrozen) virtual card to top up your wallet.', 'error');
                        if (savedCards.length === 0) {
                            setTimeout(() => { window.location.href = contextPath + '/customer/cards.jsp'; }, 1500);
                        }
                        return;
                    }
                    topUpAmount = 50;
                    topUpCustomMode = false;
                    document.getElementById('topup-display').textContent = '50';
                    document.getElementById('topup-custom-wrap').style.display = 'none';
                    document.getElementById('topup-min-note').textContent = 'Min reload amount is RM 20';
                    document.getElementById('topup-min-note').classList.remove('error');
                    document.getElementById('topup-confirm-btn').disabled = false;
                    document.querySelectorAll('.topup-preset-btn').forEach((b, i) => {
                        b.classList.toggle('selected', i === 0);
                    });
                    document.getElementById('topup-overlay').classList.add('active');
                }

                function closeTopUpModal() {
                    document.getElementById('topup-overlay').classList.remove('active');
                    setTimeout(() => {
                        document.getElementById('topup-step-password').classList.add('hidden');
                        document.getElementById('topup-step-amount').classList.remove('hidden');
                    }, 300);
                }

                function selectTopUpPreset(btn, amount) {
                    topUpAmount = amount;
                    topUpCustomMode = false;
                    document.getElementById('topup-display').textContent = amount;
                    document.getElementById('topup-custom-wrap').style.display = 'none';
                    document.getElementById('topup-min-note').textContent = 'Min reload amount is RM 20';
                    document.getElementById('topup-min-note').classList.remove('error');
                    document.getElementById('topup-confirm-btn').disabled = false;
                    document.querySelectorAll('.topup-preset-btn').forEach(b => b.classList.remove('selected'));
                    btn.classList.add('selected');
                }

                function showCustomTopUp() {
                    topUpCustomMode = true;
                    topUpAmount = 0;
                    document.getElementById('topup-display').textContent = '0';
                    document.getElementById('topup-custom-wrap').style.display = 'block';
                    document.getElementById('topup-custom-input').value = '';
                    document.getElementById('topup-custom-input').focus();
                    document.getElementById('topup-confirm-btn').disabled = true;
                    document.querySelectorAll('.topup-preset-btn').forEach(b => b.classList.remove('selected'));
                    const btns = document.querySelectorAll('.topup-preset-btn');
                    btns[btns.length - 1].classList.add('selected');
                }

                function handleCustomTopUpInput(input) {
                    const val = parseFloat(input.value);
                    const note = document.getElementById('topup-min-note');
                    const confirmBtn = document.getElementById('topup-confirm-btn');

                    if (isNaN(val) || val <= 0) {
                        topUpAmount = 0;
                        document.getElementById('topup-display').textContent = '0';
                        confirmBtn.disabled = true;
                        note.textContent = 'Min reload amount is RM 20';
                        note.classList.remove('error');
                        return;
                    }

                    document.getElementById('topup-display').textContent = val.toLocaleString();

                    if (val < 20) {
                        note.textContent = 'Minimum top up is RM 20';
                        note.classList.add('error');
                        confirmBtn.disabled = true;
                        topUpAmount = 0;
                    } else {
                        note.textContent = 'Min reload amount is RM 20';
                        note.classList.remove('error');
                        confirmBtn.disabled = false;
                        topUpAmount = val;
                    }
                }

                function showPasswordStep() {
                    if (topUpAmount < 20) { API.showNotification('Minimum top up amount is RM 20.', 'warning'); return; }
                    document.getElementById('topup-pw-amount').textContent = topUpAmount.toLocaleString();
                    document.getElementById('topup-pw-input').value = '';
                    document.getElementById('topup-pw-error').textContent = '';
                    document.getElementById('topup-pw-input').classList.remove('error');
                    document.getElementById('topup-step-amount').classList.add('hidden');
                    document.getElementById('topup-step-password').classList.remove('hidden');
                    setTimeout(() => document.getElementById('topup-pw-input').focus(), 100);
                }

                function backToAmountStep() {
                    document.getElementById('topup-step-password').classList.add('hidden');
                    document.getElementById('topup-step-amount').classList.remove('hidden');
                }

                function togglePwVisibility() {
                    const input = document.getElementById('topup-pw-input');
                    const icon = document.getElementById('pw-toggle-icon');
                    if (input.type === 'password') {
                        input.type = 'text'; icon.textContent = 'visibility_off';
                    } else {
                        input.type = 'password'; icon.textContent = 'visibility';
                    }
                }

                async function processTopUp() {
                    const pw = document.getElementById('topup-pw-input').value;
                    const errEl = document.getElementById('topup-pw-error');
                    const pwInput = document.getElementById('topup-pw-input');
                    const confirmBtn = document.getElementById('topup-pw-confirm');

                    if (!pw) {
                        errEl.textContent = 'Please enter your password';
                        pwInput.classList.add('error');
                        setTimeout(() => pwInput.classList.remove('error'), 600);
                        return;
                    }

                    const user = API.getUserInfo();
                    const originalHTML = confirmBtn.innerHTML;
                    confirmBtn.disabled = true;
                    confirmBtn.innerHTML = '<span class="material-symbols-outlined" style="font-size:20px;animation:spin 1s linear infinite">autorenew</span> Verifying...';

                    try {
                        await API.login(user.username || user.email, pw);
                    } catch (e) {
                        errEl.textContent = 'Incorrect password. Please try again.';
                        pwInput.classList.add('error');
                        setTimeout(() => pwInput.classList.remove('error'), 600);
                        confirmBtn.disabled = false;
                        confirmBtn.innerHTML = originalHTML;
                        return;
                    }

                    confirmBtn.innerHTML = '<span class="material-symbols-outlined" style="font-size:20px;animation:spin 1s linear infinite">autorenew</span> Processing...';

                    try {
                        const result = await API.topUp(topUpAmount);
                        closeTopUpModal();
                        showSuccessAnimation(topUpAmount, result.balance, 'Top Up Successful!', 'Your wallet has been topped up successfully');
                    } catch (e) {
                        errEl.textContent = 'Top up failed: ' + e.message;
                        confirmBtn.disabled = false;
                        confirmBtn.innerHTML = originalHTML;
                    }
                }

                // ===== Success Animation =====
                function showSuccessAnimation(amount, newBalance, title, subtitle) {
                    document.getElementById('success-title-text').textContent = title || 'Top Up Successful!';
                    document.getElementById('success-amount').textContent = 'RM ' + parseFloat(amount).toFixed(2);
                    document.getElementById('success-subtitle-text').textContent = subtitle || 'Your wallet has been topped up successfully';
                    generateConfetti();
                    document.getElementById('topup-success-overlay').classList.add('active');
                    setTimeout(() => {
                        document.getElementById('topup-success-overlay').classList.remove('active');
                        location.reload();
                    }, 2500);
                }

                function generateConfetti() {
                    const container = document.getElementById('confetti-container');
                    container.innerHTML = '';
                    const colors = ['#2563eb', '#7c3aed', '#22c55e', '#f59e0b', '#ec4899', '#06b6d4'];
                    for (let i = 0; i < 50; i++) {
                        const piece = document.createElement('div');
                        piece.className = 'confetti-piece';
                        piece.style.left = Math.random() * 100 + '%';
                        piece.style.top = '-10px';
                        piece.style.background = colors[Math.floor(Math.random() * colors.length)];
                        piece.style.width = (6 + Math.random() * 8) + 'px';
                        piece.style.height = (6 + Math.random() * 8) + 'px';
                        piece.style.animationDelay = (Math.random() * 0.8) + 's';
                        piece.style.animationDuration = (1.5 + Math.random() * 1.5) + 's';
                        if (Math.random() > 0.5) piece.style.borderRadius = '50%';
                        container.appendChild(piece);
                    }
                }
            </script>

            <!-- ===== SEND MONEY MODAL ===== -->
            <div class="qa-modal-overlay" id="send-overlay" onclick="if(event.target===this) closeSendModal()">
                <div class="qa-modal qa-modal-sm">
                    <div class="qa-modal-header"
                        style="justify-content:center; position:relative; margin-bottom:1.5rem;">
                        <h2 style="font-size:1.25rem;">Send Money</h2>
                        <button class="qa-close-btn" onclick="closeSendModal()"
                            style="position:absolute; right:0; top:50%; transform:translateY(-50%);">
                            <span class="material-symbols-outlined" style="font-size:18px">close</span>
                        </button>
                    </div>
                    <div class="qa-form-group">
                        <label>Recipient (Email, Username, or Phone)</label>
                        <input type="text" class="qa-input" id="send-recipient"
                            style="border:1px solid #3b5bdb; border-radius:8px;"
                            placeholder="e.g. john@email.com or +60123456789" />
                    </div>
                    <div class="qa-form-group">
                        <label>Amount (RM)</label>
                        <input type="number" class="qa-input" id="send-amount" placeholder="0.00" min="1" step="0.01"
                            style="font-weight:700;font-size:1.125rem; border:1px solid #cbd5e1; border-radius:8px;" />
                    </div>
                    <div class="qa-form-group">
                        <label>Note (Optional)</label>
                        <textarea class="qa-textarea" id="send-note" placeholder="What's this for?"
                            style="border:1px solid #cbd5e1; border-radius:8px;"></textarea>
                    </div>
                    <button class="qa-btn-primary" id="send-confirm-btn" onclick="processSend()">
                        <span class="material-symbols-outlined" style="font-size:20px">send</span>
                        Send Money
                    </button>
                </div>
            </div>

            <!-- ===== TOP UP MODAL ===== -->
            <div class="qa-modal-overlay" id="topup-overlay" onclick="if(event.target===this) closeTopUpModal()">
                <div class="qa-modal qa-modal-sm" style="text-align:center;">
                    <!-- STEP 1: Amount Selection -->
                    <div id="topup-step-amount" class="topup-step">
                        <div class="qa-modal-header"
                            style="justify-content:center; position:relative; margin-bottom:1.5rem;">
                            <h2 style="font-size:1.25rem;">Top Up Wallet</h2>
                            <button class="qa-close-btn" onclick="closeTopUpModal()"
                                style="position:absolute; right:0; top:50%; transform:translateY(-50%);">
                                <span class="material-symbols-outlined" style="font-size:18px">close</span>
                            </button>
                        </div>
                        <div style="margin-bottom: 1.5rem;">
                            <div
                                style="font-size: 0.8125rem; font-weight: 600; color: var(--slate-500); margin-bottom: 0.5rem;">
                                Enter your preferred amount</div>
                            <div
                                style="font-family: 'Outfit', sans-serif; font-size: 3.5rem; font-weight: 800; color: #3b5bdb; line-height: 1;">
                                RM <span id="topup-display">50</span></div>
                            <div class="topup-min-note" id="topup-min-note"
                                style="margin-top: 0.5rem; font-size: 0.75rem; color: #a0aec0;">Min reload amount is RM
                                20</div>
                        </div>
                        <div
                            style="display:grid; grid-template-columns: repeat(3, 1fr); gap:0.75rem; margin-bottom:1.5rem;">
                            <button class="topup-preset-btn selected" onclick="selectTopUpPreset(this, 50)"
                                style="height:44px; border-radius:12px; border:2px solid #e2e8f0; background:white; font-family:'Outfit', sans-serif; font-size:0.875rem; font-weight:700; color:#1e293b; cursor:pointer;">RM
                                50</button>
                            <button class="topup-preset-btn" onclick="selectTopUpPreset(this, 100)"
                                style="height:44px; border-radius:12px; border:2px solid #e2e8f0; background:white; font-family:'Outfit', sans-serif; font-size:0.875rem; font-weight:700; color:#1e293b; cursor:pointer;">RM
                                100</button>
                            <button class="topup-preset-btn" onclick="selectTopUpPreset(this, 200)"
                                style="height:44px; border-radius:12px; border:2px solid #e2e8f0; background:white; font-family:'Outfit', sans-serif; font-size:0.875rem; font-weight:700; color:#1e293b; cursor:pointer;">RM
                                200</button>
                            <button class="topup-preset-btn" onclick="selectTopUpPreset(this, 300)"
                                style="height:44px; border-radius:12px; border:2px solid #e2e8f0; background:white; font-family:'Outfit', sans-serif; font-size:0.875rem; font-weight:700; color:#1e293b; cursor:pointer;">RM
                                300</button>
                            <button class="topup-preset-btn" onclick="selectTopUpPreset(this, 500)"
                                style="height:44px; border-radius:12px; border:2px solid #e2e8f0; background:white; font-family:'Outfit', sans-serif; font-size:0.875rem; font-weight:700; color:#1e293b; cursor:pointer;">RM
                                500</button>
                            <button class="topup-preset-btn" onclick="showCustomTopUp()"
                                style="height:44px; border-radius:12px; border:2px solid #e2e8f0; background:white; font-family:'Outfit', sans-serif; font-size:0.875rem; font-weight:700; color:#1e293b; cursor:pointer;">Other</button>
                        </div>
                        <div id="topup-custom-wrap" style="display:none; text-align:left; margin-bottom:1.5rem;">
                            <label
                                style="display:block; font-size:0.75rem; font-weight:600; color:var(--slate-600); margin-bottom:0.5rem;">Custom
                                Amount (RM)</label>
                            <input type="number" id="topup-custom-input" placeholder="Enter amount" min="20" step="1"
                                oninput="handleCustomTopUpInput(this)"
                                style="width:100%; height:48px; border-radius:10px; border:2px solid #3b5bdb; padding:0 1rem; font-family:'Outfit',sans-serif; font-size:1rem; font-weight:600; color:#1e293b; outline:none; text-align:center;" />
                        </div>
                        <button class="qa-btn-primary" id="topup-confirm-btn" onclick="showPasswordStep()">
                            <span class="material-symbols-outlined" style="font-size:20px">account_balance_wallet</span>
                            Top Up Now
                        </button>
                    </div>

                    <!-- STEP 2: Password Confirmation -->
                    <div id="topup-step-password" class="topup-step hidden" style="text-align:center;">
                        <div class="qa-modal-header"
                            style="justify-content:center; position:relative; margin-bottom:1.5rem;">
                            <h2 style="font-size:1.25rem;">Confirm Top Up</h2>
                            <button class="qa-close-btn" onclick="closeTopUpModal()"
                                style="position:absolute; right:0; top:50%; transform:translateY(-50%);">
                                <span class="material-symbols-outlined" style="font-size:18px">close</span>
                            </button>
                        </div>
                        <div
                            style="width:64px; height:64px; border-radius:50%; background:#e0e7ff; display:flex; align-items:center; justify-content:center; margin:0 auto 1rem;">
                            <span class="material-symbols-outlined" style="font-size:28px; color:#3b5bdb;">lock</span>
                        </div>
                        <div
                            style="font-family:'Outfit',sans-serif; font-size:1.25rem; font-weight:700; color:#1e293b; margin-bottom:0.5rem;">
                            Enter Your Password</div>
                        <div style="font-size:0.8125rem; color:#64748b; margin-bottom:1.5rem;">Confirm your identity to
                            proceed with the top up</div>
                        <div
                            style="display:inline-flex; align-items:center; justify-content:center; gap:0.5rem; background:#f8fafc; padding:0.5rem 1rem; border-radius:999px; margin-bottom:1.5rem; font-family:'Outfit',sans-serif; font-size:0.9375rem; font-weight:700; color:#0f172a;">
                            <span class="material-symbols-outlined"
                                style="font-size:20px; color:#3b5bdb;">account_balance_wallet</span>
                            RM <span id="topup-pw-amount">50</span>
                        </div>
                        <div style="position:relative; margin-bottom:1rem;">
                            <input type="password" id="topup-pw-input" placeholder="Enter password"
                                onkeydown="if(event.key==='Enter') processTopUp()"
                                style="width:100%; height:48px; border-radius:12px; border:2px solid #3b5bdb; padding:0 3rem 0 1rem; font-family:inherit; font-weight:600; color:#1e293b; outline:none; text-align:center; letter-spacing:0.1em;" />
                            <button onclick="togglePwVisibility()" type="button"
                                style="position:absolute; right:12px; top:50%; transform:translateY(-50%); background:none; border:none; cursor:pointer; color:#94a3b8; padding:4px;">
                                <span class="material-symbols-outlined" style="font-size:20px"
                                    id="pw-toggle-icon">visibility</span>
                            </button>
                        </div>
                        <div id="topup-pw-error"
                            style="font-size:0.75rem; color:#ef4444; font-weight:600; min-height:1rem; margin-bottom:1rem; text-align:left;">
                        </div>
                        <div style="display:flex; gap:0.75rem;">
                            <button onclick="backToAmountStep()"
                                style="flex:0 0 auto; width:52px; height:52px; border-radius:12px; border:1px solid #e2e8f0; background:white; display:flex; align-items:center; justify-content:center; cursor:pointer; color:#64748b;">
                                <span class="material-symbols-outlined" style="font-size:20px">arrow_back</span>
                            </button>
                            <button class="qa-btn-primary" id="topup-pw-confirm" onclick="processTopUp()"
                                style="flex:1;">
                                <span class="material-symbols-outlined" style="font-size:20px">verified_user</span>
                                Confirm & Top Up
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Success Overlay -->
            <div class="topup-success-overlay" id="topup-success-overlay">
                <div class="confetti-container" id="confetti-container"></div>
                <div class="success-check-wrap">
                    <svg viewBox="0 0 120 120" width="120" height="120">
                        <circle class="success-circle" cx="60" cy="60" r="52" />
                        <polyline class="success-check" points="38,62 52,76 82,46" />
                    </svg>
                    <div class="success-pulse"></div>
                </div>
                <div class="success-title" id="success-title-text">Top Up Successful!</div>
                <div class="success-amount-display" id="success-amount">RM 50.00</div>
                <div class="success-subtitle" id="success-subtitle-text">Your wallet has been topped up successfully
                </div>
            </div>
        </body>

        </html>