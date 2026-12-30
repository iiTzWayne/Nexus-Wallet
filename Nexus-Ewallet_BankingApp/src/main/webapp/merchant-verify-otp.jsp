<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Verify Merchant OTP - Nexus Wallet</title>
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

            .otp-container {
                width: 100%;
                max-width: 1100px;
                padding: 2rem;
                display: flex;
                justify-content: center;
                position: relative;
                z-index: 10;
            }

            .otp-card {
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
            .otp-left {
                flex: 1;
                padding: 4rem;
                display: flex;
                flex-direction: column;
                justify-content: center;
                max-width: 520px;
                margin: 0 auto;
            }

            .otp-logo {
                display: flex;
                align-items: center;
                gap: 1rem;
                margin-bottom: 2.5rem;
            }

            .otp-logo-icon {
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

            .otp-logo-icon img {
                width: 100%;
                height: 100%;
                object-fit: contain;
            }

            .otp-logo-text h1 {
                margin: 0;
                font-size: 1.5rem;
                font-weight: 700;
                letter-spacing: -0.02em;
            }

            .otp-logo-text p {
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
                margin: 0 0 0.5rem 0;
                color: #64748b;
                font-size: 1rem;
                line-height: 1.5;
            }

            .email-highlight {
                font-weight: 600;
                color: var(--brand-primary);
            }

            /* OTP Input Group */
            .otp-input-group {
                display: flex;
                gap: 0.75rem;
                justify-content: center;
                margin: 2rem 0;
            }

            .otp-input {
                width: 56px;
                height: 64px;
                text-align: center;
                font-size: 1.75rem;
                font-weight: 700;
                font-family: 'Outfit', sans-serif;
                border: 2px solid #e2e8f0;
                border-radius: 14px;
                background: #f8fafc;
                color: var(--brand-dark);
                transition: all 0.3s ease;
                outline: none;
                caret-color: var(--brand-primary);
            }

            .otp-input:focus {
                border-color: var(--brand-primary);
                background: #ffffff;
                box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.1);
            }

            .otp-input.filled {
                border-color: var(--brand-primary);
                background: #ecfdf5;
                /* Light Emerald */
            }

            .otp-input.error {
                border-color: #ef4444;
                background: #fef2f2;
                animation: shake 0.4s ease;
            }

            @keyframes shake {

                0%,
                100% {
                    transform: translateX(0);
                }

                25% {
                    transform: translateX(-6px);
                }

                75% {
                    transform: translateX(6px);
                }
            }

            /* Timer */
            .otp-timer {
                text-align: center;
                font-size: 0.9375rem;
                color: #64748b;
                margin-bottom: 1.5rem;
            }

            .otp-timer .time {
                font-weight: 700;
                color: var(--brand-primary);
                font-size: 1.125rem;
            }

            .otp-timer .expired {
                color: #ef4444;
            }

            /* Resend Link */
            .resend-link {
                text-align: center;
                margin-top: 1.5rem;
                font-size: 0.9375rem;
                color: #64748b;
            }

            .resend-link a {
                color: var(--brand-primary);
                font-weight: 600;
                text-decoration: none;
                cursor: pointer;
            }

            .resend-link a:hover {
                text-decoration: underline;
            }

            .resend-link a.disabled {
                color: #94a3b8;
                pointer-events: none;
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
                margin-top: 0.5rem;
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
            .otp-right {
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

            .otp-right::before {
                content: '';
                position: absolute;
                top: -20%;
                right: -20%;
                width: 70%;
                height: 70%;
                background: radial-gradient(circle, rgba(255, 255, 255, 0.1) 0%, transparent 60%);
                border-radius: 50%;
            }

            .otp-illustration {
                position: relative;
                z-index: 2;
                text-align: center;
            }

            .otp-illustration .shield-icon {
                font-size: 120px;
                opacity: 0.9;
                animation: pulse 3s ease-in-out infinite;
            }

            @keyframes pulse {

                0%,
                100% {
                    transform: scale(1);
                    opacity: 0.9;
                }

                50% {
                    transform: scale(1.08);
                    opacity: 1;
                }
            }

            .otp-illustration h2 {
                font-size: 2rem;
                font-weight: 700;
                margin: 1.5rem 0 0.75rem 0;
            }

            .otp-illustration p {
                font-size: 1.0625rem;
                color: rgba(255, 255, 255, 0.9);
                max-width: 340px;
                line-height: 1.5;
            }

            .security-badges {
                display: flex;
                gap: 1rem;
                margin-top: 2.5rem;
                position: relative;
                z-index: 2;
            }

            .badge {
                background: rgba(255, 255, 255, 0.12);
                backdrop-filter: blur(12px);
                border: 1px solid rgba(255, 255, 255, 0.2);
                border-radius: 14px;
                padding: 1rem 1.25rem;
                display: flex;
                align-items: center;
                gap: 0.75rem;
                font-size: 0.875rem;
                font-weight: 500;
                animation: slideUp 0.6s cubic-bezier(0.16, 1, 0.3, 1) forwards;
                opacity: 0;
            }

            .badge:nth-child(1) {
                animation-delay: 0.3s;
            }

            .badge:nth-child(2) {
                animation-delay: 0.5s;
            }

            @keyframes slideUp {
                from {
                    opacity: 0;
                    transform: translateY(20px);
                }

                to {
                    opacity: 1;
                    transform: translateY(0);
                }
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
                margin-bottom: 1.5rem;
                transition: color 0.2s;
            }

            .back-link:hover {
                color: var(--brand-primary);
            }

            .back-link .material-symbols-outlined {
                font-size: 18px;
            }

            @media(max-width: 900px) {
                .otp-right {
                    display: none;
                }

                .otp-left {
                    padding: 3rem 2rem;
                }

                .otp-card {
                    max-width: 480px;
                }
            }

            @media(max-width: 420px) {
                .otp-input {
                    width: 46px;
                    height: 54px;
                    font-size: 1.5rem;
                }

                .otp-input-group {
                    gap: 0.5rem;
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

        <div class="otp-container">
            <div class="otp-card">

                <!-- Left Side: OTP Form -->
                <div class="otp-left">
                    <div class="otp-logo">
                        <div class="otp-logo-icon">
                            <img src="${pageContext.request.contextPath}/images/nexus-logo.png" alt="Nexus Logo" />
                        </div>
                        <div class="otp-logo-text">
                            <h1>Nexus Wallet</h1>
                            <p>Merchant Portal</p>
                        </div>
                    </div>

                    <a href="${pageContext.request.contextPath}/merchant-register.jsp" class="back-link">
                        <span class="material-symbols-outlined">arrow_back</span> Back to Register
                    </a>

                    <h2 class="welcome-title">Verify your business</h2>
                    <p class="welcome-subtitle">
                        We've sent a 6-digit verification code to<br>
                        <span id="display-email" class="email-highlight"></span>
                    </p>

                    <div id="alert-error" class="alert error"></div>
                    <div id="alert-success" class="alert success"></div>

                    <form id="otp-form" onsubmit="return handleVerify(event)">
                        <div class="otp-input-group">
                            <input type="text" class="otp-input" maxlength="1" data-index="0" autocomplete="off"
                                inputmode="numeric" />
                            <input type="text" class="otp-input" maxlength="1" data-index="1" autocomplete="off"
                                inputmode="numeric" />
                            <input type="text" class="otp-input" maxlength="1" data-index="2" autocomplete="off"
                                inputmode="numeric" />
                            <input type="text" class="otp-input" maxlength="1" data-index="3" autocomplete="off"
                                inputmode="numeric" />
                            <input type="text" class="otp-input" maxlength="1" data-index="4" autocomplete="off"
                                inputmode="numeric" />
                            <input type="text" class="otp-input" maxlength="1" data-index="5" autocomplete="off"
                                inputmode="numeric" />
                        </div>

                        <div class="otp-timer">
                            <span id="timer-text">Code expires in <span id="countdown" class="time">5:00</span></span>
                        </div>

                        <button type="submit" id="verify-btn" class="btn-submit">
                            <span id="verify-text">Verify & Register Business</span>
                            <span id="verify-spinner" style="display:none">
                                <span class="material-symbols-outlined"
                                    style="animation: spin 1s linear infinite; margin-right: 8px; font-size: 18px;">autorenew</span>
                                Verifying...
                            </span>
                        </button>
                    </form>

                    <div class="resend-link">
                        Didn't receive the code?
                        <a id="resend-btn" onclick="handleResend()">Resend OTP</a>
                    </div>
                </div>

                <!-- Right Side: Visuals -->
                <div class="otp-right">
                    <div class="otp-illustration">
                        <span class="material-symbols-outlined shield-icon">storefront</span>
                        <h2>Secure Onboarding</h2>
                        <p>We verify every business to ensure a safe and trusted payment network for everyone.</p>
                    </div>

                    <div class="security-badges">
                        <div class="badge">
                            <span class="material-symbols-outlined" style="font-size:20px">verified_user</span>
                            Bank-level Security
                        </div>
                        <div class="badge">
                            <span class="material-symbols-outlined" style="font-size:20px">timer</span>
                            OTP Valid 5 mins
                        </div>
                    </div>
                </div>

            </div>
        </div>

        <!-- Ensure Material Symbols are loaded -->
        <link
            href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200"
            rel="stylesheet" />
        <script src="${pageContext.request.contextPath}/js/api.js?v=2"></script>
        <script>
            const contextPath = '${pageContext.request.contextPath}';

            // Get registration data from sessionStorage
            const regData = JSON.parse(sessionStorage.getItem('nexus_reg_data') || 'null');
            if (!regData || !regData.email) {
                window.location.href = contextPath + '/merchant-register.jsp';
            }

            // Display email
            document.getElementById('display-email').textContent = regData ? regData.email : '';

            // ====== OTP Input Logic ======
            const inputs = document.querySelectorAll('.otp-input');

            inputs.forEach((input, idx) => {
                input.addEventListener('input', (e) => {
                    const val = e.target.value.replace(/\D/g, '');
                    e.target.value = val;
                    if (val && idx < inputs.length - 1) {
                        inputs[idx + 1].focus();
                    }
                    input.classList.toggle('filled', val.length > 0);
                    input.classList.remove('error');
                });

                input.addEventListener('keydown', (e) => {
                    if (e.key === 'Backspace' && !input.value && idx > 0) {
                        inputs[idx - 1].focus();
                        inputs[idx - 1].value = '';
                        inputs[idx - 1].classList.remove('filled');
                    }
                });

                input.addEventListener('paste', (e) => {
                    e.preventDefault();
                    const pasted = (e.clipboardData.getData('text') || '').replace(/\D/g, '').slice(0, 6);
                    pasted.split('').forEach((ch, i) => {
                        if (inputs[i]) {
                            inputs[i].value = ch;
                            inputs[i].classList.add('filled');
                        }
                    });
                    if (pasted.length > 0) {
                        const focusIdx = Math.min(pasted.length, inputs.length - 1);
                        inputs[focusIdx].focus();
                    }
                });
            });

            if (inputs[0]) inputs[0].focus();

            function getOTPValue() {
                return Array.from(inputs).map(i => i.value).join('');
            }

            // ====== Countdown Timer ======
            let timeRemaining = 300; // 5 minutes
            const countdownEl = document.getElementById('countdown');
            const timerTextEl = document.getElementById('timer-text');

            function updateTimer() {
                const mins = Math.floor(timeRemaining / 60);
                const secs = timeRemaining % 60;
                countdownEl.textContent = mins + ':' + secs.toString().padStart(2, '0');

                if (timeRemaining <= 60) {
                    countdownEl.classList.add('expired');
                }

                if (timeRemaining <= 0) {
                    clearInterval(timerInterval);
                    timerTextEl.innerHTML = '<span class="expired" style="color:#ef4444; font-weight:600;">Code has expired. Please resend.</span>';
                    return;
                }
                timeRemaining--;
            }

            let timerInterval = setInterval(updateTimer, 1000);
            updateTimer();

            // ====== Alerts ======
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

            // ====== Verify OTP & Register ======
            async function handleVerify(e) {
                e.preventDefault();
                const otp = getOTPValue();

                if (otp.length !== 6) {
                    showError('Please enter the complete 6-digit code.');
                    inputs.forEach(i => { if (!i.value) i.classList.add('error'); });
                    return false;
                }

                const btn = document.getElementById('verify-btn');
                btn.disabled = true;
                document.getElementById('verify-text').style.display = 'none';
                document.getElementById('verify-spinner').style.display = 'inline-flex';
                document.getElementById('verify-spinner').style.alignItems = 'center';

                try {
                    // Step 1: Verify OTP
                    const verifyResult = await API.verifyOTP(regData.email, otp);

                    if (!verifyResult.isValid) {
                        showError('Invalid or expired OTP. Please try again.');
                        inputs.forEach(i => i.classList.add('error'));
                        return false;
                    }

                    showSuccess('OTP verified! Finalizing business registration...');

                    // Step 2: Register user with merchant role
                    await API.register(regData.username, regData.email, regData.password, regData.phone, regData.role || 'Merchant');

                    // Step 3: Cleanup
                    sessionStorage.removeItem('nexus_reg_data');

                    showSuccess('Business imported successfully! Redirecting to login...');

                    // Step 4: Redirect to merchant-login
                    setTimeout(() => {
                        window.location.href = contextPath + '/merchant-login.jsp';
                    }, 1500);

                } catch (err) {
                    showError(err.message || 'Verification failed. Please try again.');
                    inputs.forEach(i => i.classList.add('error'));
                } finally {
                    btn.disabled = false;
                    document.getElementById('verify-text').style.display = 'inline';
                    document.getElementById('verify-spinner').style.display = 'none';
                }
                return false;
            }

            // ====== Resend OTP ======
            async function handleResend() {
                const resendBtn = document.getElementById('resend-btn');
                resendBtn.classList.add('disabled');
                resendBtn.textContent = 'Sending...';

                try {
                    await API.sendOTP(regData.email, 'Registration');
                    showSuccess('A new OTP has been sent to your business email!');

                    // Reset timer
                    timeRemaining = 300;
                    countdownEl.classList.remove('expired');
                    clearInterval(timerInterval);
                    timerInterval = setInterval(updateTimer, 1000);
                    timerTextEl.innerHTML = 'Code expires in <span id="countdown" class="time">5:00</span>';

                    // Reset inputs
                    inputs.forEach(i => {
                        i.value = '';
                        i.classList.remove('filled', 'error');
                    });
                    inputs[0].focus();

                    // Cooldown
                    let cooldown = 30;
                    resendBtn.textContent = 'Resend in ' + cooldown + 's';
                    const cooldownInt = setInterval(() => {
                        cooldown--;
                        resendBtn.textContent = 'Resend in ' + cooldown + 's';
                        if (cooldown <= 0) {
                            clearInterval(cooldownInt);
                            resendBtn.textContent = 'Resend OTP';
                            resendBtn.classList.remove('disabled');
                        }
                    }, 1000);

                } catch (err) {
                    showError(err.message || 'Failed to resend OTP.');
                    resendBtn.textContent = 'Resend OTP';
                    resendBtn.classList.remove('disabled');
                }
            }
        </script>
    </body>

    </html>
