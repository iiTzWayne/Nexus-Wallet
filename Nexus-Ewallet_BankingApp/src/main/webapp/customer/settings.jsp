<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% request.setAttribute("currentPage", "settings" ); request.setAttribute("pageTitle", "" ); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Settings - Nexus Wallet</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
            <style>
                .app-layout {
                    font-family: 'Outfit', 'Inter', sans-serif;
                }

                .main-scroll {
                    background: linear-gradient(180deg, #f8fafc 0%, #f1f5f9 100%);
                }

                .page-title-section {
                    margin-bottom: 2rem;
                }

                .page-title-section h1 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.75rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    letter-spacing: -0.02em;
                }

                /* Layout Grid */
                .settings-layout {
                    display: flex;
                    gap: 2rem;
                    align-items: flex-start;
                }

                @media (max-width: 900px) {
                    .settings-layout {
                        flex-direction: column;
                    }

                    .settings-sidebar {
                        width: 100% !important;
                    }
                }

                /* Sidebar Tabs */
                .settings-sidebar {
                    width: 280px;
                    flex-shrink: 0;
                }

                .settings-nav {
                    display: flex;
                    flex-direction: column;
                    gap: 0.5rem;
                }

                .tab-btn {
                    display: flex;
                    align-items: center;
                    gap: 0.75rem;
                    padding: 1rem 1.25rem;
                    background: transparent;
                    border: none;
                    border-radius: 12px;
                    cursor: pointer;
                    font-family: inherit;
                    font-size: 0.9375rem;
                    font-weight: 600;
                    color: var(--slate-600);
                    text-align: left;
                    transition: all 0.2s;
                    border: 1px solid transparent;
                }

                .tab-btn:hover {
                    background: white;
                    color: var(--slate-900);
                    border-color: var(--slate-200);
                    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.02);
                }

                .tab-btn.active {
                    background: white;
                    color: var(--primary);
                    border-color: var(--slate-200);
                    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.03);
                }

                .tab-btn .icon {
                    font-size: 20px;
                    transition: color 0.2s;
                }

                .tab-btn.active .icon {
                    font-variation-settings: 'FILL' 1;
                }

                /* Content Area */
                .settings-content {
                    flex: 1;
                    min-width: 0;
                }

                .tab-panel {
                    display: none;
                    animation: fadeIn 0.3s ease;
                }

                .tab-panel.active {
                    display: block;
                }

                @keyframes fadeIn {
                    from {
                        opacity: 0;
                        transform: translateY(10px);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                .settings-card {
                    background: white;
                    border-radius: 20px;
                    border: 1px solid var(--slate-200);
                    padding: 2rem;
                    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.02);
                    margin-bottom: 1.5rem;
                }

                .settings-card-header {
                    margin-bottom: 2rem;
                    padding-bottom: 1.5rem;
                    border-bottom: 1px solid var(--slate-100);
                }

                .settings-card-title {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.25rem;
                    font-weight: 700;
                    color: var(--slate-900);
                }

                .settings-card-desc {
                    font-size: 0.875rem;
                    color: var(--slate-500);
                    margin-top: 0.25rem;
                }

                /* Profile Special Header */
                .profile-header {
                    display: flex;
                    align-items: center;
                    gap: 1.5rem;
                    margin-bottom: 2.5rem;
                }

                .profile-avatar-wrap {
                    position: relative;
                }

                .profile-avatar {
                    width: 80px;
                    height: 80px;
                    border-radius: 50%;
                    background: linear-gradient(135deg, #2563eb, #4f46e5);
                    color: white;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 2rem;
                    font-weight: 700;
                    font-family: 'Outfit', sans-serif;
                    box-shadow: 0 10px 25px rgba(37, 99, 235, 0.3);
                    border: 4px solid white;
                }

                .btn-edit-avatar {
                    position: absolute;
                    bottom: 0;
                    right: 0;
                    width: 32px;
                    height: 32px;
                    background: white;
                    border: 1px solid var(--slate-200);
                    border-radius: 50%;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    cursor: pointer;
                    color: var(--slate-700);
                    box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
                    transition: all 0.2s;
                }

                .btn-edit-avatar:hover {
                    background: var(--slate-50);
                    color: var(--primary);
                }

                /* Forms */
                .form-grid {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 1.5rem;
                }

                @media (max-width: 600px) {
                    .form-grid {
                        grid-template-columns: 1fr;
                    }
                }

                .form-group {
                    display: flex;
                    flex-direction: column;
                    gap: 0.5rem;
                }

                .form-label {
                    font-size: 0.8125rem;
                    font-weight: 600;
                    color: var(--slate-700);
                }

                .form-control {
                    height: 48px;
                    padding: 0 1rem;
                    border-radius: 12px;
                    border: 1px solid var(--slate-200);
                    background: var(--slate-50);
                    font-family: inherit;
                    font-size: 0.9375rem;
                    color: var(--slate-900);
                    transition: all 0.2s;
                    width: 100%;
                }

                .form-control:focus {
                    background: white;
                    border-color: var(--primary);
                    box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
                    outline: none;
                }

                .form-control[readonly] {
                    background: var(--slate-100);
                    color: var(--slate-500);
                    cursor: not-allowed;
                    border-color: transparent;
                }

                /* Settings Rows (Toggles/Actions) */
                .setting-row {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    gap: 1rem;
                    padding: 1.25rem 0;
                    border-bottom: 1px solid var(--slate-100);
                }

                .setting-row:last-child {
                    border-bottom: none;
                    padding-bottom: 0;
                }

                .setting-info {
                    flex: 1;
                }

                .setting-row-title {
                    font-size: 0.9375rem;
                    font-weight: 600;
                    color: var(--slate-900);
                    margin-bottom: 0.25rem;
                }

                .setting-row-desc {
                    font-size: 0.8125rem;
                    color: var(--slate-500);
                    line-height: 1.4;
                }

                .setting-icon {
                    width: 40px;
                    height: 40px;
                    border-radius: 10px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    background: var(--slate-50);
                    color: var(--slate-500);
                    flex-shrink: 0;
                }

                /* Toggle Switch */
                .toggle-switch {
                    width: 44px;
                    height: 24px;
                    border-radius: 999px;
                    background: var(--slate-200);
                    position: relative;
                    cursor: pointer;
                    transition: background 0.2s;
                    flex-shrink: 0;
                }

                .toggle-switch::after {
                    content: '';
                    position: absolute;
                    top: 2px;
                    left: 2px;
                    width: 20px;
                    height: 20px;
                    background: white;
                    border-radius: 50%;
                    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
                    transition: transform 0.2s;
                }

                .toggle-switch.active {
                    background: #10b981;
                }

                .toggle-switch.active::after {
                    transform: translateX(20px);
                }

                /* Buttons */
                .btn-action {
                    padding: 0.625rem 1.25rem;
                    border-radius: 10px;
                    font-weight: 600;
                    font-size: 0.875rem;
                    cursor: pointer;
                    transition: all 0.2s;
                    font-family: inherit;
                    border: none;
                }

                .btn-outline {
                    background: white;
                    border: 1px solid var(--slate-200);
                    color: var(--slate-700);
                }

                .btn-outline:hover {
                    background: var(--slate-50);
                    border-color: var(--slate-300);
                }

                .btn-danger {
                    background: #fee2e2;
                    color: #dc2626;
                }

                .btn-danger:hover {
                    background: #fecaca;
                }

                /* Select Group */
                .setting-select {
                    padding: 0.5rem 2rem 0.5rem 1rem;
                    border-radius: 8px;
                    border: 1px solid var(--slate-200);
                    background: var(--slate-50);
                    font-weight: 600;
                    font-size: 0.875rem;
                    color: var(--slate-900);
                    appearance: none;
                    cursor: pointer;
                    font-family: inherit;
                }

                .info-box {
                    display: flex;
                    align-items: flex-start;
                    gap: 0.75rem;
                    padding: 1rem;
                    background: #eff6ff;
                    border: 1px solid #bfdbfe;
                    border-radius: 12px;
                    margin-top: 2rem;
                }

                .info-box .icon {
                    color: #2563eb;
                }

                .info-box p {
                    font-size: 0.8125rem;
                    color: #1e3a8a;
                    margin: 0;
                    line-height: 1.5;
                }

                /* Toast Notification */
                .toast-container {
                    position: fixed;
                    bottom: 24px;
                    right: 24px;
                    z-index: 10000;
                    display: flex;
                    flex-direction: column;
                    gap: 12px;
                    pointer-events: none;
                }

                .toast {
                    background: white;
                    border-radius: 16px;
                    padding: 16px 20px;
                    display: flex;
                    align-items: center;
                    gap: 12px;
                    box-shadow:
                        0 10px 40px -10px rgba(0, 0, 0, 0.15),
                        0 0 0 1px rgba(0, 0, 0, 0.05);
                    transform: translateX(120%);
                    opacity: 0;
                    transition: all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
                    pointer-events: auto;
                    min-width: 300px;
                }

                .toast.show {
                    transform: translateX(0);
                    opacity: 1;
                }

                .toast-icon {
                    width: 32px;
                    height: 32px;
                    border-radius: 50%;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    flex-shrink: 0;
                }

                .toast.success .toast-icon {
                    background: #dcfce7;
                    color: #16a34a;
                }

                .toast.error .toast-icon {
                    background: #fee2e2;
                    color: #dc2626;
                }

                .toast-content {
                    flex: 1;
                }

                .toast-title {
                    font-weight: 700;
                    color: var(--slate-900);
                    font-size: 0.875rem;
                    margin-bottom: 2px;
                }

                .toast-message {
                    color: var(--slate-500);
                    font-size: 0.8125rem;
                }

                .toast-close {
                    background: none;
                    border: none;
                    color: var(--slate-400);
                    cursor: pointer;
                    padding: 4px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    border-radius: 6px;
                    transition: all 0.2s;
                }

                .toast-close:hover {
                    background: var(--slate-100);
                    color: var(--slate-700);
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
                                <h1>Settings</h1>
                            </div>

                            <div class="settings-layout">
                                <!-- Navigation Sidebar -->
                                <div class="settings-sidebar">
                                    <nav class="settings-nav">
                                        <button class="tab-btn active" data-target="profile">
                                            <span class="material-symbols-outlined icon">person</span> Profile
                                        </button>
                                        <button class="tab-btn" data-target="security">
                                            <span class="material-symbols-outlined icon">verified_user</span> Security
                                        </button>
                                        <button class="tab-btn" data-target="notifications">
                                            <span class="material-symbols-outlined icon">notifications</span>
                                            Notifications
                                        </button>
                                        <button class="tab-btn" data-target="preferences">
                                            <span class="material-symbols-outlined icon">tune</span> Preferences
                                        </button>
                                    </nav>
                                </div>

                                <!-- Content Panels -->
                                <div class="settings-content">

                                    <!-- Profile Tab -->
                                    <div id="panel-profile" class="tab-panel active">
                                        <div class="settings-card">
                                            <div class="profile-header">
                                                <input type="file" id="profile-pic-input" accept="image/*"
                                                    style="display:none" onchange="handleProfilePicUpload(this)">
                                                <div class="profile-avatar-wrap" style="cursor:pointer;"
                                                    onclick="document.getElementById('profile-pic-input').click()">
                                                    <div class="profile-avatar" id="settings-avatar"
                                                        style="background-size:cover;background-position:center;">U
                                                    </div>
                                                    <div class="btn-edit-avatar"><span class="material-symbols-outlined"
                                                            style="font-size:16px">photo_camera</span></div>
                                                </div>
                                                <div>
                                                    <h2 style="font-size:1.5rem;font-weight:700;color:var(--slate-900);margin-bottom:0.25rem;font-family:'Outfit'"
                                                        id="settings-display-name">Loading...</h2>
                                                    <span
                                                        style="display:inline-block;padding:0.25rem 0.75rem;background:var(--slate-100);border-radius:999px;font-size:0.75rem;font-weight:600;color:var(--slate-600)"
                                                        id="settings-role-badge">Customer Account</span>
                                                </div>
                                            </div>

                                            <div class="settings-card-header" style="margin-bottom:1.5rem">
                                                <h3 class="settings-card-title">Personal Information</h3>
                                                <p class="settings-card-desc">Review and update your personal details
                                                    and account info.</p>
                                            </div>

                                            <div class="form-grid">
                                                <div class="form-group">
                                                    <label class="form-label">Username</label>
                                                    <input type="text" id="settings-username" class="form-control"
                                                        readonly value="" />
                                                </div>
                                                <div class="form-group">
                                                    <label class="form-label">Role</label>
                                                    <input type="text" id="settings-role" class="form-control" readonly
                                                        value="" />
                                                </div>
                                                <div class="form-group">
                                                    <label class="form-label">Email Address</label>
                                                    <input type="email" id="settings-email" class="form-control"
                                                        readonly value="" />
                                                </div>
                                                <div class="form-group">
                                                    <label class="form-label">Phone Number</label>
                                                    <input type="tel" id="settings-phone" class="form-control" readonly
                                                        value="" />
                                                </div>
                                            </div>

                                            <div
                                                style="display:flex;gap:0.75rem;margin-top:2rem;justify-content:flex-end">
                                                <button id="btn-edit-profile" class="btn-action btn-outline"
                                                    onclick="toggleProfileEdit(true)">
                                                    <span class="material-symbols-outlined"
                                                        style="font-size:16px;vertical-align:middle;margin-right:4px">edit</span>
                                                    Edit Profile
                                                </button>
                                                <button id="btn-cancel-profile" class="btn-action btn-outline"
                                                    style="display:none" onclick="toggleProfileEdit(false)">
                                                    Cancel
                                                </button>
                                                <button id="btn-save-profile" class="btn-action"
                                                    style="display:none;background:var(--primary);color:white;"
                                                    onclick="handleUpdateProfile()">
                                                    <span class="material-symbols-outlined"
                                                        style="font-size:16px;vertical-align:middle;margin-right:4px">save</span>
                                                    Save Changes
                                                </button>
                                            </div>

                                            <div class="info-box">
                                                <span class="material-symbols-outlined icon">info</span>
                                                <p>Your profile information is securely linked to your registration.
                                                    Click "Edit Profile" to update your details.</p>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Security Tab -->
                                    <div id="panel-security" class="tab-panel">
                                        <div class="settings-card">
                                            <div class="settings-card-header">
                                                <h3 class="settings-card-title">Security & Passwords</h3>
                                                <p class="settings-card-desc">Manage your account security and
                                                    authentication methods.</p>
                                            </div>

                                            <div class="setting-row">
                                                <div style="display:flex; gap:1rem; align-items:center;">
                                                    <div class="setting-icon" style="background:#eff6ff;color:#2563eb;">
                                                        <span class="material-symbols-outlined">password</span>
                                                    </div>
                                                    <div class="setting-info">
                                                        <div class="setting-row-title">Password</div>
                                                        <div class="setting-row-desc">Update your password to keep your
                                                            account secure.</div>
                                                    </div>
                                                </div>
                                                <button class="btn-action btn-outline"
                                                    onclick="openChangePasswordModal()">Change</button>
                                            </div>

                                            <div class="setting-row">
                                                <div style="display:flex; gap:1rem; align-items:center;">
                                                    <div class="setting-icon" style="background:#f5f3ff;color:#8b5cf6;">
                                                        <span class="material-symbols-outlined">phonelink_lock</span>
                                                    </div>
                                                    <div class="setting-info">
                                                        <div class="setting-row-title">Two-Factor Auth (2FA)</div>
                                                        <div class="setting-row-desc">Add an extra layer of security
                                                            using an authenticator app.</div>
                                                    </div>
                                                </div>
                                                <div class="toggle-switch active"
                                                    onclick="this.classList.toggle('active')"></div>
                                            </div>

                                            <div class="setting-row">
                                                <div style="display:flex; gap:1rem; align-items:center;">
                                                    <div class="setting-icon" style="background:#fff7ed;color:#ea580c;">
                                                        <span class="material-symbols-outlined">devices</span>
                                                    </div>
                                                    <div class="setting-info">
                                                        <div class="setting-row-title">Active Devices</div>
                                                        <div class="setting-row-desc">Manage devices currently logged
                                                            into your account.</div>
                                                    </div>
                                                </div>
                                                <button class="btn-action btn-outline">Review</button>
                                            </div>

                                            <div class="setting-row"
                                                style="margin-top:2rem; border-top:2px dashed #f1f5f9; padding-top:2rem">
                                                <div class="setting-info">
                                                    <div class="setting-row-title" style="color:#dc2626">Log Out
                                                        Everywhere</div>
                                                    <div class="setting-row-desc">Instantly sign out from all devices
                                                        and sessions.</div>
                                                </div>
                                                <button class="btn-action btn-danger"
                                                    onclick="API.logout('${pageContext.request.contextPath}')">Sign Out
                                                    All</button>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Notifications Tab -->
                                    <div id="panel-notifications" class="tab-panel">
                                        <div class="settings-card">
                                            <div class="settings-card-header">
                                                <h3 class="settings-card-title">Notification Preferences</h3>
                                                <p class="settings-card-desc">Choose what we notify you about and how.
                                                </p>
                                            </div>

                                            <div class="setting-row">
                                                <div class="setting-info">
                                                    <div class="setting-row-title">Transaction Alerts</div>
                                                    <div class="setting-row-desc">Get notified for all successful and
                                                        failed transactions.</div>
                                                </div>
                                                <div class="toggle-switch active"
                                                    onclick="this.classList.toggle('active')"></div>
                                            </div>
                                            <div class="setting-row">
                                                <div class="setting-info">
                                                    <div class="setting-row-title">Bill Reminders</div>
                                                    <div class="setting-row-desc">Receive alerts 3 days before a
                                                        scheduled bill is due.</div>
                                                </div>
                                                <div class="toggle-switch active"
                                                    onclick="this.classList.toggle('active')"></div>
                                            </div>
                                            <div class="setting-row">
                                                <div class="setting-info">
                                                    <div class="setting-row-title">Weekly Digest</div>
                                                    <div class="setting-row-desc">A weekly summary email of your
                                                        spending and savings.</div>
                                                </div>
                                                <div class="toggle-switch" onclick="this.classList.toggle('active')">
                                                </div>
                                            </div>
                                            <div class="setting-row">
                                                <div class="setting-info">
                                                    <div class="setting-row-title">Promotions & Offers</div>
                                                    <div class="setting-row-desc">Updates on new features, cashback
                                                        offers, and rewards.</div>
                                                </div>
                                                <div class="toggle-switch" onclick="this.classList.toggle('active')">
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Preferences Tab -->
                                    <div id="panel-preferences" class="tab-panel">
                                        <div class="settings-card">
                                            <div class="settings-card-header">
                                                <h3 class="settings-card-title">App Preferences</h3>
                                                <p class="settings-card-desc">Customize your Nexus Wallet experience.
                                                </p>
                                            </div>

                                            <div class="setting-row">
                                                <div class="setting-info">
                                                    <div class="setting-row-title">Language</div>
                                                    <div class="setting-row-desc">Select your preferred language for the
                                                        interface.</div>
                                                </div>
                                                <select class="setting-select">
                                                    <option>English (US)</option>
                                                    <option>Bahasa Melayu</option>
                                                    <option>中文</option>
                                                </select>
                                            </div>
                                            <div class="setting-row">
                                                <div class="setting-info">
                                                    <div class="setting-row-title">Base Currency</div>
                                                    <div class="setting-row-desc">Your primary currency for displaying
                                                        balances.</div>
                                                </div>
                                                <select class="setting-select">
                                                    <option value="RM">MYR (RM)</option>
                                                    <option value="USD">USD ($)</option>
                                                    <option value="EUR">EUR (€)</option>
                                                </select>
                                            </div>
                                            <div class="setting-row">
                                                <div class="setting-info">
                                                    <div class="setting-row-title">Hide Balances Automatically</div>
                                                    <div class="setting-row-desc">Blur your balances on the dashboard
                                                        until hovered.</div>
                                                </div>
                                                <div class="toggle-switch" onclick="this.classList.toggle('active')">
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>
                    </main>
                </div>
            </div>

            <!-- Change Password Modal Overlay -->
            <div class="qa-modal-overlay" id="change-password-popup"
                onclick="if(event.target===this) closeChangePasswordModal()">
                <div class="qa-modal" style="max-height:90vh; overflow-y:auto; width:100%; max-width:450px;">
                    <div class="qa-modal-header">
                        <h2>Change Password</h2>
                        <button class="qa-close-btn" onclick="closeChangePasswordModal()">
                            <span class="material-symbols-outlined" style="font-size:20px">close</span>
                        </button>
                    </div>

                    <div style="padding-top:1rem;">
                        <!-- Step 1: New Password Form -->
                        <div id="pwd-step-1" style="display:block;">
                            <p style="color:var(--slate-500); font-size:0.9375rem; margin-bottom:1.5rem;">
                                Enter your new password below. We will send a verification code to your email to confirm
                                this change.
                            </p>
                            <form onsubmit="handleSendPasswordOTP(event)"
                                style="display:flex; flex-direction:column; gap:1.25rem;">
                                <div class="form-group">
                                    <label class="form-label">New Password</label>
                                    <div style="position:relative;">
                                        <input type="password" id="cp-new-password" class="form-control"
                                            placeholder="Enter new password" required minlength="6"
                                            style="padding-right:40px;" />
                                        <button type="button"
                                            onclick="togglePasswordVisibility('cp-new-password', this)"
                                            style="position:absolute; right:12px; top:50%; transform:translateY(-50%); background:none; border:none; color:var(--slate-400); cursor:pointer; display:flex; padding:0;">
                                            <span class="material-symbols-outlined"
                                                style="font-size:20px;">visibility_off</span>
                                        </button>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Confirm New Password</label>
                                    <div style="position:relative;">
                                        <input type="password" id="cp-confirm-password" class="form-control"
                                            placeholder="Confirm new password" required minlength="6"
                                            style="padding-right:40px;" />
                                        <button type="button"
                                            onclick="togglePasswordVisibility('cp-confirm-password', this)"
                                            style="position:absolute; right:12px; top:50%; transform:translateY(-50%); background:none; border:none; color:var(--slate-400); cursor:pointer; display:flex; padding:0;">
                                            <span class="material-symbols-outlined"
                                                style="font-size:20px;">visibility_off</span>
                                        </button>
                                    </div>
                                </div>
                                <div id="cp-error-1"
                                    style="color:#dc2626; font-size:0.8125rem; font-weight:500; display:none;"></div>
                                <button type="submit" id="cp-btn-otp"
                                    style="width:100%; padding:0.875rem; border-radius:12px; background:var(--primary); color:white; border:none; font-weight:600; font-family:inherit; font-size:1rem; cursor:pointer; margin-top:0.5rem; transition:all 0.2s;">
                                    Send Verification Code
                                </button>
                            </form>
                        </div>

                        <!-- Step 2: OTP Verification -->
                        <div id="pwd-step-2" style="display:none;">
                            <p style="color:var(--slate-500); font-size:0.9375rem; margin-bottom:1.5rem;">
                                We've sent a 6-digit verification code to <strong id="cp-email-display"
                                    style="color:var(--slate-900);">your email</strong>. Please enter it below to
                                confirm your new password.
                            </p>
                            <form onsubmit="handleChangePasswordSubmit(event)"
                                style="display:flex; flex-direction:column; gap:1.25rem;">
                                <div class="form-group">
                                    <label class="form-label">Security Code</label>
                                    <input type="text" id="cp-otp" class="form-control" placeholder="Enter 6-digit code"
                                        required maxlength="6"
                                        style="letter-spacing:2px; font-weight:600; text-align:center;" />
                                </div>
                                <div id="cp-error-2"
                                    style="color:#dc2626; font-size:0.8125rem; font-weight:500; display:none;"></div>
                                <button type="submit" id="cp-btn-submit"
                                    style="width:100%; padding:0.875rem; border-radius:12px; background:var(--primary); color:white; border:none; font-weight:600; font-family:inherit; font-size:1rem; cursor:pointer; margin-top:0.5rem; transition:all 0.2s;">
                                    Verify & Change Password
                                </button>
                                <button type="button" onclick="resetChangePasswordModal()"
                                    style="width:100%; padding:0.875rem; border-radius:12px; background:white; color:var(--slate-600); border:1px solid var(--slate-200); font-weight:600; font-family:inherit; font-size:0.9375rem; cursor:pointer; transition:all 0.2s;">
                                    Back / Cancel
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Toast Container -->
            <div class="toast-container" id="toast-container"></div>
            <script src="${pageContext.request.contextPath}/js/api.js?v=2"></script>
            <script src="${pageContext.request.contextPath}/js/app.js?v=3"></script>
            <script>
                if (requireAuth('${pageContext.request.contextPath}')) {
                    initSidebar();
                    initSettings();
                    loadProfilePicture();

                    // Tab Navigation Logic
                    const tabs = document.querySelectorAll('.tab-btn');
                    const panels = document.querySelectorAll('.tab-panel');

                    tabs.forEach(tab => {
                        tab.addEventListener('click', () => {
                            const target = tab.getAttribute('data-target');

                            // Update Active Button
                            tabs.forEach(t => t.classList.remove('active'));
                            tab.classList.add('active');

                            // Update Active Panel
                            panels.forEach(p => p.classList.remove('active'));
                            document.getElementById('panel-' + target).classList.add('active');
                        });
                    });
                }

                // Load profile picture from localStorage
                function loadProfilePicture() {
                    const savedPic = localStorage.getItem('userProfilePic');
                    const avatarEl = document.getElementById('settings-avatar');
                    if (savedPic && avatarEl) {
                        avatarEl.style.backgroundImage = 'url(' + savedPic + ')';
                        avatarEl.textContent = '';
                    }
                }

                // Toast Notification Function
                function showToast(title, message, type = 'success') {
                    const container = document.getElementById('toast-container');
                    const toast = document.createElement('div');
                    toast.className = 'toast ' + type;

                    const icon = type === 'success' ? 'check_circle' : 'error';

                    toast.innerHTML =
                        '<div class="toast-icon">' +
                        '<span class="material-symbols-outlined" style="font-size: 20px">' + icon + '</span>' +
                        '</div>' +
                        '<div class="toast-content">' +
                        '<div class="toast-title">' + title + '</div>' +
                        '<div class="toast-message">' + message + '</div>' +
                        '</div>' +
                        '<button class="toast-close" onclick="this.parentElement.remove()">' +
                        '<span class="material-symbols-outlined" style="font-size: 16px">close</span>' +
                        '</button>';

                    container.appendChild(toast);

                    // Trigger animation
                    setTimeout(() => toast.classList.add('show'), 10);

                    // Auto remove
                    setTimeout(() => {
                        toast.classList.remove('show');
                        setTimeout(() => toast.remove(), 400);
                    }, 4000);
                }

                // Handle profile picture upload
                async function handleProfilePicUpload(input) {
                    const file = input.files[0];
                    if (!file) return;

                    try {
                        const reader = new FileReader();
                        reader.onload = function (e) {
                            const avatarEl = document.getElementById('settings-avatar');
                            avatarEl.style.backgroundImage = 'url(' + e.target.result + ')';
                            avatarEl.textContent = '';
                            localStorage.setItem('userProfilePic', e.target.result);
                            showToast('Success', 'Profile picture updated successfully', 'success');
                        };
                        reader.readAsDataURL(file);
                    } catch (error) {
                        showToast('Error', 'Failed to update profile picture', 'error');
                    }
                }

                // Change Password Logic
                let tempNewPassword = '';
                let currentUserEmail = '';

                function togglePasswordVisibility(inputId, btn) {
                    const input = document.getElementById(inputId);
                    const icon = btn.querySelector('.material-symbols-outlined');
                    if (input.type === 'password') {
                        input.type = 'text';
                        icon.textContent = 'visibility';
                    } else {
                        input.type = 'password';
                        icon.textContent = 'visibility_off';
                    }
                }

                function openChangePasswordModal() {
                    const user = API.getUserInfo();
                    if (!user || !user.email) {
                        API.showNotification('Unable to fetch user email. Please try logging in again.', 'error');
                        return;
                    }
                    currentUserEmail = user.email;
                    document.getElementById('cp-email-display').textContent = currentUserEmail;
                    resetChangePasswordModal();
                    document.getElementById('change-password-popup').classList.add('active');
                }

                function closeChangePasswordModal() {
                    document.getElementById('change-password-popup').classList.remove('active');
                    setTimeout(resetChangePasswordModal, 300); // Allow animation to finish
                }

                function resetChangePasswordModal() {
                    document.getElementById('pwd-step-1').style.display = 'block';
                    document.getElementById('pwd-step-2').style.display = 'none';
                    document.getElementById('cp-new-password').value = '';
                    document.getElementById('cp-confirm-password').value = '';
                    document.getElementById('cp-otp').value = '';
                    document.getElementById('cp-error-1').style.display = 'none';
                    document.getElementById('cp-error-2').style.display = 'none';
                    tempNewPassword = '';
                }

                async function handleSendPasswordOTP(e) {
                    e.preventDefault();
                    document.getElementById('cp-error-1').style.display = 'none';
                    const newPw = document.getElementById('cp-new-password').value;
                    const confirmPw = document.getElementById('cp-confirm-password').value;

                    if (newPw !== confirmPw) {
                        const errEl = document.getElementById('cp-error-1');
                        errEl.textContent = 'Passwords do not match.';
                        errEl.style.display = 'block';
                        return;
                    }

                    const btn = document.getElementById('cp-btn-otp');
                    const originalText = btn.textContent;
                    btn.disabled = true;
                    btn.textContent = 'Sending...';

                    try {
                        // Request backend to send OTP
                        await API.sendOTP(currentUserEmail, "PasswordReset");
                        tempNewPassword = newPw;
                        document.getElementById('pwd-step-1').style.display = 'none';
                        document.getElementById('pwd-step-2').style.display = 'block';
                        API.showNotification('Verification code sent to ' + currentUserEmail, 'success');
                    } catch (err) {
                        const errEl = document.getElementById('cp-error-1');
                        errEl.textContent = err.message || 'Failed to send verification code.';
                        errEl.style.display = 'block';
                    } finally {
                        btn.disabled = false;
                        btn.textContent = originalText;
                    }
                }

                async function handleChangePasswordSubmit(e) {
                    e.preventDefault();
                    document.getElementById('cp-error-2').style.display = 'none';
                    const otp = document.getElementById('cp-otp').value.trim();

                    if (!otp || otp.length !== 6) {
                        const errEl = document.getElementById('cp-error-2');
                        errEl.textContent = 'Please enter a valid 6-digit code.';
                        errEl.style.display = 'block';
                        return;
                    }

                    const btn = document.getElementById('cp-btn-submit');
                    const originalText = btn.textContent;
                    btn.disabled = true;
                    btn.textContent = 'Verifying...';

                    try {
                        await API.resetPassword(currentUserEmail, otp, tempNewPassword);
                        closeChangePasswordModal();
                        API.showNotification('Password changed successfully!', 'success');
                    } catch (err) {
                        const errEl = document.getElementById('cp-error-2');
                        errEl.textContent = err.message || 'Verification failed. Please check the code.';
                        errEl.style.display = 'block';
                    } finally {
                        btn.disabled = false;
                        btn.textContent = originalText;
                    }
                }

            </script>
        </body>

        </html>