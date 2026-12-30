<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% request.setAttribute("currentPage", "dashboard" ); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Admin Dashboard - Nexus Wallet</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
            <style>
                /* ===== Dashboard Premium Overrides ===== */
                .app-layout {
                    font-family: 'Outfit', 'Inter', sans-serif;
                }

                .main-scroll {
                    background: linear-gradient(135deg, #f8fafc 0%, #eef2ff 50%, #f1f5f9 100%);
                    position: relative;
                    overflow-x: hidden;
                }

                /* Animated Background Orbs */
                .db-orb {
                    position: absolute;
                    border-radius: 50%;
                    filter: blur(80px);
                    z-index: 0;
                    opacity: 0.5;
                    pointer-events: none;
                }

                .db-orb-1 {
                    width: 400px;
                    height: 400px;
                    top: -100px;
                    right: -50px;
                    background: radial-gradient(circle, rgba(99, 102, 241, 0.15) 0%, rgba(99, 102, 241, 0) 70%);
                    animation: floatOrb1 20s infinite ease-in-out alternate;
                }

                .db-orb-2 {
                    width: 500px;
                    height: 500px;
                    bottom: 10%;
                    left: -100px;
                    background: radial-gradient(circle, rgba(16, 185, 129, 0.1) 0%, rgba(16, 185, 129, 0) 70%);
                    animation: floatOrb2 25s infinite ease-in-out alternate-reverse;
                }

                .db-orb-3 {
                    width: 300px;
                    height: 300px;
                    top: 40%;
                    right: 20%;
                    background: radial-gradient(circle, rgba(236, 72, 153, 0.1) 0%, rgba(236, 72, 153, 0) 70%);
                    animation: floatOrb3 15s infinite ease-in-out alternate;
                }

                @keyframes floatOrb1 {
                    0% {
                        transform: translate(0, 0) scale(1);
                    }

                    100% {
                        transform: translate(-30px, 40px) scale(1.1);
                    }
                }

                @keyframes floatOrb2 {
                    0% {
                        transform: translate(0, 0) scale(1);
                    }

                    100% {
                        transform: translate(40px, -50px) scale(1.05);
                    }
                }

                @keyframes floatOrb3 {
                    0% {
                        transform: translate(0, 0);
                    }

                    100% {
                        transform: translate(20px, 30px);
                    }
                }

                /* Entrance Animations */
                @keyframes fadeShift {
                    from {
                        opacity: 0;
                        transform: translateY(20px);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                .dash-animate {
                    opacity: 0;
                    animation: fadeShift 0.7s cubic-bezier(0.16, 1, 0.3, 1) forwards;
                    position: relative;
                    z-index: 1;
                }

                .dash-animate-1 {
                    animation-delay: 0.05s;
                }

                .dash-animate-2 {
                    animation-delay: 0.15s;
                }

                .dash-animate-3 {
                    animation-delay: 0.25s;
                }

                .dash-animate-4 {
                    animation-delay: 0.35s;
                }

                .dash-animate-5 {
                    animation-delay: 0.45s;
                }

                /* Welcome Section */
                .dash-welcome {
                    margin-bottom: 2.5rem;
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                }

                .dash-welcome .title-wrap {
                    display: flex;
                    flex-direction: column;
                    gap: 0.375rem;
                }

                .dash-welcome h1 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 2.25rem;
                    font-weight: 800;
                    letter-spacing: -0.04em;
                    background: linear-gradient(135deg, #1e293b 0%, #475569 50%, #0f172a 100%);
                    -webkit-background-clip: text;
                    background-clip: text;
                    -webkit-text-fill-color: transparent;
                    margin: 0;
                }

                .dash-welcome p {
                    font-size: 1rem;
                    font-weight: 500;
                    color: var(--slate-500);
                    margin: 0;
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                }

                /* Section Headers */
                .section-hdr {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.125rem;
                    font-weight: 700;
                    color: var(--slate-800);
                    display: flex;
                    align-items: center;
                    gap: 0.625rem;
                    margin-bottom: 1.25rem;
                    position: relative;
                    z-index: 1;
                }

                .section-hdr::after {
                    content: '';
                    flex: 1;
                    height: 1px;
                    background: linear-gradient(to right, rgba(226, 232, 240, 0.8), transparent);
                    margin-left: 0.5rem;
                }

                /* Premium Stat Cards */
                .grid-stats {
                    display: grid;
                    grid-template-columns: repeat(4, 1fr);
                    gap: 1.5rem;
                    margin-bottom: 3rem;
                    perspective: 1000px;
                    position: relative;
                    z-index: 1;
                }

                @media (max-width: 1200px) {
                    .grid-stats {
                        grid-template-columns: repeat(2, 1fr);
                    }
                }

                @media (max-width: 640px) {
                    .grid-stats {
                        grid-template-columns: 1fr;
                    }
                }

                .stat-card {
                    background: rgba(255, 255, 255, 0.65);
                    backdrop-filter: blur(20px) saturate(180%);
                    border: 1px solid rgba(255, 255, 255, 0.8);
                    border-radius: 24px;
                    padding: 1.75rem;
                    display: flex;
                    align-items: flex-start;
                    gap: 1.25rem;
                    box-shadow:
                        0 4px 6px -1px rgba(0, 0, 0, 0.02),
                        0 2px 4px -1px rgba(0, 0, 0, 0.02),
                        inset 0 1px 0 rgba(255, 255, 255, 0.8);
                    transition: all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
                    position: relative;
                    overflow: hidden;
                    transform-style: preserve-3d;
                }

                .stat-card::before {
                    content: '';
                    position: absolute;
                    inset: 0;
                    background: linear-gradient(135deg, rgba(255, 255, 255, 0.4) 0%, transparent 100%);
                    opacity: 0;
                    transition: opacity 0.4s;
                }

                .stat-card:hover {
                    transform: translateY(-8px) scale(1.02);
                    box-shadow:
                        0 20px 40px -10px rgba(99, 102, 241, 0.08),
                        0 10px 15px -3px rgba(0, 0, 0, 0.03),
                        inset 0 1px 0 rgba(255, 255, 255, 1);
                    border-color: rgba(255, 255, 255, 1);
                    background: rgba(255, 255, 255, 0.85);
                }

                .stat-card:hover::before {
                    opacity: 1;
                }

                /* Card Icons */
                .stat-icon {
                    width: 58px;
                    height: 58px;
                    border-radius: 18px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    flex-shrink: 0;
                    position: relative;
                    transition: all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
                    box-shadow: inset 0 2px 4px rgba(255, 255, 255, 0.4);
                }

                .stat-icon span {
                    font-size: 28px;
                    z-index: 2;
                }

                .stat-card:hover .stat-icon {
                    transform: scale(1.1) translateZ(10px);
                }

                /* Icon Color Variants */
                .ic-blue {
                    background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
                    color: white;
                    box-shadow: 0 8px 16px rgba(37, 99, 235, 0.25), inset 0 2px 4px rgba(255, 255, 255, 0.3);
                }

                .ic-emerald {
                    background: linear-gradient(135deg, #10b981 0%, #059669 100%);
                    color: white;
                    box-shadow: 0 8px 16px rgba(16, 185, 129, 0.25), inset 0 2px 4px rgba(255, 255, 255, 0.3);
                }

                .ic-indigo {
                    background: linear-gradient(135deg, #6366f1 0%, #4f46e5 100%);
                    color: white;
                    box-shadow: 0 8px 16px rgba(79, 70, 229, 0.25), inset 0 2px 4px rgba(255, 255, 255, 0.3);
                }

                .ic-rose {
                    background: linear-gradient(135deg, #f43f5e 0%, #e11d48 100%);
                    color: white;
                    box-shadow: 0 8px 16px rgba(225, 29, 72, 0.25), inset 0 2px 4px rgba(255, 255, 255, 0.3);
                }

                .ic-amber {
                    background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
                    color: white;
                    box-shadow: 0 8px 16px rgba(217, 119, 6, 0.25), inset 0 2px 4px rgba(255, 255, 255, 0.3);
                }

                .ic-slate {
                    background: linear-gradient(135deg, #64748b 0%, #475569 100%);
                    color: white;
                    box-shadow: 0 8px 16px rgba(71, 85, 105, 0.25), inset 0 2px 4px rgba(255, 255, 255, 0.3);
                }

                /* Stats Info */
                .stat-info {
                    flex: 1;
                    min-width: 0;
                    display: flex;
                    flex-direction: column;
                    justify-content: center;
                }

                .stat-value {
                    font-family: 'Outfit', sans-serif;
                    font-size: 2rem;
                    font-weight: 800;
                    line-height: 1.1;
                    color: var(--slate-900);
                    letter-spacing: -0.03em;
                    margin-bottom: 0.125rem;
                }

                .stat-label {
                    font-size: 0.8125rem;
                    font-weight: 600;
                    color: var(--slate-500);
                    letter-spacing: 0.02em;
                }

                /* Refined Transactions Table */
                .premium-table-wrap {
                    background: rgba(255, 255, 255, 0.7);
                    backdrop-filter: blur(24px) saturate(200%);
                    border-radius: 28px;
                    border: 1px solid rgba(255, 255, 255, 0.8);
                    box-shadow:
                        0 10px 30px -10px rgba(0, 0, 0, 0.04),
                        0 4px 6px -2px rgba(0, 0, 0, 0.02),
                        inset 0 1px 0 rgba(255, 255, 255, 0.6);
                    overflow: hidden;
                    position: relative;
                    z-index: 1;
                }

                .table-hdr {
                    padding: 1.5rem 2rem;
                    border-bottom: 1px solid rgba(226, 232, 240, 0.5);
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    background: linear-gradient(to right, rgba(255, 255, 255, 0.8), rgba(255, 255, 255, 0.4));
                }

                .table-hdr h3 {
                    margin: 0;
                    font-family: 'Outfit', sans-serif;
                    font-weight: 700;
                    font-size: 1.25rem;
                    color: var(--slate-900);
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                }

                .table-hdr .link-primary {
                    font-size: 0.875rem;
                    font-weight: 600;
                    color: #4f46e5;
                    text-decoration: none;
                    padding: 0.5rem 1rem;
                    border-radius: 99px;
                    background: rgba(99, 102, 241, 0.1);
                    transition: all 0.2s;
                }

                .table-hdr .link-primary:hover {
                    background: #4f46e5;
                    color: white;
                }

                /* Transactions Row */
                .tx-row {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    padding: 1.25rem 2rem;
                    border-bottom: 1px solid rgba(226, 232, 240, 0.4);
                    transition: all 0.3s;
                    background: transparent;
                }

                .tx-row:hover {
                    background: rgba(255, 255, 255, 0.9);
                    transform: scale(1.002);
                    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.02);
                    z-index: 2;
                    position: relative;
                }

                .tx-row:last-child {
                    border-bottom: none;
                }

                .tx-left {
                    display: flex;
                    align-items: center;
                    gap: 1.25rem;
                }

                .tx-icon {
                    width: 48px;
                    height: 48px;
                    border-radius: 14px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 24px;
                    color: var(--slate-500);
                    background: var(--slate-100);
                }

                .tx-info {
                    display: flex;
                    flex-direction: column;
                    gap: 0.25rem;
                }

                .tx-name {
                    font-weight: 700;
                    font-size: 1rem;
                    color: var(--slate-900);
                    font-family: 'Outfit', sans-serif;
                }

                .tx-desc {
                    font-size: 0.8125rem;
                    font-weight: 500;
                    color: var(--slate-500);
                }

                .tx-right {
                    text-align: right;
                    display: flex;
                    flex-direction: column;
                    align-items: flex-end;
                    gap: 0.375rem;
                }

                .tx-amount {
                    font-family: 'Outfit', sans-serif;
                    font-weight: 800;
                    font-size: 1.125rem;
                    letter-spacing: -0.01em;
                }

                .tx-amount.positive {
                    color: #10b981;
                }

                .tx-amount.negative {
                    color: var(--slate-900);
                }

                .tx-status {
                    font-size: 0.75rem;
                    font-weight: 700;
                    padding: 0.25rem 0.625rem;
                    border-radius: 6px;
                    letter-spacing: 0.02em;
                    text-transform: uppercase;
                }

                .tx-status.success {
                    background: #dcfce7;
                    color: #059669;
                }

                .tx-status.pending {
                    background: #fef9c3;
                    color: #ca8a04;
                }

                .tx-status.failed {
                    background: #fee2e2;
                    color: #e11d48;
                }

                #admin-recent-tx:empty {
                    min-height: 200px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    color: var(--slate-400);
                    font-weight: 600;
                }
            </style>
        </head>

        <body>
            <div class="app-layout">
                <jsp:include page="/WEB-INF/includes/admin-sidebar.jsp" />
                <div class="main-content">
                    <jsp:include page="/WEB-INF/includes/header.jsp" />
                    <main class="main-scroll">
                        <!-- Dashboard Background Orbs -->
                        <div class="db-orb db-orb-1"></div>
                        <div class="db-orb db-orb-2"></div>
                        <div class="db-orb db-orb-3"></div>

                        <div class="container-xl"
                            style="padding-top: 1.5rem; padding-bottom: 3rem; position: relative; z-index: 1;">
                            <!-- Welcome -->
                            <div class="dash-welcome dash-animate dash-animate-1">
                                <div class="title-wrap">
                                    <h1>Nexus Operations Center</h1>
                                    <p><span class="material-symbols-outlined"
                                            style="font-size: 18px; color: #10b981;">sensors</span> Live Platform
                                        Overvew & Key Metrics</p>
                                </div>
                            </div>

                            <!-- Stats Row 1 — Users -->
                            <div class="section-hdr dash-animate dash-animate-2"><span class="material-symbols-outlined"
                                    style="color: #6366f1;">group</span> Users Overview</div>
                            <div class="grid-stats dash-animate dash-animate-2">
                                <div class="stat-card">
                                    <div class="stat-icon ic-blue">
                                        <span class="material-symbols-outlined">supervisor_account</span>
                                    </div>
                                    <div class="stat-info">
                                        <div id="stat-total-users" class="stat-value">—</div>
                                        <div class="stat-label">Total Users</div>
                                    </div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-icon ic-emerald">
                                        <span class="material-symbols-outlined">how_to_reg</span>
                                    </div>
                                    <div class="stat-info">
                                        <div id="stat-active-users" class="stat-value">—</div>
                                        <div class="stat-label">Active Users</div>
                                    </div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-icon ic-indigo">
                                        <span class="material-symbols-outlined">shopping_cart</span>
                                    </div>
                                    <div class="stat-info">
                                        <div id="stat-total-customers" class="stat-value">—</div>
                                        <div class="stat-label">Total Customers</div>
                                    </div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-icon ic-rose">
                                        <span class="material-symbols-outlined">person_off</span>
                                    </div>
                                    <div class="stat-info">
                                        <div id="stat-inactive-users" class="stat-value">—</div>
                                        <div class="stat-label">Inactive Users</div>
                                    </div>
                                </div>
                            </div>

                            <!-- Stats Row 2 — Merchants -->
                            <div class="section-hdr dash-animate dash-animate-3"><span class="material-symbols-outlined"
                                    style="color: #6366f1;">storefront</span> Merchants & Support</div>
                            <div class="grid-stats dash-animate dash-animate-3">
                                <div class="stat-card">
                                    <div class="stat-icon ic-indigo">
                                        <span class="material-symbols-outlined">business_center</span>
                                    </div>
                                    <div class="stat-info">
                                        <div id="stat-total-merchants" class="stat-value">—</div>
                                        <div class="stat-label">Total Merchants</div>
                                    </div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-icon ic-emerald">
                                        <span class="material-symbols-outlined">verified</span>
                                    </div>
                                    <div class="stat-info">
                                        <div id="stat-active-merchants" class="stat-value">—</div>
                                        <div class="stat-label">Active Merchants</div>
                                    </div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-icon ic-amber">
                                        <span class="material-symbols-outlined">qr_code</span>
                                    </div>
                                    <div class="stat-info">
                                        <div id="stat-total-payment-codes" class="stat-value">—</div>
                                        <div class="stat-label">Total Payment Code</div>
                                    </div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-icon ic-slate">
                                        <span class="material-symbols-outlined">qr_code_scanner</span>
                                    </div>
                                    <div class="stat-info">
                                        <div id="stat-used-payment-codes" class="stat-value">—</div>
                                        <div class="stat-label">Total Used Payment Code</div>
                                    </div>
                                </div>
                            </div>

                            <!-- Stats Row 3 — Transactions -->
                            <div class="section-hdr dash-animate dash-animate-4"><span class="material-symbols-outlined"
                                    style="color: #6366f1;">monitoring</span> Financial Activity</div>
                            <div class="grid-stats dash-animate dash-animate-4">
                                <div class="stat-card">
                                    <div class="stat-icon ic-blue">
                                        <span class="material-symbols-outlined">sync_alt</span>
                                    </div>
                                    <div class="stat-info">
                                        <div id="stat-total-tx" class="stat-value">—</div>
                                        <div class="stat-label">Total Transactions</div>
                                    </div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-icon ic-emerald">
                                        <span class="material-symbols-outlined">today</span>
                                    </div>
                                    <div class="stat-info">
                                        <div id="stat-today-tx" class="stat-value">—</div>
                                        <div class="stat-label">Today's Transactions</div>
                                    </div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-icon ic-indigo">
                                        <span class="material-symbols-outlined">account_balance_wallet</span>
                                    </div>
                                    <div class="stat-info">
                                        <div id="stat-total-volume" class="stat-value">—</div>
                                        <div class="stat-label">Total Volume</div>
                                    </div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-icon ic-amber">
                                        <span class="material-symbols-outlined">moving</span>
                                    </div>
                                    <div class="stat-info">
                                        <div id="stat-today-volume" class="stat-value">—</div>
                                        <div class="stat-label">Today's Volume</div>
                                    </div>
                                </div>
                            </div>

                            <!-- Recent Transactions -->
                            <div class="premium-table-wrap dash-animate dash-animate-5">
                                <div class="table-hdr">
                                    <h3><span class="material-symbols-outlined" style="color: #6366f1;">history</span>
                                        Recent Operations</h3>
                                    <a href="${pageContext.request.contextPath}/admin/transactions"
                                        class="link-primary">See All Operations &rarr;</a>
                                </div>
                                <div id="admin-recent-tx">
                                    <div style="padding: 3rem; text-align: center; color: var(--slate-400);">
                                        <span class="material-symbols-outlined"
                                            style="font-size: 36px; display: block; margin-bottom: 0.5rem; opacity: 0.5; animation: spin 2s linear infinite;">data_usage</span>
                                        <span style="font-weight: 600; font-size: 0.9375rem;">Loading live
                                            feed...</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </main>
                </div>
            </div>
            <script src="${pageContext.request.contextPath}/js/api.js?v=3"></script>
            <script src="${pageContext.request.contextPath}/js/app.js?v=6"></script>
            <script>
                if (!requireAdminAuth('${pageContext.request.contextPath}')) { /* redirected */ }
                else {
                    initAdminSidebar();
                    initAdminDashboard();
                }
            </script>
        </body>

        </html>