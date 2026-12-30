<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% request.setAttribute("currentPage", "settings" ); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Settings - Merchant - Nexus Wallet</title>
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
                /* ===== Merchant Settings Premium Overrides ===== */
                .app-layout {
                    font-family: 'Outfit', 'Inter', sans-serif;
                }

                .main-scroll {
                    background: linear-gradient(180deg, #f8fafc 0%, #f1f5f9 100%);
                }

                .dash-welcome {
                    margin-bottom: 2rem;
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

                .dash-grid {
                    display: grid;
                    grid-template-columns: 300px 1fr;
                    gap: 1.5rem;
                    align-items: start;
                }

                .dash-card {
                    background: white;
                    border-radius: 16px;
                    border: 1px solid var(--slate-200);
                    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.03);
                    overflow: hidden;
                }

                /* Profile Sidebar */
                .profile-sidebar {
                    padding: 2rem;
                    text-align: center;
                }

                .profile-avatar {
                    width: 100px;
                    height: 100px;
                    border-radius: 50%;
                    background: linear-gradient(135deg, #10b981, #059669);
                    color: white;
                    font-family: 'Outfit', sans-serif;
                    font-size: 2.5rem;
                    font-weight: 700;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    margin: 0 auto 1.5rem auto;
                    box-shadow: 0 10px 20px rgba(16, 185, 129, 0.2);
                    position: relative;
                }

                .profile-avatar-edit {
                    position: absolute;
                    bottom: 0;
                    right: 0;
                    width: 32px;
                    height: 32px;
                    border-radius: 50%;
                    background: white;
                    border: 2px solid #f8fafc;
                    color: var(--slate-700);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    cursor: pointer;
                    box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
                }

                .profile-name {
                    font-size: 1.25rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    margin: 0 0 0.25rem 0;
                }

                .profile-email {
                    font-size: 0.875rem;
                    color: var(--slate-500);
                    margin: 0 0 1rem 0;
                }

                .profile-badge {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.25rem;
                    background: #ecfdf5;
                    color: #10b981;
                    padding: 0.375rem 0.75rem;
                    border-radius: 999px;
                    font-size: 0.75rem;
                    font-weight: 700;
                    text-transform: uppercase;
                    letter-spacing: 0.05em;
                }

                /* Settings Nav */
                .settings-nav {
                    margin-top: 1.5rem;
                    padding-top: 1.5rem;
                    border-top: 1px solid var(--slate-100);
                }

                .settings-nav-item {
                    display: flex;
                    align-items: center;
                    gap: 0.75rem;
                    padding: 0.875rem 1rem;
                    color: var(--slate-600);
                    font-size: 0.9375rem;
                    font-weight: 600;
                    border-radius: 10px;
                    cursor: pointer;
                    transition: all 0.2s;
                    margin-bottom: 0.25rem;
                }

                .settings-nav-item:hover {
                    background: #f8fafc;
                    color: var(--slate-900);
                }

                .settings-nav-item.active {
                    background: #ecfdf5;
                    color: #10b981;
                }

                /* Main Content Area */
                .settings-header {
                    padding: 1.5rem 2rem;
                    border-bottom: 1px solid var(--slate-100);
                    display: flex;
                    align-items: center;
                    gap: 0.75rem;
                }

                .settings-header h2 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.25rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    margin: 0;
                }

                .settings-body {
                    padding: 2rem;
                }

                /* Forms */
                .form-grid {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 1.5rem;
                    margin-bottom: 1.5rem;
                }

                .form-group-full {
                    grid-column: span 2;
                }

                .form-label {
                    display: block;
                    font-size: 0.875rem;
                    font-weight: 600;
                    color: var(--slate-700);
                    margin-bottom: 0.5rem;
                }

                .form-control {
                    width: 100%;
                    padding: 0.875rem 1.25rem;
                    border: 1px solid #e2e8f0;
                    border-radius: 12px;
                    font-family: 'Outfit', sans-serif;
                    font-size: 0.9375rem;
                    font-weight: 500;
                    background: #f8fafc;
                    color: var(--slate-900);
                    transition: all 0.2s ease;
                }

                .form-control:focus {
                    outline: none;
                    border-color: #10b981;
                    background: white;
                    box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.1);
                }

                .form-control:read-only {
                    background: var(--slate-50);
                    color: var(--slate-500);
                    cursor: not-allowed;
                }

                .btn {
                    font-family: inherit;
                    font-size: 0.9375rem;
                    font-weight: 600;
                    display: inline-flex;
                    align-items: center;
                    justify-content: center;
                    gap: 0.5rem;
                    cursor: pointer;
                    transition: all 0.2s;
                    border-radius: 10px;
                    border: none;
                    padding: 0.875rem 1.5rem;
                }

                .btn-primary {
                    background: linear-gradient(135deg, #10b981, #059669);
                    color: white;
                    box-shadow: 0 4px 12px rgba(16, 185, 129, 0.2);
                }

                .btn-primary:hover {
                    transform: translateY(-1px);
                    box-shadow: 0 6px 16px rgba(16, 185, 129, 0.3);
                }

                .settings-footer {
                    padding: 1.5rem 2rem;
                    background: #f8fafc;
                    border-top: 1px solid var(--slate-100);
                    display: flex;
                    justify-content: flex-end;
                }

                /* New Profile Special Header styling to mimic Customer Settings */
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
                    width: 90px;
                    height: 90px;
                    border-radius: 50%;
                    background: linear-gradient(135deg, #10b981, #059669);
                    color: white;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 2.5rem;
                    font-weight: 800;
                    font-family: 'Outfit', sans-serif;
                    box-shadow: 0 12px 24px rgba(16, 185, 129, 0.25);
                    border: 4px solid white;
                    transition: transform 0.2s ease;
                }

                .profile-avatar-wrap:hover .profile-avatar {
                    transform: scale(1.02);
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
                    color: #10b981;
                }

                /* Layout Grid from Customer */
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
                    color: #10b981;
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
                    border: 1px solid rgba(0, 0, 0, 0.04);
                    padding: 2.5rem;
                    box-shadow: 0 10px 30px -5px rgba(0, 0, 0, 0.03), 0 4px 10px -2px rgba(0, 0, 0, 0.02);
                    margin-bottom: 2rem;
                    transition: transform 0.2s, box-shadow 0.2s;
                }

                .settings-card:hover {
                    box-shadow: 0 14px 40px -8px rgba(0, 0, 0, 0.05), 0 6px 12px -2px rgba(0, 0, 0, 0.03);
                }

                .settings-card-header {
                    margin-bottom: 2.5rem;
                    padding-bottom: 1.5rem;
                    border-bottom: 1px solid #f1f5f9;
                }

                .settings-card-title {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.35rem;
                    font-weight: 700;
                    color: var(--slate-900);
                }

                .settings-card-desc {
                    font-size: 0.9375rem;
                    color: var(--slate-500);
                    margin-top: 0.35rem;
                }

                .info-box {
                    display: flex;
                    align-items: flex-start;
                    gap: 0.75rem;
                    padding: 1rem;
                    background: #f0fdf4;
                    border: 1px solid #bbf7d0;
                    border-radius: 12px;
                    margin-top: 2rem;
                }

                .info-box .icon {
                    color: #16a34a;
                }

                .info-box p {
                    font-size: 0.8125rem;
                    color: #166534;
                    margin: 0;
                    line-height: 1.5;
                }



                /* Read-only Data Block */
                .data-block {
                    padding: 1rem;
                    background: #f8fafc;
                    border-radius: 8px;
                    border: 1px dashed var(--slate-200);
                }

                .data-label {
                    font-size: 0.75rem;
                    font-weight: 700;
                    color: var(--slate-500);
                    text-transform: uppercase;
                    margin-bottom: 0.25rem;
                }

                .data-value {
                    font-size: 0.9375rem;
                    font-weight: 600;
                    color: var(--slate-900);
                }

                @media (max-width: 1024px) {
                    .dash-grid {
                        grid-template-columns: 1fr;
                    }

                    .form-grid {
                        grid-template-columns: 1fr;
                    }

                    .form-group-full {
                        grid-column: span 1;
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
                        <div class="container-xl">

                            <div class="dash-welcome">
                                <h1>Business Profile 🏢</h1>
                                <p>Manage your merchant account settings, business credentials, and preferences.</p>
                            </div>

                            <div class="settings-layout">

                                <!-- Navigation Sidebar -->
                                <div class="settings-sidebar">
                                    <nav class="settings-nav">
                                        <button class="tab-btn active" data-target="profile">
                                            <span class="material-symbols-outlined icon">storefront</span> Business Info
                                        </button>
                                        <button class="tab-btn" data-target="security">
                                            <span class="material-symbols-outlined icon">security</span> Security
                                        </button>
                                    </nav>
                                </div>

                                <!-- Content Panels -->
                                <div class="settings-content">
                                    <div id="panel-profile" class="tab-panel active">
                                        <div class="settings-card">
                                            <div class="profile-header">
                                                <input type="file" id="profile-pic-input" accept="image/*"
                                                    style="display:none" onchange="handleProfilePicUpload(this)">
                                                <div class="profile-avatar-wrap" style="cursor:pointer;"
                                                    onclick="document.getElementById('profile-pic-input').click()">
                                                    <div class="profile-avatar" id="settings-avatar"
                                                        style="background-size:cover;background-position:center;">M
                                                    </div>
                                                    <div class="btn-edit-avatar"><span class="material-symbols-outlined"
                                                            style="font-size:16px">photo_camera</span></div>
                                                </div>
                                                <div>
                                                    <h2 style="font-size:1.5rem;font-weight:700;color:var(--slate-900);margin-bottom:0.25rem;font-family:'Outfit'"
                                                        id="settings-name">My Business</h2>
                                                    <span
                                                        style="display:inline-block;padding:0.25rem 0.75rem;background:#ecfdf5;border-radius:999px;font-size:0.75rem;font-weight:700;color:#10b981;text-transform:uppercase;letter-spacing:0.05em"
                                                        class="profile-badge">
                                                        <span class="material-symbols-outlined"
                                                            style="font-size:14px;vertical-align:middle;margin-right:4px;">verified</span>
                                                        Verified Merchant
                                                    </span>
                                                </div>
                                            </div>

                                            <div class="settings-card-header" style="margin-bottom:1.5rem">
                                                <h3 class="settings-card-title">Business Information</h3>
                                                <p class="settings-card-desc">Review and update your merchant profile
                                                    details.</p>
                                            </div>

                                            <form id="businessProfileForm"
                                                onsubmit="event.preventDefault(); saveProfileSettings();">
                                                <h4
                                                    style="font-size:1rem;font-weight:700;color:var(--slate-900);margin:0 0 1.25rem 0;border-bottom:2px solid #f1f5f9;padding-bottom:0.5rem">
                                                    Public Details</h4>

                                                <div class="form-grid">
                                                    <div>
                                                        <label class="form-label">Business Name</label>
                                                        <input type="text" id="settings-business-name"
                                                            class="form-control" value="My Business" readonly required>
                                                    </div>
                                                    <div>
                                                        <label class="form-label">Phone Number</label>
                                                        <input type="text" id="settings-phone" class="form-control"
                                                            placeholder="+60 1x-xxxxxxx" readonly>
                                                    </div>
                                                    <div class="form-group-full">
                                                        <label class="form-label">Business Address</label>
                                                        <input type="text" id="settings-address" class="form-control"
                                                            placeholder="123 Main St, City, Country" readonly>
                                                    </div>
                                                </div>

                                                <h4
                                                    style="font-size:1rem;font-weight:700;color:var(--slate-900);margin:2rem 0 1.25rem 0;border-bottom:2px solid #f1f5f9;padding-bottom:0.5rem">
                                                    Registration Credentials</h4>

                                                <div class="form-grid">
                                                    <div>
                                                        <div class="data-block">
                                                            <div class="data-label">Registration Number (SSM)</div>
                                                            <div class="data-value" id="settings-registration-number">
                                                                ROB/ROC 2024XXXX</div>
                                                        </div>
                                                    </div>
                                                    <div>
                                                        <div class="data-block">
                                                            <div class="data-label">Merchant Category Code (MCC)</div>
                                                            <div class="data-value" id="settings-mcc">5411 - Retail
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div
                                                    style="display:flex;gap:0.75rem;margin-top:2rem;justify-content:flex-end">
                                                    <button type="button" id="btn-edit-profile" class="btn btn-outline"
                                                        style="border:1px solid var(--slate-200);background:white;color:var(--slate-700);"
                                                        onclick="toggleProfileEdit(true)">
                                                        <span class="material-symbols-outlined"
                                                            style="font-size:16px;vertical-align:middle;margin-right:4px">edit</span>
                                                        Edit Profile
                                                    </button>
                                                    <button type="button" id="btn-cancel-profile"
                                                        class="btn btn-outline"
                                                        style="display:none;border:1px solid var(--slate-200);background:white;color:var(--slate-700);"
                                                        onclick="toggleProfileEdit(false)">
                                                        Cancel
                                                    </button>
                                                    <button type="button" id="btn-save-profile" class="btn btn-primary"
                                                        style="display:none;" onclick="saveProfileSettings()">
                                                        <span class="material-symbols-outlined"
                                                            style="font-size:16px;vertical-align:middle;margin-right:4px">save</span>
                                                        Save Changes
                                                    </button>
                                                </div>

                                                <div class="info-box">
                                                    <span class="material-symbols-outlined icon">info</span>
                                                    <p>Contact Nexus Support to update registered credentials (SSM and
                                                        MCC).</p>
                                                </div>
                                            </form>
                                        </div>
                                    </div>

                                    <!-- Security Tab (Empty for now) -->
                                    <div id="panel-security" class="tab-panel">
                                        <div class="settings-card">
                                            <div class="settings-card-header">
                                                <h3 class="settings-card-title">Security & Passwords</h3>
                                                <p class="settings-card-desc">Manage your account security and
                                                    authentication methods.</p>
                                            </div>
                                            <p style="color:var(--slate-500);font-size:0.9375rem">Security settings are
                                                managed centrally via the customer portal.</p>
                                        </div>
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
                // Track selected profile image data URI
                let currentProfileImage = null;

                document.addEventListener('DOMContentLoaded', () => {
                    if (!requireAuth('${pageContext.request.contextPath}')) return;
                    initSidebar();

                    const user = API.getUserInfo();
                    if (user && user.role !== 'Merchant') {
                        window.location.href = '${pageContext.request.contextPath}/customer/dashboard';
                        return;
                    }

                    // Tab switching logic
                    const tabs = document.querySelectorAll('.tab-btn');
                    const panels = document.querySelectorAll('.tab-panel');

                    tabs.forEach(tab => {
                        tab.addEventListener('click', () => {
                            tabs.forEach(t => t.classList.remove('active'));
                            panels.forEach(p => p.classList.remove('active'));
                            tab.classList.add('active');
                            const target = tab.getAttribute('data-target');
                            document.getElementById('panel-' + target).classList.add('active');
                        });
                    });

                    overrideProfileLoader();
                    MerchantAPI.loadProfile();
                });

                function toggleProfileEdit(isEditing) {
                    const inputs = ['settings-business-name', 'settings-phone', 'settings-address'];
                    inputs.forEach(id => {
                        const el = document.getElementById(id);
                        if (el) {
                            if (isEditing) {
                                el.removeAttribute('readonly');
                            } else {
                                el.setAttribute('readonly', 'readonly');
                            }
                        }
                    });

                    document.getElementById('btn-edit-profile').style.display = isEditing ? 'none' : 'block';
                    document.getElementById('btn-cancel-profile').style.display = isEditing ? 'block' : 'none';
                    document.getElementById('btn-save-profile').style.display = isEditing ? 'block' : 'none';

                    if (!isEditing) {
                        MerchantAPI.loadProfile();
                        currentProfileImage = null; // Reset any un-saved image
                    }
                }

                function handleProfilePicUpload(input) {
                    if (input.files && input.files[0]) {
                        const file = input.files[0];
                        if (file.size > 5 * 1024 * 1024) {
                            API.showNotification('Image must be less than 5MB', 'error');
                            return;
                        }

                        const reader = new FileReader();
                        reader.onload = function (e) {
                            currentProfileImage = e.target.result;
                            const avatar = document.getElementById('settings-avatar');
                            avatar.textContent = '';
                            avatar.style.background = `url(${currentProfileImage}) center / cover no-repeat`;

                            // automatically go into edit mode
                            toggleProfileEdit(true);
                        }
                        reader.readAsDataURL(file);
                    }
                }

                // Helper: validate that a profileImageUrl is actually an image
                function isValidProfileImage(url) {
                    if (!url || typeof url !== 'string') return false;
                    url = url.trim();
                    if (url.length < 10) return false;
                    // Must be a data URI or http(s) URL
                    return url.startsWith('data:image/') || url.startsWith('http://') || url.startsWith('https://');
                }

                function overrideProfileLoader() {
                    MerchantAPI.loadProfile = async function () {
                        try {
                            MerchantAPI.loadSidebarProfile();

                            const profile = await API.get(MerchantAPI.endpoints.profile);
                            const user = API.getUserInfo() || {};

                            const name = profile.businessName || user.username || 'My Business';
                            const initial = name.charAt(0).toUpperCase();

                            const avatar = document.getElementById('settings-avatar');
                            if (isValidProfileImage(profile.profileImageUrl)) {
                                avatar.textContent = '';
                                avatar.style.background = `url(${profile.profileImageUrl}) center / cover no-repeat`;
                            } else {
                                avatar.textContent = initial;
                                avatar.style.background = 'linear-gradient(135deg, #10b981, #059669)';
                            }

                            document.getElementById('settings-name').textContent = name;

                            document.getElementById('settings-business-name').value = name;
                            document.getElementById('settings-phone').value = profile.businessPhone || user.phoneNumber || '';
                            document.getElementById('settings-address').value = profile.businessAddress || '';

                            document.getElementById('settings-registration-number').textContent = profile.registrationNumber || 'Pending Verification';
                            document.getElementById('settings-mcc').textContent = profile.merchantCategoryCode || 'General';

                        } catch (error) {
                            console.error('Failed to load profile details:', error);
                            API.showNotification('Failed to load profile details', 'error');
                        }
                    };
                }

                async function saveProfileSettings() {
                    const btn = document.getElementById('btn-save-profile');
                    const origHTML = btn.innerHTML;

                    btn.innerHTML = '<span class="material-symbols-outlined" style="animation: spin 1s linear infinite">sync</span> Saving...';
                    btn.disabled = true;

                    try {
                        const payload = {
                            businessName: document.getElementById('settings-business-name').value,
                            businessPhone: document.getElementById('settings-phone').value,
                            businessAddress: document.getElementById('settings-address').value,
                            profileImageUrl: currentProfileImage
                        };

                        // Ensure we send original image if it hasn't changed
                        if (!payload.profileImageUrl) {
                            const avatar = document.getElementById('settings-avatar');
                            const bg = avatar.style.background || '';
                            // Extract URL from background shorthand like: url(data:image/...) center / cover no-repeat
                            const urlMatch = bg.match(/url\(['"]?([^'"\)]+)['"]?\)/);
                            if (urlMatch && isValidProfileImage(urlMatch[1])) {
                                payload.profileImageUrl = urlMatch[1];
                            }
                        }

                        await API.put(MerchantAPI.endpoints.profile, payload);

                        btn.innerHTML = '<span class="material-symbols-outlined">check_circle</span> Saved';
                        btn.style.background = '#059669';

                        API.showNotification('Profile updated successfully', 'success');

                        // Update sidebar immediately
                        MerchantAPI.loadSidebarProfile();
                        toggleProfileEdit(false);

                    } catch (error) {
                        console.error('Failed to update profile:', error);
                        API.showNotification(error.message || 'Failed to update profile', 'error');
                    } finally {
                        setTimeout(() => {
                            btn.innerHTML = origHTML;
                            btn.disabled = false;
                            btn.style.background = '';
                        }, 2000);
                    }
                }
            </script>
        </body>

        </html>