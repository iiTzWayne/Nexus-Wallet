<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Create New Password - Nexus Wallet</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
        <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <style>
            :root {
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

            .reset-container {
                width: 100%;
                max-width: 1100px;
                padding: 2rem;
                display: flex;
                justify-content: center;
                position: relative;
                z-index: 10;
            }

            .reset-card {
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
            .reset-left {
                flex: 1;
                padding: 4rem;
                display: flex;
                flex-direction: column;
                justify-content: center;
                max-width: 520px;
                margin: 0 auto;
            }

            .reset-logo {
                display: flex;
                align-items: center;
                gap: 1rem;
                margin-bottom: 2.5rem;
            }

            .reset-logo-icon {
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

            .reset-logo-icon img {
                width: 100%;
                height: 100%;
                object-fit: contain;
            }

            .reset-logo-text h1 {
                margin: 0;
                font-size: 1.5rem;
                font-weight: 700;
                letter-spacing: -0.02em;
            }

            .reset-logo-text p {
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
                margin: 0 0 2rem 0;
                color: #64748b;
                font-size: 1rem;
                line-height: 1.5;
            }

            /* Input Styles */
            .form-group {
                margin-bottom: 1.5rem;
            }

            .form-label {
                display: block;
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
                box-sizing: border-box;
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

            /* Password Strength Meter */
            .password-strength {
                margin-top: 0.75rem;
                display: none;
            }

            .strength-bars {
                display: flex;
                gap: 4px;
                height: 4px;
                margin-bottom: 0.5rem;
            }

            .strength-bar {
                flex: 1;
                background: #e2e8f0;
                border-radius: 2px;
                transition: all 0.3s ease;
            }

            .strength-text {
                font-size: 0.75rem;
                color: #64748b;
                text-align: right;
                font-weight: 500;
            }

            /* Checkmarks for criteria */
            .criteria-list {
                list-style: none;
                padding: 0;
                margin: 0.75rem 0;
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 0.5rem;
            }

            .criteria-item {
                font-size: 0.8125rem;
                color: #64748b;
                display: flex;
                align-items: center;
                gap: 0.5rem;
            }

            .criteria-item .material-symbols-outlined {
                font-size: 16px;
                color: #cbd5e1;
                transition: color 0.3s ease;
            }

            .criteria-item.met .material-symbols-outlined {
                color: var(--brand-primary);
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
                margin-top: 1.5rem;
            }

            .btn-submit:hover {
                transform: translateY(-2px);
                box-shadow: 0 6px 20px rgba(16, 185, 129, 0.23);
            }

            .btn-submit:active {
                transform: translateY(0);
            }

            .btn-submit:disabled {
                opacity: 0.6;
                cursor: not-allowed;
                transform: none;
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
            }

            .alert.success {
                background: #f0fdf4;
                border: 1px solid #bbf7d0;
                color: #16a34a;
            }

            /* Right Side (Visuals) */
            .reset-right {
                flex: 1;
                background: linear-gradient(135deg, var(--brand-primary), var(--brand-secondary));
                padding: 4rem;
                color: white;
                display: flex;
                flex-direction: column;
                justify-content: center;
                align-items: center;
                position: relative;
                overflow: hidden;
            }

            .reset-right::before {
                content: '';
                position: absolute;
                top: -20%;
                right: -20%;
                width: 70%;
                height: 70%;
                background: radial-gradient(circle, rgba(255, 255, 255, 0.1) 0%, transparent 60%);
                border-radius: 50%;
            }

            .illustration {
                position: relative;
                z-index: 2;
                text-align: center;
            }

            .illustration .icon {
                font-size: 120px;
                opacity: 0.9;
                animation: slideIn 1s cubic-bezier(0.16, 1, 0.3, 1);
            }

            @keyframes slideIn {
                from {
                    transform: translateY(30px);
                    opacity: 0;
                }

                to {
                    transform: translateY(0);
                    opacity: 0.9;
                }
            }

            .illustration h2 {
                font-size: 2rem;
                font-weight: 700;
                margin: 1.5rem 0 0.75rem 0;
                line-height: 1.2;
            }

            .illustration p {
                font-size: 1.0625rem;
                color: rgba(255, 255, 255, 0.9);
                max-width: 340px;
                line-height: 1.5;
                margin: 0 auto;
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

            .back-link {
                display: inline-flex;
                align-items: center;
                gap: 0.25rem;
                color: #64748b;
                text-decoration: none;
                font-size: 0.875rem;
                font-weight: 500;
                margin-bottom: 2rem;
                transition: color 0.2s;
            }

            .back-link:hover {
                color: var(--brand-primary);
            }

            .back-link .material-symbols-outlined {
                font-size: 18px;
            }

            @media(max-width: 900px) {
                .reset-right {
                    display: none;
                }

                .reset-left {
                    padding: 3rem 2rem;
                }

                .reset-card {
                    max-width: 480px;
                }

                .criteria-list {
                    grid-template-columns: 1fr;
                }
            }

            @keyframes spin {
                100% {
                    transform: rotate(360deg);
                }
            }
        </style>
    </head>

    <body>
        <div class="bg-shape shape-1"></div>
        <div class="bg-shape shape-2"></div>

        <div class="reset-container">
            <div class="reset-card">

                <!-- Left Side: Form -->
                <div class="reset-left">
                    <div class="reset-logo">
                        <div class="reset-logo-icon">
                            <img src="${pageContext.request.contextPath}/images/nexus-logo.png" alt="Nexus Logo" />
                        </div>
                        <div class="reset-logo-text">
                            <h1>Nexus Wallet</h1>
                            <p>Merchant Portal</p>
                        </div>
                    </div>

                    <a href="${pageContext.request.contextPath}/merchant-forgot-password.jsp" class="back-link">
                        <span class="material-symbols-outlined">restart_alt</span> Cancel Recovery
                    </a>

                    <h2 class="welcome-title">Set New Password</h2>
                    <p class="welcome-subtitle">
                        Create a strong, unique password to secure your merchant business account.
                    </p>

                    <div id="alert-error" class="alert error"></div>
                    <div id="alert-success" class="alert success"></div>

                    <form id="reset-form" onsubmit="return handlePasswordReset(event)">
                        <!-- New Password -->
                        <div class="form-group">
                            <label class="form-label">New Password</label>
                            <div class="input-wrapper">
                                <span class="material-symbols-outlined prefix">lock</span>
                                <input type="password" id="new-password" class="input-field"
                                    placeholder="Enter your new password" required />
                                <button type="button" class="password-toggle"
                                    onclick="togglePassword('new-password', this)">
                                    <span class="material-symbols-outlined" style="font-size:20px">visibility_off</span>
                                </button>
                            </div>

                            <!-- Password Strength & Criteria -->
                            <div class="password-strength" id="password-strength">
                                <div class="strength-bars">
                                    <div class="strength-bar" id="bar-1"></div>
                                    <div class="strength-bar" id="bar-2"></div>
                                    <div class="strength-bar" id="bar-3"></div>
                                    <div class="strength-bar" id="bar-4"></div>
                                </div>
                                <div class="strength-text" id="strength-text">Weak</div>

                                <ul class="criteria-list">
                                    <li class="criteria-item" id="crit-length">
                                        <span class="material-symbols-outlined">check_circle</span> 8+ Characters
                                    </li>
                                    <li class="criteria-item" id="crit-upper">
                                        <span class="material-symbols-outlined">check_circle</span> Uppercase Letter
                                    </li>
                                    <li class="criteria-item" id="crit-number">
                                        <span class="material-symbols-outlined">check_circle</span> Number
                                    </li>
                                    <li class="criteria-item" id="crit-special">
                                        <span class="material-symbols-outlined">check_circle</span> Special Character
                                    </li>
                                </ul>
                            </div>
                        </div>

                        <!-- Confirm Password -->
                        <div class="form-group">
                            <label class="form-label">Confirm New Password</label>
                            <div class="input-wrapper">
                                <span class="material-symbols-outlined prefix">lock_reset</span>
                                <input type="password" id="confirm-password" class="input-field"
                                    placeholder="Re-enter your password" required />
                                <button type="button" class="password-toggle"
                                    onclick="togglePassword('confirm-password', this)">
                                    <span class="material-symbols-outlined" style="font-size:20px">visibility_off</span>
                                </button>
                            </div>
                        </div>

                        <button type="submit" id="reset-btn" class="btn-submit">
                            <span id="reset-text">Reset Password</span>
                            <span id="reset-spinner" style="display:none">
                                <span class="material-symbols-outlined"
                                    style="animation: spin 1s linear infinite; margin-right: 8px; font-size: 18px;">autorenew</span>
                                Saving...
                            </span>
                        </button>
                    </form>

                </div>

                <!-- Right Side: Visuals -->
                <div class="reset-right">
                    <div class="illustration">
                        <span class="material-symbols-outlined icon">verified_user</span>
                        <h2>Security Restored</h2>
                        <p>Your business assets are safeguarded. Regularly updating your password maintains compliance
                            with our secure banking protocols.</p>
                    </div>
                </div>

            </div>
        </div>

        <!-- Make sure Material Symbols are loaded -->
        <link
            href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200"
            rel="stylesheet" />
        <script src="${pageContext.request.contextPath}/js/api.js?v=2"></script>
        <script>
            const contextPath = '${pageContext.request.contextPath}';

            // Check if user came from OTP verification
            const recoveryEmail = sessionStorage.getItem('nexus_reset_email');
            const recoveryOTP = sessionStorage.getItem('nexus_reset_otp');

            if (!recoveryEmail || !recoveryOTP) {
                window.location.href = contextPath + '/merchant-forgot-password.jsp';
            }

            // Toggle Password Visibility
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

            // Password Strength Checker
            const pwdInput = document.getElementById('new-password');
            const strengthContainer = document.getElementById('password-strength');
            const bar1 = document.getElementById('bar-1');
            const bar2 = document.getElementById('bar-2');
            const bar3 = document.getElementById('bar-3');
            const bar4 = document.getElementById('bar-4');
            const strengthText = document.getElementById('strength-text');

            const criteria = {
                length: document.getElementById('crit-length'),
                upper: document.getElementById('crit-upper'),
                number: document.getElementById('crit-number'),
                special: document.getElementById('crit-special')
            };

            pwdInput.addEventListener('input', function () {
                const val = this.value;

                if (val.length > 0) {
                    strengthContainer.style.display = 'block';
                } else {
                    strengthContainer.style.display = 'none';
                    return;
                }

                let score = 0;

                // Check length
                if (val.length >= 8) {
                    score++;
                    criteria.length.classList.add('met');
                } else criteria.length.classList.remove('met');

                // Check uppercase
                if (/[A-Z]/.test(val)) {
                    score++;
                    criteria.upper.classList.add('met');
                } else criteria.upper.classList.remove('met');

                // Check number
                if (/[0-9]/.test(val)) {
                    score++;
                    criteria.number.classList.add('met');
                } else criteria.number.classList.remove('met');

                // Check special
                if (/[^A-Za-z0-9]/.test(val)) {
                    score++;
                    criteria.special.classList.add('met');
                } else criteria.special.classList.remove('met');

                // Update bars & text
                const emerald = 'var(--brand-primary)';
                const orange = '#f59e0b';
                const red = '#ef4444';
                const gray = '#e2e8f0';

                bar1.style.background = score >= 1 ? red : gray;
                bar2.style.background = score >= 2 ? orange : gray;
                bar3.style.background = score >= 3 ? emerald : gray;
                bar4.style.background = score >= 4 ? emerald : gray;

                if (score <= 1) {
                    strengthText.textContent = 'Weak';
                    strengthText.style.color = red;
                } else if (score === 2) {
                    strengthText.textContent = 'Fair';
                    strengthText.style.color = orange;
                } else if (score >= 3) {
                    strengthText.textContent = 'Strong';
                    strengthText.style.color = emerald;
                }
            });

            // Alerts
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

            // Handle Reset
            async function handlePasswordReset(e) {
                e.preventDefault();

                const pwd = document.getElementById('new-password').value;
                const confirmPwd = document.getElementById('confirm-password').value;

                if (pwd !== confirmPwd) {
                    showError('Passwords do not match.');
                    return false;
                }

                if (pwd.length < 6) {
                    showError('Password must be at least 6 characters long.');
                    return false;
                }

                const btn = document.getElementById('reset-btn');
                btn.disabled = true;
                document.getElementById('reset-text').style.display = 'none';
                document.getElementById('reset-spinner').style.display = 'inline-flex';
                document.getElementById('reset-spinner').style.alignItems = 'center';

                try {
                    // Perform Password Reset Request
                    await API.resetPassword(recoveryEmail, recoveryOTP, pwd);

                    showSuccess('Password successfully reset! Redirecting to login...');

                    // Clear session tokens
                    sessionStorage.removeItem('nexus_reset_email');
                    sessionStorage.removeItem('nexus_reset_otp');
                    sessionStorage.removeItem('nexus_reset_role');

                    setTimeout(() => {
                        window.location.href = contextPath + '/merchant-login.jsp';
                    }, 1500);

                } catch (err) {
                    showError(err.message || 'Failed to reset password. Please try the recovery process again.');
                    if (err.message && err.message.toLowerCase().includes('expired')) {
                        setTimeout(() => {
                            window.location.href = contextPath + '/merchant-forgot-password.jsp';
                        }, 2000);
                    }
                } finally {
                    btn.disabled = false;
                    document.getElementById('reset-text').style.display = 'inline';
                    document.getElementById('reset-spinner').style.display = 'none';
                }
                return false;
            }
        </script>
    </body>

    </html>
