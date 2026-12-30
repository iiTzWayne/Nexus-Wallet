<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% request.setAttribute("currentPage", "payment-codes" ); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Payment Codes - Merchant - Nexus Wallet</title>

            <!-- Fonts -->
            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
            <link
                href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&family=JetBrains+Mono:wght@700&display=swap"
                rel="stylesheet">

            <!-- Icons -->
            <link
                href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200"
                rel="stylesheet" />

            <!-- Global CSS -->
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">

            <style>
                /* ===== Nexus Premium Payment Codes Overrides ===== */
                :root {
                    --primary-gradient: linear-gradient(135deg, #0ea5e9 0%, #3b82f6 100%);
                    --success-gradient: linear-gradient(135deg, #10b981 0%, #059669 100%);
                    --glass-bg: rgba(255, 255, 255, 0.85);
                    --glass-border: rgba(255, 255, 255, 0.4);
                }

                .app-layout {
                    font-family: 'Outfit', sans-serif;
                }

                .main-scroll {
                    background: #f8fafc;
                    /* Subtle background pattern for premium feel */
                    background-image: radial-gradient(#e2e8f0 1px, transparent 1px);
                    background-size: 20px 20px;
                }

                /* Hero Section */
                .dash-hero {
                    position: relative;
                    padding: 2.5rem 2rem;
                    border-radius: 24px;
                    background: var(--primary-gradient);
                    color: white;
                    box-shadow: 0 10px 30px rgba(59, 130, 246, 0.2);
                    margin-bottom: 2.5rem;
                    overflow: hidden;
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                }

                .dash-hero::before {
                    content: '';
                    position: absolute;
                    top: -50%;
                    left: -10%;
                    width: 50%;
                    height: 200%;
                    background: linear-gradient(to right, rgba(255, 255, 255, 0) 0%, rgba(255, 255, 255, 0.1) 50%, rgba(255, 255, 255, 0) 100%);
                    transform: rotate(35deg);
                }

                .hero-content {
                    position: relative;
                    z-index: 10;
                }

                .hero-title {
                    font-size: 2.25rem;
                    font-weight: 800;
                    letter-spacing: -0.03em;
                    margin: 0 0 0.5rem 0;
                    display: flex;
                    align-items: center;
                    gap: 0.75rem;
                }

                .hero-desc {
                    font-size: 1rem;
                    opacity: 0.9;
                    margin: 0;
                    max-width: 500px;
                    line-height: 1.5;
                }

                .hero-icon {
                    font-size: 4rem;
                    opacity: 0.2;
                    position: absolute;
                    right: 2rem;
                    transform: rotate(15deg);
                    z-index: 1;
                }

                /* Layout Grid */
                .premium-grid {
                    display: grid;
                    grid-template-columns: 1fr 1.8fr;
                    gap: 2rem;
                    align-items: start;
                }

                /* Glass Cards */
                .glass-card {
                    background: var(--glass-bg);
                    backdrop-filter: blur(16px);
                    border-radius: 20px;
                    border: 1px solid var(--glass-border);
                    box-shadow: 0 8px 32px rgba(15, 23, 42, 0.04);
                    overflow: hidden;
                    transition: transform 0.3s ease, box-shadow 0.3s ease;
                }

                .glass-card:hover {
                    box-shadow: 0 12px 40px rgba(15, 23, 42, 0.08);
                    transform: translateY(-2px);
                }

                .card-header {
                    padding: 1.5rem;
                    border-bottom: 1px solid rgba(226, 232, 240, 0.8);
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    background: rgba(255, 255, 255, 0.5);
                }

                .card-header h3 {
                    margin: 0;
                    font-size: 1.125rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                }

                .card-header h3 .material-symbols-outlined {
                    color: #3b82f6;
                    background: #eff6ff;
                    padding: 0.35rem;
                    border-radius: 8px;
                    font-size: 20px;
                }

                .card-body {
                    padding: 1.5rem;
                }

                /* Modern Form Elements */
                .form-label {
                    display: block;
                    font-size: 0.875rem;
                    font-weight: 600;
                    color: var(--slate-700);
                    margin-bottom: 0.5rem;
                }

                .input-group {
                    position: relative;
                    display: flex;
                    align-items: center;
                    background: white;
                    border: 1px solid var(--slate-200);
                    border-radius: 12px;
                    overflow: hidden;
                    transition: all 0.2s ease;
                }

                .input-group:focus-within {
                    border-color: #3b82f6;
                    box-shadow: 0 0 0 4px rgba(59, 130, 246, 0.1);
                }

                .input-icon {
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    padding: 0 1rem;
                    color: var(--slate-400);
                    background: #f8fafc;
                    border-right: 1px solid var(--slate-100);
                    height: 100%;
                }

                .premium-input {
                    width: 100%;
                    padding: 0.875rem 1rem;
                    border: none;
                    outline: none;
                    font-family: inherit;
                    font-size: 0.9375rem;
                    color: var(--slate-900);
                    background: transparent;
                }

                .form-hint {
                    display: block;
                    font-size: 0.75rem;
                    color: var(--slate-500);
                    margin-top: 0.5rem;
                    margin-bottom: 1.5rem;
                }

                /* Buttons */
                .btn-modern {
                    width: 100%;
                    padding: 1rem;
                    border-radius: 12px;
                    font-family: inherit;
                    font-size: 1rem;
                    font-weight: 700;
                    border: none;
                    cursor: pointer;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    gap: 0.5rem;
                    transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                }

                .btn-green-glow {
                    background: var(--success-gradient);
                    color: white;
                    box-shadow: 0 4px 15px rgba(16, 185, 129, 0.3);
                }

                .btn-green-glow:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 8px 25px rgba(16, 185, 129, 0.4);
                }

                .btn-green-glow:active {
                    transform: translateY(0);
                }

                .btn-light {
                    background: white;
                    color: var(--slate-700);
                    border: 1px solid var(--slate-200);
                    padding: 0.5rem 1rem;
                    font-size: 0.875rem;
                    border-radius: 8px;
                    font-weight: 600;
                }

                .btn-light:hover {
                    background: #f8fafc;
                    border-color: var(--slate-300);
                }

                /* Success Result Block */
                .result-reveal {
                    margin-top: 1.5rem;
                    padding: 1.5rem;
                    background: #f0fdf4;
                    border: 1px dashed #34d399;
                    border-radius: 16px;
                    text-align: center;
                    display: none;
                    animation: slideUp 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275) forwards;
                    opacity: 0;
                    transform: translateY(20px);
                }

                @keyframes slideUp {
                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                .result-code {
                    font-family: 'JetBrains Mono', monospace;
                    font-size: 2rem;
                    font-weight: 800;
                    color: #065f46;
                    letter-spacing: 4px;
                    margin: 1rem 0;
                    padding: 1rem;
                    background: white;
                    border-radius: 12px;
                    box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.02);
                    border: 1px solid #a7f3d0;
                    user-select: all;
                }

                /* Premium Data Table */
                .table-wrap {
                    overflow-x: auto;
                    border-radius: 0 0 20px 20px;
                }

                .premium-table {
                    width: 100%;
                    border-collapse: collapse;
                    text-align: left;
                }

                .premium-table th {
                    padding: 1.25rem 1.5rem;
                    font-size: 0.75rem;
                    font-weight: 700;
                    color: var(--slate-500);
                    text-transform: uppercase;
                    letter-spacing: 0.05em;
                    background: rgba(248, 250, 252, 0.8);
                    border-bottom: 2px solid var(--slate-100);
                }

                .premium-table td {
                    padding: 1.25rem 1.5rem;
                    font-size: 0.9375rem;
                    color: var(--slate-700);
                    border-bottom: 1px solid var(--slate-100);
                    vertical-align: middle;
                    transition: background 0.2s ease;
                }

                .premium-table tbody tr:hover td {
                    background: rgba(248, 250, 252, 0.5);
                }

                .premium-table tr:last-child td {
                    border-bottom: none;
                }

                .cell-mono {
                    font-family: 'JetBrains Mono', monospace;
                    font-weight: 700;
                    color: var(--slate-900);
                    font-size: 0.875rem;
                }

                .cell-bold {
                    font-weight: 700;
                    color: var(--slate-900);
                }

                /* Dynamic Badges */
                .status-badge {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.35rem;
                    padding: 0.35rem 0.75rem;
                    border-radius: 999px;
                    font-size: 0.75rem;
                    font-weight: 700;
                    text-transform: uppercase;
                    letter-spacing: 0.03em;
                    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.02);
                }

                .status-badge::before {
                    content: '';
                    width: 6px;
                    height: 6px;
                    border-radius: 50%;
                }

                .badge-active {
                    background: #dcfce7;
                    color: #166534;
                    border: 1px solid #bbf7d0;
                }

                .badge-active::before {
                    background: #22c55e;
                    box-shadow: 0 0 8px #22c55e;
                }

                .badge-used {
                    background: #f1f5f9;
                    color: #475569;
                    border: 1px solid #e2e8f0;
                }

                .badge-used::before {
                    background: #94a3b8;
                }

                .badge-expired {
                    background: #fee2e2;
                    color: #991b1b;
                    border: 1px solid #fecaca;
                }

                .badge-expired::before {
                    background: #ef4444;
                }

                /* Info Banner */
                .info-banner {
                    margin-top: 1.5rem;
                    padding: 1.25rem;
                    border-radius: 16px;
                    background: linear-gradient(135deg, #1e293b 0%, #0f172a 100%);
                    color: white;
                    display: flex;
                    align-items: flex-start;
                    gap: 1rem;
                    box-shadow: 0 10px 25px rgba(15, 23, 42, 0.2);
                }

                .info-step {
                    margin: 0 0 0.5rem 0;
                    font-size: 0.875rem;
                    color: #cbd5e1;
                }

                .info-step:last-child {
                    margin: 0;
                }

                .info-step strong {
                    color: #f8fafc;
                }

                @media (max-width: 1024px) {
                    .premium-grid {
                        grid-template-columns: 1fr;
                    }
                }
            </style>
        </head>

        <body>
            <div class="app-layout">
                <jsp:include page="/WEB-INF/includes/merchant-sidebar.jsp" />

                <div class="main-content">
                    <jsp:include page="/WEB-INF/includes/header.jsp" />

                    <main class="main-scroll">
                        <div class="container-xl" style="padding-top:2rem; padding-bottom:4rem;">

                            <!-- Hero Header -->
                            <div class="dash-hero">
                                <div class="hero-content">
                                    <h1 class="hero-title">
                                        <span class="material-symbols-outlined"
                                            style="font-size:2.5rem">qr_code_scanner</span>
                                        Payment Codes
                                    </h1>
                                    <p class="hero-desc">Securely generate one-time payment requests. Share the unique
                                        generated code with your customers for instant Nexus Wallet payments.</p>
                                </div>
                                <span class="material-symbols-outlined hero-icon">receipt_long</span>
                            </div>

                            <div class="premium-grid">

                                <!-- Left Column: Generator Form -->
                                <div class="dash-col">
                                    <div class="glass-card">
                                        <div class="card-header">
                                            <h3>
                                                <span class="material-symbols-outlined">add_task</span>
                                                New Request
                                            </h3>
                                        </div>
                                        <div class="card-body">
                                            <form id="createPaymentCodeForm"
                                                onsubmit="event.preventDefault(); MerchantAPI.createPaymentCode();">

                                                <!-- Amount -->
                                                <label class="form-label" for="amount">Payment Amount</label>
                                                <div class="input-group">
                                                    <div class="input-icon">
                                                        <span class="material-symbols-outlined"
                                                            style="font-size:20px">payments</span>
                                                    </div>
                                                    <input type="number" id="amount" class="premium-input"
                                                        placeholder="0.00" min="0.01" step="0.01" required>
                                                </div>
                                                <span class="form-hint">Enter the exact order total for the
                                                    customer.</span>

                                                <!-- Description -->
                                                <label class="form-label" for="description">Order Description</label>
                                                <div class="input-group">
                                                    <div class="input-icon">
                                                        <span class="material-symbols-outlined"
                                                            style="font-size:20px">edit_note</span>
                                                    </div>
                                                    <input type="text" id="description" class="premium-input"
                                                        placeholder="e.g., Table 4 Order #1002" required
                                                        maxlength="100">
                                                </div>
                                                <span class="form-hint">Visible to the customer when authorizing the
                                                    payment.</span>

                                                <!-- Expiry -->
                                                <label class="form-label" for="expiresInMinutes">Validity Period</label>
                                                <div class="input-group">
                                                    <div class="input-icon">
                                                        <span class="material-symbols-outlined"
                                                            style="font-size:20px">timer</span>
                                                    </div>
                                                    <select id="expiresInMinutes" class="premium-input" required>
                                                        <option value="15">15 Minutes</option>
                                                        <option value="60" selected>1 Hour</option>
                                                        <option value="1440">24 Hours</option>
                                                        <option value="4320">3 Days</option>
                                                    </select>
                                                </div>
                                                <span class="form-hint">Automatically invalidates if left unpaid.</span>

                                                <button type="submit" class="btn-modern btn-green-glow"
                                                    id="createCodeBtn">
                                                    <span class="material-symbols-outlined">auto_awesome</span>
                                                    Generate Payment Code
                                                </button>
                                            </form>

                                            <!-- Success Output -->
                                            <div id="paymentCodeResult" class="result-reveal">
                                                <div
                                                    style="font-size: 0.875rem; font-weight: 700; color: #047857; text-transform: uppercase; letter-spacing: 0.05em;">
                                                    Code Ready</div>
                                                <div id="generatedCode" class="result-code">...</div>
                                                <button type="button" class="btn-modern"
                                                    style="background:white; color:#0f172a; border: 1px solid #cbd5e1; padding:0.75rem;"
                                                    onclick="copyGenCode(this)">
                                                    <span class="material-symbols-outlined"
                                                        style="font-size:20px">content_copy</span> Copy Code
                                                </button>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Info Banner -->
                                    <div class="info-banner">
                                        <span class="material-symbols-outlined"
                                            style="font-size:28px; color:#38bdf8;">lightbulb</span>
                                        <div>
                                            <p class="info-step"><strong>1. Generate</strong> a secure code.</p>
                                            <p class="info-step"><strong>2. Share</strong> the 4-digit code securely.
                                            </p>
                                            <p class="info-step"><strong>3. Receive</strong> funds instantly via Nexus
                                                Wallet.</p>
                                        </div>
                                    </div>
                                </div>

                                <!-- Right Column: Registry Table -->
                                <div class="dash-col">
                                    <div class="glass-card">
                                        <div class="card-header">
                                            <h3>
                                                <span class="material-symbols-outlined">data_table</span>
                                                Code Registry
                                            </h3>
                                            <button class="btn-light" onclick="MerchantAPI.loadPaymentCodes()"
                                                style="display:flex;align-items:center;gap:0.25rem;">
                                                <span class="material-symbols-outlined"
                                                    style="font-size:18px">refresh</span> Refresh
                                            </button>
                                        </div>
                                        <div class="table-wrap">
                                            <table class="premium-table" id="paymentCodesTable">
                                                <thead>
                                                    <tr>
                                                        <th>Ref Code</th>
                                                        <th>Amount</th>
                                                        <th style="min-width: 140px;">Description</th>
                                                        <th>Status</th>
                                                        <th>Expires At</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <!-- Dynamically populated -->
                                                    <tr>
                                                        <td colspan="5"
                                                            style="text-align:center; padding: 4rem 2rem; color: var(--slate-400);">
                                                            <span class="material-symbols-outlined"
                                                                style="font-size:40px;opacity:0.5;display:block;margin-bottom:1rem;animation:spin 1s linear infinite">autorenew</span>
                                                            Fetching codes...
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>
                    </main>
                </div>
            </div>

            <!-- Scripts -->
            <script src="${pageContext.request.contextPath}/js/api.js?v=2.0"></script>
            <script src="${pageContext.request.contextPath}/js/app.js?v=2.0"></script>
            <script src="${pageContext.request.contextPath}/js/merchant.js?v=2.0"></script>

            <script>
                document.addEventListener('DOMContentLoaded', () => {
                    // Check authentication
                    if (!requireAuth('${pageContext.request.contextPath}')) { return; }
                    initSidebar();

                    const user = API.getUserInfo();
                    if (user && user.role !== 'Merchant') {
                        window.location.href = '${pageContext.request.contextPath}/customer/dashboard';
                        return;
                    }

                    // Load records
                    MerchantAPI.loadPaymentCodes();
                });

                function copyGenCode(btn) {
                    const codeText = document.getElementById('generatedCode').innerText;
                    navigator.clipboard.writeText(codeText).then(() => {
                        const orig = btn.innerHTML;
                        btn.innerHTML = '<span class="material-symbols-outlined" style="font-size:20px;color:#10b981">check_circle</span> Copied!';
                        btn.style.borderColor = '#10b981';
                        btn.style.color = '#10b981';
                        setTimeout(() => {
                            btn.innerHTML = orig;
                            btn.style.border = '1px solid #cbd5e1';
                            btn.style.color = '#0f172a';
                        }, 2000);
                    }).catch(err => {
                        console.error('Failed to copy text: ', err);
                    });
                }

                // Custom UI implementation of loadPaymentCodes for this page
                MerchantAPI.loadPaymentCodes = async function () {
                    if (this.loadSidebarProfile) this.loadSidebarProfile();

                    try {
                        const codes = await API.get('/Merchant/payment-codes');
                        const tbody = document.querySelector('#paymentCodesTable tbody');
                        tbody.innerHTML = '';

                        // Sort newest active first
                        codes.sort((a, b) => {
                            if (a.status === 'ACTIVE' && b.status !== 'ACTIVE') return -1;
                            if (a.status !== 'ACTIVE' && b.status === 'ACTIVE') return 1;
                            return new Date(b.createdAt || b.expiresAt).getTime() - new Date(a.createdAt || a.expiresAt).getTime();
                        });

                        if (codes.length === 0) {
                            tbody.innerHTML = `<tr><td colspan="5" style="text-align:center; padding: 4rem 2rem; color: var(--slate-400);">
                        <span class="material-symbols-outlined" style="font-size:40px;display:block;margin-bottom:1rem;opacity:0.3">layers_clear</span>
                        <div style="font-weight:600; font-size:1rem; color:var(--slate-600); margin-bottom:0.25rem;">No registry records found</div>
                        <small>Create your first payment request using the generator.</small>
                    </td></tr>`;
                            return;
                        }

                        codes.forEach(code => {
                            // Normalize Status formatting
                            const st = code.status || (code.isActive ? 'ACTIVE' : 'USED');
                            let badgeCls = 'badge-expired';

                            if (st === 'ACTIVE') badgeCls = 'badge-active';
                            else if (st === 'USED') badgeCls = 'badge-used';

                            const dt = new Date(code.expiresAt);
                            const formattedDate = !isNaN(dt) ? `\${dt.toLocaleDateString()}<br><span style="color:var(--slate-400);font-size:0.75rem">\${dt.toLocaleTimeString()}</span>` : '-';

                            tbody.innerHTML += `
                        <tr>
                            <td class="cell-mono">\${code.code}</td>
                            <td class="cell-bold">\${API.formatCurrency(code.amount)}</td>
                            <td>
                                <div style="display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;text-overflow:ellipsis;" title="\${code.description || '-'}">
                                    \${code.description || '-'}
                                </div>
                            </td>
                            <td><span class="status-badge \${badgeCls}">\${st}</span></td>
                            <td style="line-height:1.4">\${formattedDate}</td>
                        </tr>
                    `;
                        });
                    } catch (error) {
                        console.error('API Error:', error);
                        document.querySelector('#paymentCodesTable tbody').innerHTML = `<tr><td colspan="5" style="text-align:center; padding: 4rem; color:#ef4444">
                    <span class="material-symbols-outlined" style="font-size:40px;display:block;margin-bottom:1rem">warning</span>
                    Failed to fetch registry data.
                </td></tr>`;
                    }
                };

                // Override default form submission handler for Premium UI effects
                MerchantAPI.createPaymentCode = async function () {
                    const btn = document.getElementById('createCodeBtn');
                    const originalText = btn.innerHTML;
                    btn.innerHTML = '<span class="material-symbols-outlined" style="animation: spin 1s linear infinite">sync</span> Processing...';
                    btn.disabled = true;

                    const request = {
                        amount: parseFloat(document.getElementById('amount').value),
                        description: document.getElementById('description').value,
                        expiresInMinutes: parseInt(document.getElementById('expiresInMinutes').value)
                    };

                    try {
                        // Call actual backend
                        const response = await API.post('/Merchant/create-payment-code', request);
                        API.showNotification('Payment code active', 'success');

                        // Update UI
                        document.getElementById('createPaymentCodeForm').reset();
                        const resultDiv = document.getElementById('paymentCodeResult');
                        resultDiv.style.display = 'block';
                        document.getElementById('generatedCode').innerText = response.code;

                        // Animated focus
                        resultDiv.animate([
                            { transform: 'scale(0.95)', opacity: 0.5 },
                            { transform: 'scale(1)', opacity: 1 }
                        ], { duration: 400, easing: 'ease-out' });

                        // Refresh table
                        this.loadPaymentCodes();
                    } catch (error) {
                        API.showNotification(error.message || 'Generation failed', 'error');
                    } finally {
                        btn.innerHTML = originalText;
                        btn.disabled = false;
                    }
                };
            </script>
        </body>

        </html>