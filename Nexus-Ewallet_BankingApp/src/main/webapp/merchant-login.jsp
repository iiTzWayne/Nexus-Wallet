<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Merchant Login - Nexus Wallet</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
        <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <style>
            :root {
                /* Merchant specific green/teal theme */
                --brand-primary: #10b981;
                /* Emerald */
                --brand-secondary: #0f766e;
                /* Teal */
                --brand-dark: #0f172a;
            }

            body {
                margin: 0;
                font-family: 'Outfit', sans-serif;
                background-color: #020617;
                background-image:
                    radial-gradient(circle at 15% 50%, rgba(16, 185, 129, 0.15) 0%, transparent 50%),
                    radial-gradient(circle at 85% 30%, rgba(15, 118, 110, 0.15) 0%, transparent 50%);
                display: flex;
                align-items: center;
                justify-content: center;
                min-height: 100vh;
                color: var(--brand-dark);
                overflow-x: hidden;
            }

            .login-container {
                width: 100%;
                max-width: 1100px;
                padding: 2rem;
                display: flex;
                justify-content: center;
                position: relative;
                z-index: 10;
            }

            /* Main Card */
            .login-card {
                display: flex;
                width: 100%;
                background: rgba(255, 255, 255, 0.98);
                border-radius: 24px;
                box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25), 0 0 0 1px rgba(255, 255, 255, 0.1);
                overflow: hidden;
                animation: slideUpFade 0.7s cubic-bezier(0.16, 1, 0.3, 1);
            }

            @keyframes slideUpFade {
                from {
                    opacity: 0;
                    transform: translateY(40px) scale(0.98);
                }

                to {
                    opacity: 1;
                    transform: translateY(0) scale(1);
                }
            }

            /* Left Side (Form) */
            .login-left {
                flex: 1;
                padding: 4rem;
                display: flex;
                flex-direction: column;
                justify-content: center;
                max-width: 500px;
                margin: 0 auto;
            }

            .login-logo {
                display: flex;
                align-items: center;
                gap: 1rem;
                margin-bottom: 2.5rem;
            }

            .login-logo-icon {
                height: 56px;
                width: 56px;
                border-radius: 16px;
                overflow: hidden;
                flex-shrink: 0;
                background: var(--brand-primary);
                display: flex;
                align-items: center;
                justify-content: center;
                color: white;
                font-size: 24px;
                font-weight: bold;
            }

            .login-logo-icon img {
                width: 100%;
                height: 100%;
                object-fit: contain;
            }

            .login-logo-text h1 {
                margin: 0;
                font-size: 1.5rem;
                font-weight: 700;
                letter-spacing: -0.02em;
            }

            .login-logo-text p {
                margin: 0;
                font-size: 0.875rem;
                color: #64748b;
                font-weight: 500;
            }

            .welcome-title {
                margin: 0 0 0.5rem 0;
                font-size: 2.25rem;
                font-weight: 700;
                letter-spacing: -0.03em;
            }

            .welcome-subtitle {
                margin: 0 0 2.5rem 0;
                color: #64748b;
                font-size: 1rem;
            }

            /* Modern Inputs */
            .form-group {
                margin-bottom: 1.5rem;
            }

            .form-label {
                display: flex;
                justify-content: space-between;
                font-size: 0.875rem;
                font-weight: 600;
                color: #334155;
                margin-bottom: 0.5rem;
            }

            .input-wrapper {
                position: relative;
            }

            .input-wrapper .material-symbols-outlined.prefix {
                position: absolute;
                left: 1.25rem;
                top: 50%;
                transform: translateY(-50%);
                color: #94a3b8;
                transition: color 0.3s ease;
            }

            .input-field {
                width: 100%;
                height: 54px;
                background: #f8fafc;
                border: 1px solid #e2e8f0;
                border-radius: 14px;
                padding: 0 1.25rem 0 3.25rem;
                font-size: 1rem;
                font-family: inherit;
                color: var(--brand-dark);
                transition: all 0.3s ease;
            }

            .input-field:focus {
                background: #ffffff;
                border-color: var(--brand-primary);
                box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.1);
                outline: none;
            }

            .input-wrapper:focus-within .prefix {
                color: var(--brand-primary);
            }

            .password-toggle {
                position: absolute;
                right: 1.25rem;
                top: 50%;
                transform: translateY(-50%);
                background: none;
                border: none;
                color: #94a3b8;
                cursor: pointer;
                padding: 0;
            }

            .password-toggle:hover {
                color: #475569;
            }

            /* Primary Button */
            .btn-submit {
                width: 100%;
                height: 54px;
                background: linear-gradient(135deg, var(--brand-primary), var(--brand-secondary));
                color: white;
                border: none;
                border-radius: 14px;
                font-size: 1.0625rem;
                font-weight: 600;
                cursor: pointer;
                font-family: inherit;
                box-shadow: 0 4px 14px 0 rgba(16, 185, 129, 0.39);
                transition: transform 0.2s ease, box-shadow 0.2s ease;
                display: flex;
                align-items: center;
                justify-content: center;
                margin-top: 1rem;
            }

            .btn-submit:hover {
                transform: translateY(-2px);
                box-shadow: 0 6px 20px rgba(16, 185, 129, 0.23);
            }

            .btn-submit:active {
                transform: translateY(0);
            }

            .divider {
                display: flex;
                align-items: center;
                text-align: center;
                margin: 2rem 0;
                color: #cbd5e1;
                font-size: 0.875rem;
            }

            .divider::before,
            .divider::after {
                content: '';
                flex: 1;
                border-bottom: 1px solid #e2e8f0;
            }

            .divider span {
                padding: 0 1rem;
            }

            /* Right Side (Visuals) */
            .login-right {
                flex: 1;
                background: linear-gradient(135deg, var(--brand-primary), var(--brand-secondary));
                padding: 4rem;
                color: white;
                display: flex;
                flex-direction: column;
                justify-content: center;
                position: relative;
                overflow: hidden;
            }

            .login-right::before {
                content: '';
                position: absolute;
                top: -20%;
                right: -20%;
                width: 70%;
                height: 70%;
                background: radial-gradient(circle, rgba(255, 255, 255, 0.1) 0%, transparent 60%);
                border-radius: 50%;
            }

            .feature-glass-card {
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(12px);
                -webkit-backdrop-filter: blur(12px);
                border: 1px solid rgba(255, 255, 255, 0.2);
                border-radius: 20px;
                padding: 2rem;
                margin-bottom: 1.5rem;
                transform: translateX(20px);
                opacity: 0;
                animation: slideInRight 0.6s cubic-bezier(0.16, 1, 0.3, 1) forwards;
            }

            .card-1 {
                animation-delay: 0.2s;
            }

            .card-2 {
                animation-delay: 0.4s;
            }

            @keyframes slideInRight {
                from {
                    opacity: 0;
                    transform: translateX(40px);
                }

                to {
                    opacity: 1;
                    transform: translateX(0);
                }
            }

            .feature-glass-card h3 {
                margin: 0 0 0.5rem 0;
                font-size: 1.25rem;
                font-weight: 600;
                display: flex;
                align-items: center;
                gap: 0.75rem;
            }

            .feature-glass-card p {
                margin: 0;
                font-size: 0.9375rem;
                color: rgba(255, 255, 255, 0.9);
                line-height: 1.5;
            }

            /* Alerts */
            .alert {
                padding: 1rem;
                border-radius: 12px;
                font-size: 0.875rem;
                margin-bottom: 1.5rem;
                display: none;
                font-weight: 500;
            }

            .alert.error {
                background: #fef2f2;
                border: 1px solid #fecaca;
                color: #dc2626;
                display: none;
            }

            .alert.success {
                background: #f0fdf4;
                border: 1px solid #bbf7d0;
                color: #16a34a;
                display: none;
            }

            /* Background floating elements */
            .bg-shape {
                position: absolute;
                border-radius: 50%;
                filter: blur(60px);
                z-index: 1;
                opacity: 0.6;
                animation: float 10s infinite ease-in-out alternate;
            }

            .shape-1 {
                background: var(--brand-primary);
                width: 400px;
                height: 400px;
                top: -100px;
                left: -100px;
                animation-duration: 12s;
            }

            .shape-2 {
                background: var(--brand-secondary);
                width: 500px;
                height: 500px;
                bottom: -150px;
                right: -100px;
                animation-duration: 15s;
            }

            @keyframes float {
                0% {
                    transform: translate(0, 0) scale(1);
                }

                100% {
                    transform: translate(30px, 50px) scale(1.1);
                }
            }

            @media(max-width: 900px) {
                .login-right {
                    display: none;
                }

                .login-left {
                    padding: 3rem 2rem;
                }

                .login-card {
                    max-width: 480px;
                }
            }
        </style>
    </head>

    <body>
        <div class="bg-shape shape-1"></div>
        <div class="bg-shape shape-2"></div>

        <div class="login-container">
            <div class="login-card">

                <!-- Left Side: Login Form -->
                <div class="login-left">
                    <div class="login-logo">
                        <div class="login-logo-icon">
                            <img src="${pageContext.request.contextPath}/images/nexus-logo.png" alt="Nexus Logo" />
                        </div>
                        <div class="login-logo-text">
                            <h1>Nexus Wallet</h1>
                            <p>Merchant Portal</p>
                        </div>
                    </div>

                    <h2 class="welcome-title">Grow your business</h2>
                    <p class="welcome-subtitle">Sign in to your merchant account to continue.</p>

                    <div id="alert-error" class="alert error"></div>
                    <div id="alert-success" class="alert success"></div>

                    <form id="login-form" onsubmit="return handleMerchantLogin(event)">
                        <div class="form-group">
                            <label class="form-label">Email or Username</label>
                            <div class="input-wrapper">
                                <span class="material-symbols-outlined prefix">mail</span>
                                <input type="text" id="login-email" class="input-field"
                                    placeholder="Enter your registered email" required autocomplete="username" />
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">
                                Password
                                <a href="${pageContext.request.contextPath}/merchant-forgot-password.jsp"
                                    class="text-xs" style="color:var(--brand-primary); text-decoration:none;">Forgot
                                    password?</a>
                            </label>
                            <div class="input-wrapper">
                                <span class="material-symbols-outlined prefix">lock</span>
                                <input type="password" id="login-password" class="input-field"
                                    placeholder="Enter your password" required autocomplete="current-password" />
                                <button type="button" class="password-toggle"
                                    onclick="togglePassword('login-password', this)">
                                    <span class="material-symbols-outlined" style="font-size:20px">visibility_off</span>
                                </button>
                            </div>
                        </div>

                        <button type="submit" id="login-btn" class="btn-submit">
                            <span id="login-text">Sign In</span>
                            <span id="login-spinner" style="display:none">
                                <span class="material-symbols-outlined"
                                    style="animation: spin 1s linear infinite; margin-right: 8px; font-size: 18px;">autorenew</span>
                                Signing in...
                            </span>
                        </button>
                    </form>

                    <div class="divider"><span>or</span></div>

                    <p style="text-align: center; font-size: 0.9375rem; color: #64748b; margin: 0;">
                        New to Nexus Wallet?
                        <a href="${pageContext.request.contextPath}/merchant-register.jsp"
                            style="color: var(--brand-primary); font-weight: 600; text-decoration: none;">Register your
                            business</a>
                    </p>
                </div>

                <!-- Right Side: Visuals & Features -->
                <div class="login-right">
                    <h2 style="font-size: 2.5rem; font-weight: 700; margin: 0 0 1rem 0; line-height: 1.1;">
                        Empowering<br>your enterprise.</h2>
                    <p style="font-size: 1.125rem; color: rgba(255,255,255,0.9); margin: 0 0 3rem 0; max-width: 400px;">
                        Accept payments seamlessly, manage your cash flow, and track sales instantly from the premium
                        merchant dashboard.
                    </p>

                    <div class="feature-glass-card card-1">
                        <h3><span class="material-symbols-outlined">qr_code_2</span> Instant Payment Codes</h3>
                        <p>Generate highly secure dynamic QR codes on the fly and let customers pay exactly what they
                            owe in seconds.</p>
                    </div>

                    <div class="feature-glass-card card-2">
                        <h3><span class="material-symbols-outlined">account_balance</span> One-Click Withdrawals</h3>
                        <p>Transfer accumulated funds directly to your linked bank accounts safely with complete
                            transparency.</p>
                    </div>
                </div>

            </div>
        </div>

        <!-- Make sure Material UI is loaded -->
        <link
            href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200"
            rel="stylesheet" />
        <script src="${pageContext.request.contextPath}/js/api.js?v=2"></script>
        <script>
            // Redirect if already logged in
            if (API.isLoggedIn()) {
                const u = API.getUserInfo();
                if (u && u.role === 'Merchant') window.location.href = '${pageContext.request.contextPath}/merchant/dashboard.jsp';
                else if (u && u.role === 'Admin') window.location.href = '${pageContext.request.contextPath}/admin/dashboard.jsp';
                else window.location.href = '${pageContext.request.contextPath}/customer/dashboard';
            }

            function showError(msg) {
                const el = document.getElementById('alert-error');
                el.textContent = msg;
                el.style.display = 'block';
                document.getElementById('alert-success').style.display = 'none';
            }
            function showSuccess(msg) {
                const el = document.getElementById('alert-success');
                el.textContent = msg;
                el.style.display = 'block';
                document.getElementById('alert-error').style.display = 'none';
            }

            function togglePassword(inputId, btn) {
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

            async function handleMerchantLogin(e) {
                e.preventDefault();
                const emailOrUsername = document.getElementById('login-email').value.trim();
                const password = document.getElementById('login-password').value;
                const btn = document.getElementById('login-btn');

                btn.disabled = true;
                btn.style.opacity = '0.8';
                document.getElementById('login-text').style.display = 'none';
                document.getElementById('login-spinner').style.display = 'inline-flex';
                document.getElementById('login-spinner').style.alignItems = 'center';

                try {
                    const data = await API.login(emailOrUsername, password);
                    if (data.role !== 'Merchant') {
                        showError('This portal is strictly for Merchants. Please use the customer portal.');
                        API.logout();
                        return;
                    }
                    showSuccess('Login successful! Redirecting to Merchant Dashboard...');
                    setTimeout(() => { window.location.href = '${pageContext.request.contextPath}/merchant/dashboard.jsp'; }, 600);
                } catch (err) {
                    showError(err.message || 'Login failed. Please check your credentials.');
                } finally {
                    btn.disabled = false;
                    btn.style.opacity = '1';
                    document.getElementById('login-text').style.display = 'inline';
                    document.getElementById('login-spinner').style.display = 'none';
                }
            }

            const style = document.createElement('style');
            style.innerHTML = `@keyframes spin { 100% { transform: rotate(360deg); } }`;
            document.head.appendChild(style);
        </script>
    </body>

    </html>
