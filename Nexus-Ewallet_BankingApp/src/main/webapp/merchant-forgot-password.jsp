<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Forgot Password - Merchant Portal - Nexus Wallet</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
        <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0" />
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

            .login-container {
                width: 100%;
                max-width: 1100px;
                padding: 2rem;
                display: flex;
                justify-content: center;
                position: relative;
                z-index: 10;
            }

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
                text-decoration: none;
                color: inherit;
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
                line-height: 1.5;
            }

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
            }

            .input-field:focus {
                background: #ffffff;
                border-color: var(--brand-primary);
                box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.1);
                outline: none;
            }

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

            .btn-submit:disabled {
                opacity: 0.7;
                cursor: not-allowed;
                transform: none;
            }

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

            .feature-glass-card {
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(12px);
                border: 1px solid rgba(255, 255, 255, 0.2);
                border-radius: 20px;
                padding: 2rem;
                margin-bottom: 1.5rem;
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
                color: rgba(255, 255, 255, 0.8);
                line-height: 1.5;
            }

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

            .step-container {
                display: none;
            }

            .step-container.active {
                display: block;
                animation: fadeIn 0.4s ease-out;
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
        <div class="login-container">
            <div class="login-card">
                <div class="login-left">
                    <a href="${pageContext.request.contextPath}/merchant-login.jsp" class="login-logo">
                        <div class="login-logo-icon">
                            <img src="${pageContext.request.contextPath}/images/nexus-logo.png" alt="Nexus Logo" />
                        </div>
                        <div class="login-logo-text">
                            <h1>Nexus Wallet</h1>
                            <p>Merchant Portal</p>
                        </div>
                    </a>

                    <div id="alert-error" class="alert error"></div>
                    <div id="alert-success" class="alert success"></div>

                    <!-- Step 1: Request OTP -->
                    <div id="step-1" class="step-container active">
                        <h2 class="welcome-title">Reset password</h2>
                        <p class="welcome-subtitle">Enter your business email address to receive a recovery code.</p>

                        <form onsubmit="handleRequestOTP(event)">
                            <div class="form-group">
                                <label class="form-label">Business Email</label>
                                <div class="input-wrapper">
                                    <span class="material-symbols-outlined prefix">mail</span>
                                    <input type="email" id="reset-identifier" class="input-field"
                                        placeholder="Enter your registered email" required />
                                </div>
                            </div>
                            <button type="submit" id="btn-otp" class="btn-submit">
                                <span>Send Verification Code</span>
                            </button>
                        </form>
                    </div>

                    <!-- Step 2: Reset Password -->
                    <div id="step-2" class="step-container">
                        <h2 class="welcome-title">Verify code</h2>
                        <p class="welcome-subtitle">We've sent a 6-digit code to your email. Enter it below along with
                            your new password.</p>

                        <form onsubmit="handleResetPassword(event)">
                            <div class="form-group">
                                <label class="form-label">Security Code</label>
                                <div class="input-wrapper">
                                    <span class="material-symbols-outlined prefix">verified_user</span>
                                    <input type="text" id="reset-otp" class="input-field"
                                        placeholder="Enter 6-digit code" required maxlength="6" />
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="form-label">New Password</label>
                                <div class="input-wrapper">
                                    <span class="material-symbols-outlined prefix">lock</span>
                                    <input type="password" id="reset-password" class="input-field"
                                        placeholder="Create new password" required />
                                </div>
                            </div>
                            <button type="submit" id="btn-reset" class="btn-submit">
                                <span>Reset Password</span>
                            </button>
                        </form>

                        <p style="text-align: center; margin-top: 1.5rem; font-size: 0.875rem;">
                            Didn't get the code? <a href="#" onclick="showStep(1)"
                                style="color: var(--brand-primary); font-weight: 600; text-decoration: none;">Try
                                again</a>
                        </p>
                    </div>

                    <p style="text-align: center; font-size: 0.9375rem; color: #64748b; margin-top: 2rem;">
                        Remember your password?
                        <a href="${pageContext.request.contextPath}/merchant-login.jsp"
                            style="color: var(--brand-primary); font-weight: 600; text-decoration: none;">Back to
                            login</a>
                    </p>
                </div>

                <div class="login-right">
                    <h2 style="font-size: 2.5rem; font-weight: 700; margin: 0 0 1rem 0; line-height: 1.1;">Protecting
                        your<br>business.</h2>
                    <p style="font-size: 1.125rem; color: rgba(255,255,255,0.8); margin: 0 0 3rem 0; max-width: 400px;">
                        We use merchant-grade security to ensure only authorized users access your business portal.
                    </p>

                    <div class="feature-glass-card">
                        <h3><span class="material-symbols-outlined">verified</span> Secure Recovery</h3>
                        <p>Recovery codes are verified against our secure API to protect your business assets.</p>
                    </div>

                    <div class="feature-glass-card">
                        <h3><span class="material-symbols-outlined">shield</span> Professional Privacy</h3>
                        <p>Nexus Wallet employs highest encryption standards for all password-related transactions.</p>
                    </div>
                </div>
            </div>
        </div>

        <script src="${pageContext.request.contextPath}/js/api.js?v=2"></script>
        <script>
            let currentEmail = "";

            function showStep(n) {
                document.querySelectorAll('.step-container').forEach(el => el.classList.remove('active'));
                document.getElementById('step-' + n).classList.add('active');
                document.getElementById('alert-error').style.display = 'none';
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

            async function handleRequestOTP(e) {
                e.preventDefault();
                const identifier = document.getElementById('reset-identifier').value.trim();
                const btn = document.getElementById('btn-otp');

                const originalText = btn.innerHTML;
                btn.disabled = true;
                btn.innerHTML = 'Sending...';

                try {
                    await API.sendOTP(identifier, "PasswordReset");
                    currentEmail = identifier;
                    showSuccess("Verification code sent to " + identifier);
                    setTimeout(() => showStep(2), 1000);
                } catch (err) {
                    showError(err.message || "Failed to send code. Please try again.");
                } finally {
                    btn.disabled = false;
                    btn.innerHTML = originalText;
                }
            }

            async function handleResetPassword(e) {
                e.preventDefault();
                const otp = document.getElementById('reset-otp').value.trim();
                const newPassword = document.getElementById('reset-password').value;
                if (!otp || otp.length !== 6) {
                    showError("Please enter a valid 6-digit verification code.");
                    return;
                }
                const btn = document.getElementById('btn-reset');

                const originalText = btn.innerHTML;
                btn.disabled = true;
                btn.innerHTML = 'Resetting...';

                try {
                    await API.resetPassword(currentEmail, otp, newPassword);
                    showSuccess("Password reset successful! Redirecting to login...");
                    setTimeout(() => {
                        window.location.href = "${pageContext.request.contextPath}/merchant-login.jsp";
                    }, 2000);
                } catch (err) {
                    showError(err.message || "Reset failed. Please verify the code and try again.");
                } finally {
                    btn.disabled = false;
                    btn.innerHTML = originalText;
                }
            }
        </script>
    </body>

    </html>