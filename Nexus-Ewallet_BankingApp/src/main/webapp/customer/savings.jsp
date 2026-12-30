<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% request.setAttribute("currentPage", "savings" ); request.setAttribute("pageTitle", "" ); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Savings Goals - Nexus Wallet</title>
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

                .btn-gradient {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.5rem;
                    background: linear-gradient(135deg, #10b981, #059669);
                    color: white;
                    font-weight: 700;
                    font-size: 0.875rem;
                    padding: 0.75rem 1.25rem;
                    border-radius: 12px;
                    border: none;
                    cursor: pointer;
                    box-shadow: 0 4px 14px rgba(16, 185, 129, 0.3);
                    transition: all 0.2s;
                    font-family: inherit;
                }

                .btn-gradient:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 6px 20px rgba(16, 185, 129, 0.4);
                }

                /* Stats Grid */
                .stats-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
                    gap: 1.5rem;
                    margin-bottom: 2.5rem;
                }

                .stat-card {
                    background: rgba(255, 255, 255, 0.8);
                    backdrop-filter: blur(12px);
                    border-radius: 20px;
                    border: 1px solid rgba(255, 255, 255, 0.5);
                    padding: 1.5rem;
                    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.03);
                    transition: transform 0.2s;
                }

                .stat-card:hover {
                    transform: translateY(-4px);
                }

                .stat-icon {
                    width: 48px;
                    height: 48px;
                    border-radius: 14px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    margin-bottom: 1rem;
                }

                .stat-title {
                    font-size: 0.875rem;
                    font-weight: 600;
                    color: var(--slate-500);
                    margin-bottom: 0.5rem;
                }

                .stat-value {
                    font-size: 2rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    font-family: 'JetBrains Mono', monospace;
                    letter-spacing: -0.02em;
                }

                .stat-trend {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.25rem;
                    font-size: 0.8125rem;
                    font-weight: 600;
                    margin-top: 0.75rem;
                    padding: 0.25rem 0.5rem;
                    border-radius: 6px;
                }

                /* Layout Grid */
                .savings-layout {
                    display: grid;
                    grid-template-columns: 2fr 1fr;
                    gap: 2rem;
                    margin-bottom: 2rem;
                }

                @media (max-width: 1024px) {
                    .savings-layout {
                        grid-template-columns: 1fr;
                    }
                }

                /* Goals Goals */
                .section-header {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.25rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    margin-bottom: 1.25rem;
                }

                .goals-grid {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 1.5rem;
                }

                @media (max-width: 768px) {
                    .goals-grid {
                        grid-template-columns: 1fr;
                    }
                }

                .goal-card {
                    background: white;
                    border-radius: 20px;
                    border: 1px solid var(--slate-200);
                    padding: 1.5rem;
                    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.02);
                    display: flex;
                    flex-direction: column;
                    transition: all 0.2s;
                }

                .goal-card:hover {
                    border-color: var(--primary);
                    box-shadow: 0 10px 30px rgba(37, 99, 235, 0.08);
                }

                .goal-header {
                    display: flex;
                    justify-content: space-between;
                    align-items: flex-start;
                    margin-bottom: 1.5rem;
                }

                .goal-icon {
                    width: 56px;
                    height: 56px;
                    border-radius: 16px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                }

                .goal-options {
                    background: none;
                    border: none;
                    color: var(--slate-400);
                    cursor: pointer;
                    transition: color 0.2s;
                }

                .goal-options:hover {
                    color: var(--slate-700);
                }

                .goal-title {
                    font-size: 1.125rem;
                    font-weight: 700;
                    color: var(--slate-900);
                }

                .goal-target-date {
                    font-size: 0.8125rem;
                    color: var(--slate-500);
                    margin-top: 0.25rem;
                }

                .goal-amounts {
                    display: flex;
                    justify-content: space-between;
                    align-items: flex-end;
                    margin-bottom: 0.75rem;
                    margin-top: auto;
                    padding-top: 1.5rem;
                }

                .goal-current {
                    font-size: 1.5rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    font-family: 'JetBrains Mono', monospace;
                }

                .goal-target {
                    font-size: 0.8125rem;
                    color: var(--slate-500);
                }

                .goal-percent {
                    font-size: 0.875rem;
                    font-weight: 700;
                }

                .progress-bar-bg {
                    height: 8px;
                    background: var(--slate-100);
                    border-radius: 999px;
                    overflow: hidden;
                }

                .progress-bar-fill {
                    height: 100%;
                    border-radius: 999px;
                    transition: width 1s cubic-bezier(0.16, 1, 0.3, 1);
                }

                .goal-actions {
                    display: flex;
                    gap: 0.75rem;
                    margin-top: 1.5rem;
                }

                .btn-goal {
                    flex: 1;
                    height: 40px;
                    border-radius: 10px;
                    font-weight: 600;
                    font-size: 0.875rem;
                    font-family: inherit;
                    cursor: pointer;
                    transition: all 0.2s;
                }

                .btn-goal-primary {
                    background: var(--slate-900);
                    color: white;
                    border: none;
                }

                .btn-goal-primary:hover {
                    background: var(--slate-800);
                    transform: translateY(-1px);
                }

                .btn-goal-outline {
                    background: transparent;
                    color: var(--slate-700);
                    border: 1px solid var(--slate-200);
                }

                .btn-goal-outline:hover {
                    background: var(--slate-50);
                    border-color: var(--slate-300);
                }

                /* Right Column */
                .glass-panel {
                    background: white;
                    border-radius: 20px;
                    padding: 1.5rem;
                    border: 1px solid var(--slate-200);
                    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.02);
                }

                /* Activity Row */
                .activity-row {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    padding: 1.25rem 0;
                    border-bottom: 1px solid var(--slate-100);
                }

                .activity-row:last-child {
                    border-bottom: none;
                }

                .activity-left {
                    display: flex;
                    align-items: center;
                    gap: 1rem;
                }

                .activity-icon {
                    width: 44px;
                    height: 44px;
                    border-radius: 12px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                }

                .activity-title {
                    font-size: 0.875rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    margin-bottom: 0.25rem;
                }

                .activity-desc {
                    font-size: 0.8125rem;
                    color: var(--slate-500);
                }

                .activity-amount {
                    font-size: 0.9375rem;
                    font-weight: 700;
                    color: #10b981;
                    font-family: 'JetBrains Mono', monospace;
                    text-align: right;
                    max-width: 90px;
                    line-height: 1.4;
                }

                /* Pro Tip */
                .pro-tip {
                    background: linear-gradient(135deg, #1e293b, #0f172a);
                    border-radius: 16px;
                    padding: 1.5rem;
                    color: white;
                    position: relative;
                    overflow: hidden;
                    margin-top: 1.5rem;
                    box-shadow: 0 10px 25px rgba(15, 23, 42, 0.2);
                }

                .pro-tip::after {
                    content: '';
                    position: absolute;
                    top: -50%;
                    right: -20%;
                    width: 200px;
                    height: 200px;
                    background: radial-gradient(circle, rgba(56, 189, 248, 0.15) 0%, transparent 70%);
                    border-radius: 50%;
                    pointer-events: none;
                }

                .pro-tip-header {
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                    color: #38bdf8;
                    margin-bottom: 0.75rem;
                }

                .pro-tip-header span:last-child {
                    font-size: 0.75rem;
                    font-weight: 700;
                    text-transform: uppercase;
                    letter-spacing: 0.1em;
                }

                .pro-tip p {
                    font-size: 0.875rem;
                    color: var(--slate-300);
                    line-height: 1.6;
                    margin-bottom: 1rem;
                }

                .pro-tip a {
                    color: white;
                    font-size: 0.875rem;
                    font-weight: 700;
                    text-decoration: none;
                    display: flex;
                    align-items: center;
                    gap: 0.25rem;
                    transition: gap 0.2s;
                }

                .pro-tip a:hover {
                    gap: 0.5rem;
                }

                /* Form tweaks */
                input[type="number"]::-webkit-inner-spin-button,
                input[type="number"]::-webkit-outer-spin-button {
                    -webkit-appearance: none;
                    margin: 0;
                }
            </style>

            <!-- Flatpickr for Modern Datepicker -->
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/themes/airbnb.css">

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
                                    <h1>Your Savings</h1>
                                    <p>Track and manage your financial goals effortlessly.</p>
                                </div>
                                <button class="btn-gradient">
                                    <span class="material-symbols-outlined" style="font-size:18px">add</span>
                                    Create New Goal
                                </button>
                            </div>

                            <div class="stats-grid">
                                <div class="stat-card">
                                    <div class="stat-icon"
                                        style="background:linear-gradient(135deg,#ecfdf5,#d1fae5);color:#059669;">
                                        <span class="material-symbols-outlined">savings</span>
                                    </div>
                                    <div class="stat-title">Total Saved</div>
                                    <div class="stat-value" id="stat-total-saved">RM 0.00</div>
                                    <div class="stat-trend" style="background:#ecfdf5;color:#059669;">
                                        <span class="material-symbols-outlined"
                                            style="font-size:14px">trending_up</span> <span
                                            id="stat-total-saved-trend">+RM 0 this month</span>
                                    </div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-icon"
                                        style="background:linear-gradient(135deg,#eff6ff,#dbeafe);color:#2563eb;">
                                        <span class="material-symbols-outlined">autorenew</span>
                                    </div>
                                    <div class="stat-title">Monthly Auto-Save</div>
                                    <div class="stat-value" id="stat-monthly-auto">RM 0.00</div>
                                    <div class="stat-trend" style="background:#f8fafc;color:#64748b;"
                                        id="stat-monthly-auto-trend">
                                        Across 0 active goals
                                    </div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-icon"
                                        style="background:linear-gradient(135deg,#f5f3ff,#ede9fe);color:#7c3aed;">
                                        <span class="material-symbols-outlined">emoji_events</span>
                                    </div>
                                    <div class="stat-title">Goals Completed</div>
                                    <div class="stat-value" id="stat-goals-completed">0</div>
                                    <div class="stat-trend" style="background:#f8fafc;color:#64748b;">
                                        <a href="#" style="color:#7c3aed;text-decoration:none;">View past goals</a>
                                    </div>
                                </div>
                            </div>

                            <div class="savings-layout">
                                <!-- Left: Goals -->
                                <div>
                                    <h2 class="section-header">Active Goals</h2>
                                    <div class="goals-grid" id="goals-container">
                                        <!-- Goals populated dynamically via JS -->
                                    </div>
                                </div>

                                <!-- Right: Activity & Tips -->
                                <div>
                                    <h2 class="section-header">Recent Activity</h2>
                                    <div class="glass-panel" style="padding: 0 1.5rem;">
                                        <div id="savings-activity-container">
                                            <!-- Activity rows populated dynamically via JS -->
                                        </div>
                                        <div
                                            style="text-align:center;padding:1.25rem 0;border-top:1px solid var(--slate-100)">
                                            <a href="#"
                                                style="color:#3b82f6;font-size:0.875rem;font-weight:700;text-decoration:none;">View
                                                All Activity</a>
                                        </div>
                                    </div>

                                    <div class="pro-tip">
                                        <div class="pro-tip-header">
                                            <span class="material-symbols-outlined"
                                                style="font-size:18px">lightbulb</span>
                                            <span>Pro Tip</span>
                                        </div>
                                        <p>You're on track to hit your Emergency Fund goal 2 months early! Consider
                                            increasing your House Down Payment contribution.</p>
                                        <a href="#">Adjust Contributions <span class="material-symbols-outlined"
                                                style="font-size:16px">arrow_forward</span></a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </main>
                </div>
            </div>
            <!-- Create New Goal Modal -->
            <div id="new-goal-modal"
                style="display:none;position:fixed;top:0;left:0;width:100%;height:100%;background:rgba(15,23,42,0.4);backdrop-filter:blur(4px);z-index:9999;align-items:center;justify-content:center;opacity:0;transition:opacity 0.3s ease;">
                <div
                    style="background:white;width:100%;max-width:440px;border-radius:24px;padding:2rem;box-shadow:0 20px 40px rgba(0,0,0,0.1);transform:scale(0.95);transition:transform 0.3s cubic-bezier(0.16, 1, 0.3, 1);">
                    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:1.5rem;">
                        <h2
                            style="font-family:'Outfit',sans-serif;font-size:1.25rem;font-weight:700;color:var(--slate-900);">
                            Create New Goal</h2>
                        <button onclick="closeNewGoalModal()"
                            style="background:none;border:none;color:var(--slate-400);cursor:pointer;padding:4px;border-radius:50%;display:flex;align-items:center;justify-content:center;transition:all 0.2s;">
                            <span class="material-symbols-outlined" style="font-size:20px;">close</span>
                        </button>
                    </div>
                    <div style="display:flex;flex-direction:column;gap:1.5rem;">
                        <div>
                            <label
                                style="display:block;font-size:0.8125rem;font-weight:700;color:var(--slate-600);margin-bottom:0.5rem;">Goal
                                Name</label>
                            <input type="text" id="new-goal-name" placeholder="e.g. Travel to Japan"
                                style="width:100%;padding:0.75rem 1rem;border:1px solid #e2e8f0;border-radius:12px;font-family:inherit;font-size:0.9375rem;color:var(--slate-700);outline:none;transition:all 0.2s;box-sizing:border-box;box-shadow:inset 0 1px 2px rgba(0,0,0,0.02);"
                                onfocus="this.style.borderColor='#3b82f6';this.style.boxShadow='0 0 0 3px rgba(59,130,246,0.1)'"
                                onblur="this.style.borderColor='#e2e8f0';this.style.boxShadow='inset 0 1px 2px rgba(0,0,0,0.02)'">
                        </div>
                        <div>
                            <label
                                style="display:block;font-size:0.8125rem;font-weight:700;color:var(--slate-600);margin-bottom:0.5rem;">Target
                                Amount</label>
                            <div style="position:relative;display:flex;align-items:center;border:1px solid #e2e8f0;border-radius:12px;transition:all 0.2s;box-sizing:border-box;box-shadow:inset 0 1px 2px rgba(0,0,0,0.02);background:white;padding-right:0.5rem;"
                                id="amount-input-wrapper">
                                <input type="number" id="new-goal-amount" placeholder="5000"
                                    style="width:100%;padding:0.75rem 1rem;border:none;background:transparent;font-family:inherit;font-size:0.9375rem;color:var(--slate-700);outline:none;box-sizing:border-box;appearance:textfield;-moz-appearance:textfield;"
                                    onfocus="document.getElementById('amount-input-wrapper').style.borderColor='#3b82f6';document.getElementById('amount-input-wrapper').style.boxShadow='0 0 0 3px rgba(59,130,246,0.1)'"
                                    onblur="document.getElementById('amount-input-wrapper').style.borderColor='#e2e8f0';document.getElementById('amount-input-wrapper').style.boxShadow='inset 0 1px 2px rgba(0,0,0,0.02)'">
                                <div
                                    style="display:flex;flex-direction:column;align-items:center;justify-content:center;color:var(--slate-400);">
                                    <span class="material-symbols-outlined"
                                        style="font-size:16px;cursor:pointer;line-height:1;margin-bottom:-4px;"
                                        onclick="document.getElementById('new-goal-amount').stepUp()">keyboard_arrow_up</span>
                                    <span class="material-symbols-outlined"
                                        style="font-size:16px;cursor:pointer;line-height:1;margin-top:-4px;"
                                        onclick="document.getElementById('new-goal-amount').stepDown()">keyboard_arrow_down</span>
                                </div>
                            </div>
                        </div>
                        <div>
                            <label
                                style="display:block;font-size:0.8125rem;font-weight:700;color:var(--slate-600);margin-bottom:0.5rem;">Target
                                Date</label>
                            <div style="position:relative;display:flex;align-items:center;border:1px solid #e2e8f0;border-radius:12px;transition:all 0.2s;box-sizing:border-box;box-shadow:inset 0 1px 2px rgba(0,0,0,0.02);background:white;"
                                id="date-input-wrapper">
                                <input type="text" id="new-goal-date" placeholder="--------- ----"
                                    style="width:100%;padding:0.75rem 1rem;border:none;background:transparent;font-family:inherit;font-size:0.9375rem;color:var(--slate-700);outline:none;box-sizing:border-box;letter-spacing:1px;cursor:pointer;"
                                    onfocus="document.getElementById('date-input-wrapper').style.borderColor='#3b82f6';document.getElementById('date-input-wrapper').style.boxShadow='0 0 0 3px rgba(59,130,246,0.1)'"
                                    onblur="document.getElementById('date-input-wrapper').style.borderColor='#e2e8f0';document.getElementById('date-input-wrapper').style.boxShadow='inset 0 1px 2px rgba(0,0,0,0.02)'">
                                <span class="material-symbols-outlined"
                                    style="position:absolute;right:1rem;color:var(--slate-900);font-size:18px;pointer-events:none;">calendar_today</span>
                            </div>
                        </div>
                        <div>
                            <label
                                style="display:block;font-size:0.8125rem;font-weight:700;color:var(--slate-600);margin-bottom:0.75rem;">Select
                                Icon</label>
                            <div style="display:flex;gap:0.75rem;flex-wrap:wrap;" id="new-goal-icons">
                                <button type="button" class="icon-select-btn selected" data-icon="health_and_safety"
                                    data-color="#10b981" data-bg="#ecfdf5"
                                    style="width:48px;height:48px;border-radius:12px;border:none;background:#ecfdf5;color:#10b981;cursor:pointer;display:flex;align-items:center;justify-content:center;transition:transform 0.2s;"
                                    onclick="selectGoalIcon(this)">
                                    <span class="material-symbols-outlined">health_and_safety</span>
                                </button>
                                <button type="button" class="icon-select-btn" data-icon="flight_takeoff"
                                    data-color="#8b5cf6" data-bg="#f5f3ff"
                                    style="width:48px;height:48px;border-radius:12px;border:none;background:#f5f3ff;color:#8b5cf6;cursor:pointer;display:flex;align-items:center;justify-content:center;transition:transform 0.2s;"
                                    onclick="selectGoalIcon(this)">
                                    <span class="material-symbols-outlined">flight_takeoff</span>
                                </button>
                                <button type="button" class="icon-select-btn" data-icon="home" data-color="#3b82f6"
                                    data-bg="#eff6ff"
                                    style="width:48px;height:48px;border-radius:12px;border:none;background:#eff6ff;color:#3b82f6;cursor:pointer;display:flex;align-items:center;justify-content:center;transition:transform 0.2s;"
                                    onclick="selectGoalIcon(this)">
                                    <span class="material-symbols-outlined">home</span>
                                </button>
                                <button type="button" class="icon-select-btn" data-icon="directions_car"
                                    data-color="#f59e0b" data-bg="#fffbeb"
                                    style="width:48px;height:48px;border-radius:12px;border:none;background:#fffbeb;color:#f59e0b;cursor:pointer;display:flex;align-items:center;justify-content:center;transition:transform 0.2s;"
                                    onclick="selectGoalIcon(this)">
                                    <span class="material-symbols-outlined">directions_car</span>
                                </button>
                                <button type="button" class="icon-select-btn" data-icon="school" data-color="#ec4899"
                                    data-bg="#fdf2f8"
                                    style="width:48px;height:48px;border-radius:12px;border:none;background:#fdf2f8;color:#ec4899;cursor:pointer;display:flex;align-items:center;justify-content:center;transition:transform 0.2s;"
                                    onclick="selectGoalIcon(this)">
                                    <span class="material-symbols-outlined">school</span>
                                </button>
                            </div>
                        </div>
                    </div>
                    <div style="margin-top:2rem;display:flex;gap:1rem;">
                        <button onclick="closeNewGoalModal()"
                            style="flex:1;padding:0.75rem;border-radius:12px;border:1px solid var(--slate-200);background:white;color:var(--slate-700);font-weight:700;font-family:inherit;font-size:0.875rem;cursor:pointer;transition:all 0.2s;">Cancel</button>
                        <button onclick="saveNewGoal()"
                            style="flex:1;padding:0.75rem;border-radius:12px;border:none;background:var(--slate-900);color:white;font-weight:700;font-family:inherit;font-size:0.875rem;cursor:pointer;transition:all 0.2s;box-shadow:0 4px 12px rgba(15,23,42,0.15);">Create
                            Goal</button>
                    </div>
                </div>
            </div>

            <!-- Add Funds Modal Placeholder (Implementation can be added to complete flow) -->
            <div id="add-funds-modal"
                style="display:none;position:fixed;top:0;left:0;width:100%;height:100%;background:rgba(15,23,42,0.6);backdrop-filter:blur(8px);z-index:9999;align-items:center;justify-content:center;opacity:0;transition:opacity 0.3s ease;">
                <!-- Add funds logic omitted for brevity in this replace text -> can be added later if needed -->
            </div>

            <script src="${pageContext.request.contextPath}/js/api.js?v=2"></script>
            <script src="${pageContext.request.contextPath}/js/app.js"></script>

            <!-- Flatpickr JS -->
            <script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>
            <script src="https://cdn.jsdelivr.net/npm/flatpickr/dist/plugins/monthSelect/index.js"></script>
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/plugins/monthSelect/style.css">

            <script>
                // Initialize Flatpickr for the custom date input
                document.addEventListener('DOMContentLoaded', function () {
                    flatpickr("#new-goal-date", {
                        plugins: [
                            new monthSelectPlugin({
                                shorthand: true, // Output like "Jan 2026"
                                dateFormat: "Y-m", // Internal value format
                                altFormat: "M Y",  // Display format
                                theme: "light" // or "dark"
                            })
                        ],
                        altInput: true,
                        disableMobile: "true"
                    });

                    // Add styling overrides to Flatpickr input created via plugin
                    setTimeout(() => {
                        const fpAltInput = document.querySelector('.flatpickr-input.form-control.input');
                        if (fpAltInput) {
                            fpAltInput.style.width = '100%';
                            fpAltInput.style.padding = '0.75rem 1rem';
                            fpAltInput.style.border = 'none';
                            fpAltInput.style.background = 'transparent';
                            fpAltInput.style.fontFamily = 'inherit';
                            fpAltInput.style.fontSize = '0.9375rem';
                            fpAltInput.style.color = 'var(--slate-700)';
                            fpAltInput.style.outline = 'none';
                            fpAltInput.style.boxSizing = 'border-box';
                            fpAltInput.style.cursor = 'pointer';
                        }
                    }, 500);
                });

                // Initial Default Data
                const defaultGoals = [
                    { id: 1, name: 'Emergency Fund', targetDate: '2026-12', currentAmount: 10000, targetAmount: 15000, icon: 'health_and_safety', color: '#10b981', bg: '#ecfdf5' },
                    { id: 2, name: 'Japan Trip', targetDate: '2026-10', currentAmount: 3000, targetAmount: 5000, icon: 'flight_takeoff', color: '#8b5cf6', bg: '#f5f3ff' },
                    { id: 3, name: 'House Down Payment', targetDate: '2028-06', currentAmount: 11500, targetAmount: 40000, icon: 'home', color: '#3b82f6', bg: '#eff6ff' }
                ];

                const defaultActivities = [
                    { id: 1, title: 'Auto-save', desc: 'Emergency Fund • Today', amount: 500, icon: 'autorenew', color: '#10b981', bg: '#ecfdf5' },
                    { id: 2, title: 'Manual Transfer', desc: 'Japan Trip • Yesterday', amount: 200, icon: 'add', color: '#3b82f6', bg: '#eff6ff' },
                    { id: 3, title: 'Auto-save', desc: 'House Down Payment • Oct 15', amount: 350, icon: 'autorenew', color: '#10b981', bg: '#ecfdf5' }
                ];

                let goals = JSON.parse(sessionStorage.getItem('nexus_savings_goals'));
                if (!goals) {
                    goals = defaultGoals;
                    sessionStorage.setItem('nexus_savings_goals', JSON.stringify(goals));
                }

                let activities = JSON.parse(sessionStorage.getItem('nexus_savings_activities'));
                if (!activities) {
                    activities = defaultActivities;
                    sessionStorage.setItem('nexus_savings_activities', JSON.stringify(activities));
                }

                function formatMonthYear(yyyymm) {
                    if (!yyyymm) return 'No Date';
                    const parts = yyyymm.split('-');
                    if (parts.length !== 2) return yyyymm;
                    const date = new Date(parts[0], parseInt(parts[1]) - 1);
                    return date.toLocaleString('default', { month: 'short', year: 'numeric' });
                }

                function renderStats() {
                    let totalSaved = 0;
                    let numActive = goals.length;

                    goals.forEach(g => { totalSaved += parseFloat(g.currentAmount); });

                    document.getElementById('stat-total-saved').textContent = formatCurrency(totalSaved);
                    // Fixed dummy monthly auto-save logic for demo purposes
                    document.getElementById('stat-monthly-auto').textContent = formatCurrency(numActive > 0 ? 850 : 0);
                    document.getElementById('stat-monthly-auto-trend').textContent = 'Across ' + numActive + ' active goals';
                    document.getElementById('stat-goals-completed').textContent = '2'; // Dummy data for completed
                }

                function renderGoals() {
                    const container = document.getElementById('goals-container');
                    if (goals.length === 0) {
                        container.innerHTML = '<div style="grid-column: 1 / -1; padding: 4rem; text-align: center; border: 2px dashed var(--slate-200); border-radius: 20px; color: var(--slate-400);">No active goals. Create one to start saving!</div>';
                        return;
                    }

                    container.innerHTML = goals.map((goal, index) => {
                        const percent = goal.targetAmount > 0 ? Math.min(100, Math.round((goal.currentAmount / goal.targetAmount) * 100)) : 0;
                        const isFullRow = goals.length % 2 !== 0 && index === goals.length - 1; // Unpaired last item spans full width

                        return `
                        <div class="goal-card" \${isFullRow ? 'style="grid-column: 1 / -1;"' : ''}>
                            <div class="goal-header">
                                <div class="goal-icon" style="background:\${goal.bg};color:\${goal.color};">
                                    <span class="material-symbols-outlined">\${goal.icon}</span>
                                </div>
                                <button class="goal-options"><span class="material-symbols-outlined">more_vert</span></button>
                            </div>
                            <div>
                                <div class="goal-title">\${goal.name}</div>
                                <div class="goal-target-date">Target: \${formatMonthYear(goal.targetDate)}</div>
                            </div>
                            <div class="goal-amounts">
                                <div>
                                    <div class="goal-current">\${formatCurrency(goal.currentAmount)}</div>
                                    <div class="goal-target">of \${formatCurrency(goal.targetAmount)}</div>
                                </div>
                                <div class="goal-percent" style="color:\${goal.color}">\${percent}%</div>
                            </div>
                            <div class="progress-bar-bg">
                                <div class="progress-bar-fill" style="width:\${percent}%;background:linear-gradient(90deg, \${goal.color}88, \${goal.color});"></div>
                            </div>
                            <div class="goal-actions" \${isFullRow ? 'style="max-width:300px;"' : ''}>
                                <button class="btn-goal btn-goal-outline" onclick="API.showNotification('Edit logic placeholder', 'info')">Edit</button>
                                <button class="btn-goal btn-goal-primary" onclick="API.showNotification('Add funds logic placeholder', 'info')">Add Funds</button>
                            </div>
                        </div>`;
                    }).join('');
                }

                function renderActivity() {
                    const container = document.getElementById('savings-activity-container');
                    if (activities.length === 0) {
                        container.innerHTML = '<div style="padding: 1rem; text-align: center; color: var(--slate-400);">No recent activity</div>';
                        return;
                    }

                    container.innerHTML = activities.map(act => `
                        <div class="activity-row">
                            <div class="activity-left">
                                <div class="activity-icon" style="background:\${act.bg};color:\${act.color};">
                                    <span class="material-symbols-outlined" style="font-size:22px">\${act.icon}</span>
                                </div>
                                <div style="display:flex;flex-direction:column;justify-content:center;">
                                    <div class="activity-title" style="color:#0f172a;">\${act.title}</div>
                                    <div class="activity-desc" style="color:#64748b;">\${act.desc}</div>
                                </div>
                            </div>
                            <div class="activity-amount">+\${formatCurrency(act.amount)}</div>
                        </div>`).join('');
                }

                // Modal Flow
                function openNewGoalModal() {
                    const modal = document.getElementById('new-goal-modal');
                    modal.style.display = 'flex';
                    // Trigger reflow for animation
                    void modal.offsetWidth;
                    modal.style.opacity = '1';
                    modal.querySelector('div').style.transform = 'scale(1)';

                    // Reset inputs
                    document.getElementById('new-goal-name').value = '';
                    document.getElementById('new-goal-amount').value = '';
                    document.getElementById('new-goal-date').value = '';
                    // If flatpickr initialized, clear it too
                    if (document.getElementById('new-goal-date')._flatpickr) {
                        document.getElementById('new-goal-date')._flatpickr.clear();
                    }

                    document.querySelectorAll('.icon-select-btn').forEach((b, i) => {
                        b.classList.toggle('selected', i === 2); // Default to home icon based on screenshot
                        if (i === 2) b.style.border = '2px solid #3b82f6';
                        else b.style.border = 'none';
                    });
                }

                function closeNewGoalModal() {
                    const modal = document.getElementById('new-goal-modal');
                    modal.style.opacity = '0';
                    modal.querySelector('div').style.transform = 'scale(0.95)';
                    setTimeout(() => {
                        modal.style.display = 'none';
                    }, 300);
                }

                function selectGoalIcon(btn) {
                    document.querySelectorAll('.icon-select-btn').forEach(b => {
                        b.classList.remove('selected');
                        b.style.border = 'none';
                    });
                    btn.classList.add('selected');
                    // Add a subtle border matching color when selected
                    const color = btn.dataset.color;
                    btn.style.border = `2px solid \${color}`;
                }

                function saveNewGoal() {
                    const name = document.getElementById('new-goal-name').value.trim();
                    const amount = parseFloat(document.getElementById('new-goal-amount').value);
                    const targetDate = document.getElementById('new-goal-date').value;
                    const selectedIconBtn = document.querySelector('.icon-select-btn.selected');

                    if (!name) { API.showNotification('Please enter a goal name.', 'warning'); return; }
                    if (isNaN(amount) || amount <= 0) { API.showNotification('Please enter a valid target amount.', 'warning'); return; }
                    if (!targetDate) { API.showNotification('Please select a target date.', 'warning'); return; }

                    const newGoal = {
                        id: Date.now(),
                        name: name,
                        targetDate: targetDate,
                        currentAmount: 0,
                        targetAmount: amount,
                        icon: selectedIconBtn.dataset.icon,
                        color: selectedIconBtn.dataset.color,
                        bg: selectedIconBtn.dataset.bg
                    };

                    goals.push(newGoal);
                    sessionStorage.setItem('nexus_savings_goals', JSON.stringify(goals));

                    // Add an activity log entry automatically
                    activities.unshift({
                        id: Date.now(),
                        title: 'Goal Created',
                        desc: name + ' • Today',
                        amount: 0,
                        icon: 'flag',
                        color: selectedIconBtn.dataset.color,
                        bg: selectedIconBtn.dataset.bg
                    });
                    if (activities.length > 5) activities.pop();
                    sessionStorage.setItem('nexus_savings_activities', JSON.stringify(activities));

                    renderGoals();
                    renderStats();
                    renderActivity();
                    closeNewGoalModal();
                }

                // Make top Create New Goal button interactive
                document.querySelector('.btn-gradient').onclick = openNewGoalModal;

                if (requireAuth('${pageContext.request.contextPath}')) {
                    initSidebar();
                    renderGoals();
                    renderStats();
                    renderActivity();
                }
            </script>
        </body>

        </html>