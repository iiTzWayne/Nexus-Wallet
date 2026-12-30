<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% request.setAttribute("currentPage", "billpay" ); request.setAttribute("pageTitle", "" ); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Bill Pay - Nexus Wallet</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
            <style>
                .app-layout {
                    font-family: 'Outfit', 'Inter', sans-serif;
                }

                .main-scroll {
                    background: linear-gradient(180deg, #f8fafc 0%, #f1f5f9 100%);
                }

                .page-title-section {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    flex-wrap: wrap;
                    gap: 1rem;
                    margin-bottom: 2rem;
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

                .btn-black {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.5rem;
                    background: var(--slate-900);
                    color: white;
                    font-weight: 700;
                    font-size: 0.875rem;
                    padding: 0.75rem 1.25rem;
                    border-radius: 12px;
                    border: none;
                    cursor: pointer;
                    box-shadow: 0 4px 14px rgba(15, 23, 42, 0.2);
                    transition: all 0.2s;
                    font-family: inherit;
                }

                .btn-black:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 6px 20px rgba(15, 23, 42, 0.3);
                    background: var(--slate-800);
                }

                /* Summary Grid */
                .summary-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                    gap: 1.5rem;
                    margin-bottom: 2rem;
                }

                .summary-card {
                    background: white;
                    border-radius: 20px;
                    padding: 1.5rem;
                    position: relative;
                    overflow: hidden;
                    border: 1px solid var(--slate-200);
                    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.02);
                }

                .summary-card-icon {
                    position: absolute;
                    right: -10%;
                    top: 50%;
                    transform: translateY(-50%);
                    font-size: 120px;
                    opacity: 0.05;
                }

                .summary-label {
                    font-size: 0.75rem;
                    font-weight: 700;
                    text-transform: uppercase;
                    letter-spacing: 0.05em;
                    color: var(--slate-500);
                    margin-bottom: 0.5rem;
                }

                .summary-value {
                    font-size: 2.25rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    font-family: 'JetBrains Mono', monospace;
                    letter-spacing: -0.02em;
                }

                .summary-sub {
                    margin-top: 1rem;
                    display: inline-flex;
                    align-items: center;
                    gap: 0.25rem;
                    font-size: 0.8125rem;
                }

                .summary-primary {
                    background: linear-gradient(135deg, #2563eb, #4f46e5);
                    color: white;
                    border: none;
                    box-shadow: 0 10px 25px rgba(37, 99, 235, 0.3);
                }

                .summary-primary .summary-label {
                    color: rgba(255, 255, 255, 0.8);
                }

                .summary-primary .summary-value {
                    color: white;
                }

                .summary-primary .summary-sub {
                    color: rgba(255, 255, 255, 0.9);
                }

                .summary-primary .summary-card-icon {
                    color: white;
                    opacity: 0.1;
                }

                .btn-glass {
                    background: rgba(255, 255, 255, 0.2);
                    border: 1px solid rgba(255, 255, 255, 0.3);
                    display: inline-block;
                    padding: 0.625rem 1rem;
                    border-radius: 10px;
                    color: white;
                    font-weight: 600;
                    font-size: 0.875rem;
                    cursor: pointer;
                    backdrop-filter: blur(4px);
                    transition: all 0.2s;
                    text-align: center;
                    width: 100%;
                    margin-top: 1.5rem;
                }

                .btn-glass:hover {
                    background: rgba(255, 255, 255, 0.3);
                }

                /* Two Col Layout */
                .layout-grid {
                    display: grid;
                    grid-template-columns: 2fr 1fr;
                    gap: 2rem;
                }

                @media (max-width: 1024px) {
                    .layout-grid {
                        grid-template-columns: 1fr;
                    }
                }

                /* Bills Section */
                .section-header-flex {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-bottom: 1.5rem;
                }

                .section-title {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.25rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                }

                .section-title-icon {
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    width: 32px;
                    height: 32px;
                    border-radius: 8px;
                    background: #eff6ff;
                    color: #3b82f6;
                }

                .bill-card {
                    background: white;
                    border-radius: 16px;
                    border: 1px solid var(--slate-200);
                    padding: 1.5rem;
                    margin-bottom: 1rem;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
                    border-left: 4px solid var(--slate-200);
                    transition: all 0.2s;
                }

                .bill-card:hover {
                    transform: translateX(4px);
                    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.04);
                }

                .bill-card-orange {
                    border-left-color: #f97316;
                }

                .bill-card-blue {
                    border-left-color: #3b82f6;
                }

                .bill-card-purple {
                    border-left-color: #a855f7;
                }

                .bill-card-content {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    flex-wrap: wrap;
                    gap: 1.5rem;
                }

                @media (max-width: 768px) {
                    .bill-card-content {
                        flex-direction: column;
                        align-items: flex-start;
                    }

                    .bill-actions {
                        width: 100%;
                        justify-content: space-between;
                        flex-direction: row-reverse;
                    }
                }

                .bill-info {
                    display: flex;
                    align-items: center;
                    gap: 1.25rem;
                }

                .bill-icon {
                    width: 48px;
                    height: 48px;
                    border-radius: 12px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                }

                .bill-name-group {
                    display: flex;
                    flex-direction: column;
                    gap: 0.25rem;
                }

                .bill-name-row {
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                }

                .bill-name {
                    font-size: 1.0625rem;
                    font-weight: 700;
                    color: var(--slate-900);
                }

                .badge-due {
                    padding: 0.125rem 0.5rem;
                    border-radius: 4px;
                    font-size: 0.6875rem;
                    font-weight: 700;
                    text-transform: uppercase;
                    background: #fee2e2;
                    color: #dc2626;
                }

                .bill-desc {
                    font-size: 0.8125rem;
                    color: var(--slate-500);
                }

                .bill-actions {
                    display: flex;
                    align-items: center;
                    gap: 2rem;
                }

                .bill-amount-group {
                    text-align: right;
                }

                .bill-amount {
                    font-size: 1.25rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    font-family: 'JetBrains Mono', monospace;
                }

                .bill-due-date {
                    font-size: 0.75rem;
                    color: var(--slate-500);
                    margin-top: 0.25rem;
                }

                .bill-pay-btn-group {
                    display: flex;
                    align-items: center;
                    gap: 1rem;
                }

                /* Premium Toggle */
                .toggle-container {
                    display: flex;
                    flex-direction: column;
                    align-items: center;
                    gap: 0.25rem;
                }

                .toggle-switch {
                    width: 36px;
                    height: 20px;
                    border-radius: 999px;
                    background: var(--slate-200);
                    position: relative;
                    cursor: pointer;
                    transition: background 0.2s;
                }

                .toggle-switch::after {
                    content: '';
                    position: absolute;
                    top: 2px;
                    left: 2px;
                    width: 16px;
                    height: 16px;
                    background: white;
                    border-radius: 50%;
                    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
                    transition: transform 0.2s;
                }

                .toggle-switch.active {
                    background: #10b981;
                }

                .toggle-switch.active::after {
                    transform: translateX(16px);
                }

                .toggle-label {
                    font-size: 0.625rem;
                    font-weight: 600;
                    color: var(--slate-500);
                    text-transform: uppercase;
                    font-family: 'Inter', sans-serif;
                }

                .toggle-switch.active+.toggle-label {
                    color: #10b981;
                }

                .btn-pay {
                    background: var(--slate-900);
                    color: white;
                    border: none;
                    border-radius: 8px;
                    padding: 0.5rem 1.25rem;
                    font-weight: 600;
                    font-size: 0.875rem;
                    cursor: pointer;
                    transition: all 0.2s;
                    font-family: inherit;
                }

                .btn-pay:hover {
                    background: var(--slate-800);
                }

                .btn-scheduled {
                    background: #f1f5f9;
                    color: #64748b;
                    font-weight: 600;
                    border: 1px solid #e2e8f0;
                    border-radius: 8px;
                    padding: 0.5rem 1rem;
                    font-size: 0.875rem;
                    cursor: not-allowed;
                }

                /* Calendar Sidebar */
                .calendar-card {
                    background: white;
                    border-radius: 20px;
                    padding: 1.5rem;
                    border: 1px solid var(--slate-200);
                    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.02);
                    margin-bottom: 1.5rem;
                }

                .cal-header {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-bottom: 1.25rem;
                }

                .cal-title {
                    font-size: 1.0625rem;
                    font-weight: 700;
                    color: var(--slate-900);
                }

                .cal-nav {
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                    background: var(--slate-50);
                    padding: 0.25rem 0.5rem;
                    border-radius: 8px;
                }

                .cal-nav button {
                    border: none;
                    background: transparent;
                    cursor: pointer;
                    color: var(--slate-400);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                }

                .cal-nav button:hover {
                    color: var(--slate-700);
                }

                .cal-month {
                    font-size: 0.75rem;
                    font-weight: 700;
                    color: var(--slate-700);
                }

                .cal-grid {
                    display: grid;
                    grid-template-columns: repeat(7, 1fr);
                    gap: 0.25rem;
                    text-align: center;
                }

                .cal-day-header {
                    font-size: 0.625rem;
                    font-weight: 700;
                    color: var(--slate-400);
                    margin-bottom: 0.5rem;
                }

                .cal-cell {
                    height: 28px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 0.75rem;
                    color: var(--slate-700);
                    font-weight: 500;
                    border-radius: 6px;
                    cursor: pointer;
                }

                .cal-cell:hover {
                    background: var(--slate-50);
                }

                .cal-today {
                    background: var(--slate-900);
                    color: white;
                    font-weight: 700;
                }

                .cal-today:hover {
                    background: var(--slate-800);
                }

                .cal-event {
                    position: relative;
                    color: var(--primary);
                    font-weight: 700;
                    background: #eff6ff;
                }

                .cal-event::after {
                    content: '';
                    position: absolute;
                    bottom: 2px;
                    left: 50%;
                    transform: translateX(-50%);
                    width: 4px;
                    height: 4px;
                    background: var(--primary);
                    border-radius: 50%;
                }

                .schedule-card {
                    background: linear-gradient(to right, rgba(236, 253, 245, 0.5), rgba(209, 250, 229, 0.3));
                    border: 1px solid #d1fae5;
                    border-radius: 12px;
                    padding: 1.25rem;
                    display: flex;
                    gap: 1rem;
                    align-items: center;
                }

                .schedule-icon {
                    width: 40px;
                    height: 40px;
                    border-radius: 10px;
                    background: #d1fae5;
                    color: #059669;
                    display: flex;
                    align-items: center;
                    justify-content: center;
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
                            <div class="page-title-section">
                                <div>
                                    <h1>Bill Management</h1>
                                    <p>Stay on top of your financial obligations with smart scheduling.</p>
                                </div>
                                <button class="btn-black" onclick="addNewBiller()">
                                    <span class="material-symbols-outlined" style="font-size:18px">add</span>
                                    Add New Biller
                                </button>
                            </div>

                            <div class="summary-grid" id="summary-container">
                                <!-- Rendered via JS -->
                            </div>

                            <div class="layout-grid">
                                <!-- Left: Bills List -->
                                <div>
                                    <div class="section-header-flex">
                                        <h2 class="section-title">
                                            <div class="section-title-icon"><span class="material-symbols-outlined"
                                                    style="font-size:18px">receipt_long</span></div>
                                            Upcoming Bills
                                        </h2>
                                        <a href="#"
                                            style="color:var(--primary); font-size:0.875rem; font-weight:600; text-decoration:none; display:flex; align-items:center; gap:0.25rem;">
                                            View History <span class="material-symbols-outlined"
                                                style="font-size:16px">arrow_forward</span>
                                        </a>
                                    </div>

                                    <div id="bills-container">
                                        <!-- Rendered via JS -->
                                    </div>
                                </div>

                                <!-- Right: Calendar -->
                                <div id="calendar-container">
                                    <!-- Rendered via JS -->
                                </div>
                            </div>
                        </div>
                    </main>
                </div>
            </div>
            <script src="${pageContext.request.contextPath}/js/api.js?v=2"></script>
            <script src="${pageContext.request.contextPath}/js/app.js"></script>
            <script>
                // State Management
                let billsData = JSON.parse(sessionStorage.getItem('nexus_bills_data'));

                const initialBills = [
                    { id: 1, name: 'Metro Electric', desc: 'Bill #4920 \u2022 Monthly Usage', amount: 145.20, dueDate: '2026-10-15', dateString: 'Oct 15', icon: 'bolt', colorPrefix: 'orange', auto: false, status: 'due' },
                    { id: 2, name: 'FiberNet', desc: 'Account #8812 \u2022 Internet Services', amount: 89.99, dueDate: '2026-10-18', dateString: 'Oct 18', icon: 'wifi', colorPrefix: 'blue', auto: true, status: 'scheduled' },
                    { id: 3, name: 'Platinum Card', desc: 'Card ending in 4091 \u2022 Statement Balance', amount: 450.00, dueDate: '2026-10-24', dateString: 'Oct 24', icon: 'credit_card', colorPrefix: 'purple', auto: false, status: 'due' }
                ];

                if (!billsData) {
                    billsData = initialBills;
                    sessionStorage.setItem('nexus_bills_data', JSON.stringify(billsData));
                }

                const CURRENT_BALANCE = 3135.99; // Mock initial balance for calculation

                // Format Currency
                function formatMYR(amount) {
                    return 'RM ' + parseFloat(amount).toLocaleString('en-US', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
                }

                // Main Render Calls
                function renderUI() {
                    renderSummary();
                    renderBillsList();
                    renderCalendar();
                }

                // Render Summary Section
                function renderSummary() {
                    let totalDue = 0;
                    let numDueSoon = 0;
                    let soonNames = [];

                    billsData.forEach(bill => {
                        if (bill.status !== 'paid') {
                            totalDue += bill.amount;
                            numDueSoon++;
                            if (soonNames.length < 2) soonNames.push(bill.name);
                        }
                    });

                    const projectedBalance = CURRENT_BALANCE - totalDue;
                    const soonText = soonNames.length > 0 ? soonNames.join(' & ') : 'All caught up';

                    document.getElementById('summary-container').innerHTML = `
                        <div class="summary-card">
                            <span class="material-symbols-outlined summary-card-icon">calendar_month</span>
                            <div class="summary-label">Total Due This Week</div>
                            <div class="summary-value">\${formatMYR(totalDue)}</div>
                            <div class="summary-sub" style="color: #059669; background: #ecfdf5; padding: 0.25rem 0.5rem; border-radius: 6px; width: fit-content;">
                                <span class="material-symbols-outlined" style="font-size:14px">trending_down</span> 12% less than last week
                            </div>
                        </div>
                        <div class="summary-card">
                            <span class="material-symbols-outlined summary-card-icon" style="color:var(--purple-200);">savings</span>
                            <div class="summary-label">Projected Balance</div>
                            <div class="summary-value">\${formatMYR(projectedBalance)}</div>
                            <div class="summary-sub" style="color: var(--slate-500);">
                                After all scheduled bills are paid
                            </div>
                        </div>
                        <div class="summary-card summary-primary">
                            <span class="material-symbols-outlined summary-card-icon">bolt</span>
                            <div style="display:flex; flex-direction:column; height: 100%; justify-content:space-between">
                                <div>
                                    <div class="summary-label">Quick Action</div>
                                    <div class="summary-value" style="font-size:1.75rem; font-family:'Outfit'">\${numDueSoon} Bills Due Soon</div>
                                    <div class="summary-sub">\${soonText}</div>
                                </div>
                                <button class="btn-glass" onclick="payAllBils()" \${numDueSoon===0 ? 'disabled style="opacity:0.5"' : ''}>Review & Pay All</button>
                            </div>
                        </div>
                    `;
                }

                // Render Bills List
                function renderBillsList() {
                    const container = document.getElementById('bills-container');

                    if (billsData.every(b => b.status === 'paid')) {
                        container.innerHTML = '<div style="padding: 2rem; text-align: center; border: 2px dashed var(--slate-200); border-radius: 16px; color: var(--slate-400);">No upcoming bills. You are all caught up!</div>';
                        return;
                    }

                    let htmlMarkup = '';
                    billsData.forEach(bill => {
                        if (bill.status === 'paid') return; // Hide paid bills

                        const bgColor = bill.colorPrefix === 'orange' ? '#fff7ed' :
                            bill.colorPrefix === 'blue' ? '#eff6ff' : '#faf5ff';
                        const fgColor = bill.colorPrefix === 'orange' ? '#ea580c' :
                            bill.colorPrefix === 'blue' ? '#2563eb' : '#9333ea';

                        let dueBadge = '';
                        if (bill.dateString === 'Oct 15') { // Mock logic for 'In 2 Days'
                            dueBadge = `<div class="badge-due">In 2 Days</div>`;
                        }

                        htmlMarkup += `
                        <div class="bill-card bill-card-\${bill.colorPrefix}">
                            <div class="bill-card-content">
                                <div class="bill-info">
                                    <div class="bill-icon" style="background:\${bgColor};color:\${fgColor};"><span class="material-symbols-outlined">\${bill.icon}</span></div>
                                    <div class="bill-name-group">
                                        <div class="bill-name-row">
                                            <div class="bill-name">\${bill.name}</div>
                                            \${dueBadge}
                                        </div>
                                        <div class="bill-desc">\${bill.desc}</div>
                                    </div>
                                </div>
                                <div class="bill-actions">
                                    <div class="bill-amount-group">
                                        <div class="bill-amount">\${formatMYR(bill.amount)}</div>
                                        <div class="bill-due-date">Due \${bill.dateString}</div>
                                    </div>
                                    <div class="bill-pay-btn-group">
                                        <div class="toggle-container" onclick="toggleAutoPay(\${bill.id})">
                                            <div class="toggle-switch \${bill.auto ? 'active' : ''}"></div>
                                            <div class="toggle-label">Auto</div>
                                        </div>
                                        \${bill.status === 'scheduled' && bill.auto 
                                            ? \`<button class="btn-scheduled"><span class="material-symbols-outlined" style="font-size:16px;vertical-align:-3px;margin-right:4px">check_circle</span>Scheduled</button>\` 
                                            : \`<button class="btn-pay" onclick="paySingleBill(\${bill.id})">Pay Now</button>\`}
                                    </div>
                                </div>
                            </div>
                        </div>`;
                    });
                    container.innerHTML = htmlMarkup;
                }

                // Render Calendar
                function renderCalendar() {
                    let activeDates = billsData.filter(b => b.status !== 'paid').map(b => b.dateString);
                    let cells = '';

                    // Generate Mock October 2026 Grid
                    // Starts on Thursday (day index 4), ends on 31 (Sat, day index 6)
                    const offset = 4; // empty cells at start

                    for (let i = 0; i < offset; i++) cells += `<div></div>`;

                    for (let i = 1; i <= 31; i++) {
                        let isToday = (i === 13); // Mock today is Oct 13
                        let isEvent = activeDates.includes(`Oct \${i}`);
                        let classes = 'cal-cell';
                        if (isToday) classes += ' cal-today';
                        if (isEvent) classes += ' cal-event';

                        cells += `<div class="\${classes}">\${i}</div>`;
                    }

                    let scheduleHtml = `
                    <div class="section-header-flex" style="margin-bottom:1rem;">
                        <h3 style="font-size:0.75rem; font-weight:700; text-transform:uppercase; letter-spacing:0.05em; color:var(--slate-500)">
                            Today's Schedule</h3>
                    </div>
                    <div class="schedule-card">
                        <div class="schedule-icon"><span class="material-symbols-outlined">check</span></div>
                        <div>
                            <div style="font-weight:700; color:var(--slate-900); font-size:0.9375rem">All clear today</div>
                            <div style="font-size:0.8125rem; color:var(--slate-500); margin-top:0.25rem;">Relax, no payments due.</div>
                        </div>
                    </div>`;

                    document.getElementById('calendar-container').innerHTML = `
                    <div>
                        <div class="calendar-card">
                            <div class="cal-header">
                                <div class="cal-title">Calendar</div>
                                <div class="cal-nav">
                                    <button><span class="material-symbols-outlined" style="font-size:18px">chevron_left</span></button>
                                    <span class="cal-month">October 2026</span>
                                    <button><span class="material-symbols-outlined" style="font-size:18px">chevron_right</span></button>
                                </div>
                            </div>
                            <div class="cal-grid">
                                <div class="cal-day-header">S</div>
                                <div class="cal-day-header">M</div>
                                <div class="cal-day-header">T</div>
                                <div class="cal-day-header">W</div>
                                <div class="cal-day-header">T</div>
                                <div class="cal-day-header">F</div>
                                <div class="cal-day-header">S</div>
                                \${cells}
                            </div>
                        </div>
                        \${scheduleHtml}
                    </div>
                    `;
                }

                // Interactions
                function toggleAutoPay(id) {
                    const bill = billsData.find(b => b.id === id);
                    if (bill) {
                        bill.auto = !bill.auto;
                        bill.status = bill.auto ? 'scheduled' : 'due';
                        sessionStorage.setItem('nexus_bills_data', JSON.stringify(billsData));
                        renderUI();
                    }
                }

                function paySingleBill(id) {
                    const billIndex = billsData.findIndex(b => b.id === id);
                    if (billIndex !== -1) {
                        billsData[billIndex].status = 'paid';
                        sessionStorage.setItem('nexus_bills_data', JSON.stringify(billsData));
                        renderUI();
                    }
                }

                function payAllBils() {
                    billsData.forEach(b => b.status = 'paid');
                    sessionStorage.setItem('nexus_bills_data', JSON.stringify(billsData));
                    renderUI();
                }

                function addNewBiller() {
                    API.showNotification('Add New Biller modal will appear here.', 'info');
                }

                if (requireAuth('${pageContext.request.contextPath}')) {
                    initSidebar();
                    renderUI(); // Initial initialization
                }
            </script>
        </body>

        </html>