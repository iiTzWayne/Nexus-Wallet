<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% request.setAttribute("currentPage", "withdraw" ); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Withdraw - Merchant - Nexus Wallet</title>
            <!-- Fonts -->
            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
            <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap"
                rel="stylesheet">
            <!-- Icons -->
            <link
                href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200"
                rel="stylesheet" />
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">

            <style>
                /* ===== Merchant Withdraw — Premium Redesign ===== */
                .app-layout {
                    font-family: 'Outfit', 'Inter', sans-serif;
                }

                .main-scroll {
                    background: linear-gradient(180deg, #f8fafc 0%, #f1f5f9 100%);
                }

                /* Animations */
                @keyframes fadeInUp {
                    from {
                        opacity: 0;
                        transform: translateY(20px);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                @keyframes shimmer {
                    0% {
                        background-position: -1000px 0;
                    }

                    100% {
                        background-position: 1000px 0;
                    }
                }

                @keyframes float {

                    0%,
                    100% {
                        transform: translateY(0px);
                    }

                    50% {
                        transform: translateY(-8px);
                    }
                }

                @keyframes spin {
                    from {
                        transform: rotate(0deg);
                    }

                    to {
                        transform: rotate(360deg);
                    }
                }

                @keyframes overlayIn {
                    from {
                        opacity: 0;
                    }

                    to {
                        opacity: 1;
                    }
                }

                @keyframes modalIn {
                    from {
                        opacity: 0;
                        transform: scale(0.94) translateY(12px);
                    }

                    to {
                        opacity: 1;
                        transform: scale(1) translateY(0);
                    }
                }

                @keyframes drawCircle {
                    to {
                        stroke-dashoffset: 0;
                    }
                }

                @keyframes drawCheck {
                    to {
                        stroke-dashoffset: 0;
                    }
                }

                @keyframes pulseRing {
                    0% {
                        transform: scale(0.8);
                        opacity: 1;
                    }

                    100% {
                        transform: scale(1.5);
                        opacity: 0;
                    }
                }

                @keyframes fadeSlideUp {
                    from {
                        opacity: 0;
                        transform: translateY(12px);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                @keyframes confettiFall {
                    0% {
                        opacity: 1;
                        transform: translateY(-100px) rotate(0deg) scale(1);
                    }

                    100% {
                        opacity: 0;
                        transform: translateY(100vh) rotate(720deg) scale(0.5);
                    }
                }

                .wd-animate {
                    opacity: 0;
                    animation: fadeInUp 0.55s ease-out forwards;
                }

                .wd-animate-1 {
                    animation-delay: 0s;
                }

                .wd-animate-2 {
                    animation-delay: 0.1s;
                }

                .wd-animate-3 {
                    animation-delay: 0.18s;
                }

                .wd-animate-4 {
                    animation-delay: 0.26s;
                }

                .wd-animate-5 {
                    animation-delay: 0.34s;
                }

                /* Page Header */
                .wd-header {
                    margin-bottom: 2rem;
                }

                .wd-header h1 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.875rem;
                    font-weight: 800;
                    color: var(--slate-900);
                    letter-spacing: -0.03em;
                }

                .wd-header h1 span {
                    color: #10b981;
                }

                .wd-header p {
                    font-size: 0.9375rem;
                    color: var(--slate-500);
                    margin-top: 0.25rem;
                }

                /* Main Grid */
                .wd-grid {
                    display: grid;
                    grid-template-columns: 1.5fr 1fr;
                    gap: 1.75rem;
                    max-width: 1100px;
                }

                .wd-col {
                    display: flex;
                    flex-direction: column;
                    gap: 1.5rem;
                }

                /* Balance Hero */
                .wd-balance-hero {
                    background: linear-gradient(135deg, #064e3b 0%, #047857 40%, #059669 70%, #10b981 100%);
                    border-radius: 24px;
                    padding: 2.5rem;
                    color: white;
                    position: relative;
                    overflow: hidden;
                    box-shadow: 0 20px 50px -12px rgba(16, 185, 129, 0.4),
                        0 0 0 1px rgba(255, 255, 255, 0.05) inset;
                }

                .wd-balance-hero::before {
                    content: '';
                    position: absolute;
                    top: -50%;
                    right: -30%;
                    width: 70%;
                    height: 200%;
                    background: radial-gradient(circle, rgba(255, 255, 255, 0.1) 0%, transparent 60%);
                    border-radius: 50%;
                }

                .wd-balance-hero::after {
                    content: '';
                    position: absolute;
                    bottom: -40%;
                    left: -15%;
                    width: 50%;
                    height: 120%;
                    background: radial-gradient(circle, rgba(255, 255, 255, 0.06) 0%, transparent 60%);
                    border-radius: 50%;
                }

                .wd-hero-shimmer {
                    position: absolute;
                    inset: 0;
                    background: linear-gradient(90deg, transparent 0%, rgba(255, 255, 255, 0.04) 50%, transparent 100%);
                    background-size: 1000px 100%;
                    animation: shimmer 6s linear infinite;
                    pointer-events: none;
                }

                .wd-hero-deco {
                    position: absolute;
                    border-radius: 50%;
                    pointer-events: none;
                    border: 1px solid rgba(255, 255, 255, 0.08);
                }

                .wd-hero-deco-1 {
                    width: 80px;
                    height: 80px;
                    top: -20px;
                    right: 60px;
                    animation: float 4s ease-in-out infinite;
                }

                .wd-hero-deco-2 {
                    width: 40px;
                    height: 40px;
                    bottom: 15px;
                    right: 30px;
                    animation: float 3s ease-in-out 1s infinite;
                }

                .wd-hero-deco-3 {
                    width: 24px;
                    height: 24px;
                    top: 30px;
                    right: 120px;
                    animation: float 5s ease-in-out 0.5s infinite;
                    background: rgba(255, 255, 255, 0.05);
                }

                .wd-hero-inner {
                    position: relative;
                    z-index: 2;
                    text-align: center;
                }

                .wd-hero-label {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.5rem;
                    font-size: 0.8125rem;
                    font-weight: 600;
                    color: rgba(255, 255, 255, 0.8);
                    text-transform: uppercase;
                    letter-spacing: 0.05em;
                    margin-bottom: 0.75rem;
                }

                .wd-hero-amount {
                    font-family: 'Outfit', sans-serif;
                    font-size: 3.5rem;
                    font-weight: 800;
                    letter-spacing: -0.03em;
                    line-height: 1;
                    margin-bottom: 0.75rem;
                    text-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
                }

                .wd-hero-status {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.375rem;
                    background: rgba(255, 255, 255, 0.2);
                    backdrop-filter: blur(4px);
                    padding: 0.3rem 0.875rem;
                    border-radius: 999px;
                    font-size: 0.75rem;
                    font-weight: 600;
                    border: 1px solid rgba(255, 255, 255, 0.1);
                }

                /* Form Card */
                .wd-form-card {
                    background: white;
                    border-radius: 24px;
                    border: 1px solid var(--slate-200);
                    box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.02), 0 2px 4px -1px rgba(0, 0, 0, 0.02);
                    overflow: hidden;
                }

                .wd-form-card-header {
                    display: flex;
                    align-items: center;
                    gap: 0.75rem;
                    padding: 1.5rem 2rem;
                    border-bottom: 1px solid var(--slate-100);
                }

                .wd-form-card-header-icon {
                    width: 44px;
                    height: 44px;
                    border-radius: 14px;
                    background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%);
                    color: #10b981;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    flex-shrink: 0;
                }

                .wd-form-card-header h3 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.125rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    margin: 0;
                }

                .wd-form-card-header p {
                    font-size: 0.8125rem;
                    color: var(--slate-500);
                    margin: 0.125rem 0 0;
                }

                .wd-form-body {
                    padding: 2rem;
                }

                /* Form Elements */
                .wd-field {
                    margin-bottom: 1.5rem;
                }

                .wd-field label {
                    display: block;
                    font-size: 0.875rem;
                    font-weight: 700;
                    color: var(--slate-700);
                    margin-bottom: 0.5rem;
                }

                .wd-input-wrap {
                    position: relative;
                }

                .wd-input-icon {
                    position: absolute;
                    left: 1rem;
                    top: 50%;
                    transform: translateY(-50%);
                    color: var(--slate-400);
                    font-size: 20px;
                    pointer-events: none;
                    transition: color 0.2s;
                }

                .wd-input,
                .wd-select {
                    width: 100%;
                    box-sizing: border-box;
                    padding: 0.9375rem 1rem 0.9375rem 3rem;
                    border: 2px solid var(--slate-200);
                    border-radius: 14px;
                    font-family: 'Outfit', sans-serif;
                    font-size: 1rem;
                    font-weight: 500;
                    color: var(--slate-900);
                    background: #f8fafc;
                    transition: all 0.25s;
                    outline: none;
                }

                .wd-select {
                    appearance: none;
                    cursor: pointer;
                    background-image: url("data:image/svg+xml;charset=US-ASCII,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20width%3D%22292.4%22%20height%3D%22292.4%22%3E%3Cpath%20fill%3D%22%2394a3b8%22%20d%3D%22M287%2069.4a17.6%2017.6%200%200%200-13-5.4H18.4c-5%200-9.3%201.8-12.9%205.4A17.6%2017.6%200%200%200%200%2082.2c0%205%201.8%209.3%205.4%2012.9l128%20127.9c3.6%203.6%207.8%205.4%2012.8%205.4s9.2-1.8%2012.8-5.4L287%2095c3.5-3.5%205.4-7.8%205.4-12.8%200-5-1.9-9.2-5.5-12.8z%22%2F%3E%3C%2Fsvg%3E");
                    background-repeat: no-repeat;
                    background-position: right 1rem top 50%;
                    background-size: 0.65rem auto;
                }

                .wd-input:focus,
                .wd-select:focus {
                    border-color: #10b981;
                    background: white;
                    box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.1);
                }

                .wd-input:focus+.wd-input-icon,
                .wd-select:focus+.wd-input-icon {
                    color: #10b981;
                }

                .wd-input-prefix {
                    position: absolute;
                    left: 1rem;
                    top: 50%;
                    transform: translateY(-50%);
                    font-size: 1rem;
                    font-weight: 700;
                    color: #10b981;
                    pointer-events: none;
                }

                .wd-input.has-prefix {
                    padding-left: 3.25rem;
                }

                .wd-field-hint {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-top: 0.5rem;
                    font-size: 0.75rem;
                    color: var(--slate-400);
                }

                .wd-max-link {
                    color: #10b981;
                    font-weight: 700;
                    text-decoration: none;
                    cursor: pointer;
                    transition: color 0.2s;
                }

                .wd-max-link:hover {
                    color: #059669;
                    text-decoration: underline;
                }

                /* Quick Amount Chips */
                .wd-quick-amounts {
                    display: flex;
                    gap: 0.625rem;
                    flex-wrap: wrap;
                    margin-top: 0.75rem;
                }

                .wd-chip {
                    background: #f0fdf4;
                    color: #059669;
                    border: 1.5px solid #bbf7d0;
                    border-radius: 10px;
                    padding: 0.5rem 1rem;
                    font-family: 'Outfit', sans-serif;
                    font-size: 0.8125rem;
                    font-weight: 700;
                    cursor: pointer;
                    transition: all 0.2s;
                }

                .wd-chip:hover {
                    background: #10b981;
                    color: white;
                    border-color: #10b981;
                    transform: translateY(-2px);
                    box-shadow: 0 4px 12px rgba(16, 185, 129, 0.25);
                }

                .wd-chip.active {
                    background: #10b981;
                    color: white;
                    border-color: #10b981;
                    box-shadow: 0 4px 12px rgba(16, 185, 129, 0.25);
                }

                /* Info Box */
                .wd-info-box {
                    display: flex;
                    gap: 1rem;
                    align-items: flex-start;
                    background: linear-gradient(135deg, #f0fdf4 0%, #ecfdf5 100%);
                    border: 1px dashed #6ee7b7;
                    border-radius: 16px;
                    padding: 1.25rem;
                    margin-bottom: 1.75rem;
                }

                .wd-info-box-icon {
                    width: 40px;
                    height: 40px;
                    border-radius: 12px;
                    background: #dcfce7;
                    color: #10b981;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    flex-shrink: 0;
                }

                .wd-info-box h4 {
                    margin: 0 0 0.25rem 0;
                    font-size: 0.875rem;
                    font-weight: 700;
                    color: #065f46;
                }

                .wd-info-box p {
                    margin: 0;
                    font-size: 0.8125rem;
                    color: #047857;
                    line-height: 1.6;
                }

                /* Submit Button */
                .wd-submit-btn {
                    width: 100%;
                    padding: 1.125rem;
                    border-radius: 16px;
                    border: none;
                    background: linear-gradient(135deg, #10b981 0%, #059669 50%, #047857 100%);
                    background-size: 200% 200%;
                    color: white;
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.0625rem;
                    font-weight: 700;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    gap: 0.625rem;
                    cursor: pointer;
                    transition: all 0.3s;
                    box-shadow: 0 4px 16px rgba(16, 185, 129, 0.35);
                    position: relative;
                    overflow: hidden;
                }

                .wd-submit-btn::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: -100%;
                    width: 100%;
                    height: 100%;
                    background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
                    transition: left 0.5s;
                }

                .wd-submit-btn:hover:not(:disabled) {
                    transform: translateY(-2px);
                    box-shadow: 0 8px 24px rgba(16, 185, 129, 0.45);
                    background-position: 100% 0;
                }

                .wd-submit-btn:hover:not(:disabled)::before {
                    left: 100%;
                }

                .wd-submit-btn:active:not(:disabled) {
                    transform: translateY(0);
                }

                .wd-submit-btn:disabled {
                    opacity: 0.65;
                    cursor: not-allowed;
                    transform: none;
                    box-shadow: 0 4px 12px rgba(16, 185, 129, 0.15);
                }

                /* Sidebar Cards */
                .wd-sidebar-card {
                    background: white;
                    border-radius: 20px;
                    border: 1px solid var(--slate-200);
                    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
                    overflow: hidden;
                }

                .wd-sidebar-card-padded {
                    padding: 1.5rem;
                }

                .wd-sidebar-title {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    margin: 0 0 1rem 0;
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                }

                .wd-sidebar-title .material-symbols-outlined {
                    font-size: 20px;
                    color: #10b981;
                }

                /* Withdrawal Steps */
                .wd-steps {
                    display: flex;
                    flex-direction: column;
                    gap: 0.875rem;
                }

                .wd-step {
                    display: flex;
                    align-items: flex-start;
                    gap: 0.875rem;
                }

                .wd-step-number {
                    width: 32px;
                    height: 32px;
                    border-radius: 10px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    flex-shrink: 0;
                    font-size: 0.8125rem;
                    font-weight: 800;
                }

                .wd-step-number.emerald {
                    background: #dcfce7;
                    color: #16a34a;
                }

                .wd-step-number.blue {
                    background: #dbeafe;
                    color: #2563eb;
                }

                .wd-step-number.amber {
                    background: #fef3c7;
                    color: #d97706;
                }

                .wd-step-text h5 {
                    margin: 0;
                    font-size: 0.875rem;
                    font-weight: 700;
                    color: var(--slate-800);
                }

                .wd-step-text p {
                    margin: 0.125rem 0 0;
                    font-size: 0.75rem;
                    color: var(--slate-500);
                    line-height: 1.4;
                }

                /* Recent Withdrawals */
                .wd-history-item {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    padding: 0.875rem 0;
                }

                .wd-history-item+.wd-history-item {
                    border-top: 1px solid var(--slate-100);
                }

                .wd-history-left {
                    display: flex;
                    align-items: center;
                    gap: 0.75rem;
                }

                .wd-history-icon {
                    width: 36px;
                    height: 36px;
                    border-radius: 10px;
                    background: #eff6ff;
                    color: #2563eb;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    flex-shrink: 0;
                }

                .wd-history-name {
                    font-size: 0.8125rem;
                    font-weight: 600;
                    color: var(--slate-800);
                }

                .wd-history-date {
                    font-size: 0.6875rem;
                    color: var(--slate-400);
                    margin-top: 1px;
                }

                .wd-history-amount {
                    font-size: 0.875rem;
                    font-weight: 700;
                    color: var(--slate-800);
                    text-align: right;
                }

                .wd-history-status {
                    font-size: 0.6875rem;
                    font-weight: 600;
                    margin-top: 2px;
                    text-align: right;
                }

                .wd-history-status.completed {
                    color: #10b981;
                }

                .wd-history-status.pending {
                    color: #d97706;
                }

                .wd-history-empty {
                    text-align: center;
                    padding: 1.5rem 0;
                    color: var(--slate-400);
                    font-size: 0.8125rem;
                }

                /* Tip Card */
                .wd-tip-card {
                    background: linear-gradient(135deg, #064e3b, #065f46, #047857);
                    border-radius: 20px;
                    padding: 1.5rem;
                    color: white;
                    border: none;
                    box-shadow: 0 4px 14px rgba(4, 120, 87, 0.3);
                }

                .wd-tip-label {
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                    font-size: 0.6875rem;
                    font-weight: 700;
                    text-transform: uppercase;
                    letter-spacing: 0.06em;
                    color: #6ee7b7;
                    margin-bottom: 0.75rem;
                }

                .wd-tip-card p {
                    font-size: 0.8125rem;
                    color: #d1fae5;
                    line-height: 1.6;
                    margin: 0;
                }

                /* ===== Success Overlay ===== */
                .wd-success-overlay {
                    position: fixed;
                    inset: 0;
                    z-index: 2000;
                    background: rgba(255, 255, 255, 0.97);
                    backdrop-filter: blur(10px);
                    display: flex;
                    flex-direction: column;
                    align-items: center;
                    justify-content: center;
                    opacity: 0;
                    pointer-events: none;
                    transition: opacity 0.4s ease;
                }

                .wd-success-overlay.active {
                    opacity: 1;
                    pointer-events: all;
                }

                .wd-success-check-wrap {
                    width: 120px;
                    height: 120px;
                    margin-bottom: 2rem;
                    position: relative;
                }

                .wd-success-circle {
                    fill: none;
                    stroke: #10b981;
                    stroke-width: 4;
                    stroke-dasharray: 330;
                    stroke-dashoffset: 330;
                    stroke-linecap: round;
                }

                .wd-success-overlay.active .wd-success-circle {
                    animation: drawCircle 0.6s ease-out 0.1s forwards;
                }

                .wd-success-check {
                    fill: none;
                    stroke: #10b981;
                    stroke-width: 5;
                    stroke-dasharray: 60;
                    stroke-dashoffset: 60;
                    stroke-linecap: round;
                    stroke-linejoin: round;
                }

                .wd-success-overlay.active .wd-success-check {
                    animation: drawCheck 0.4s ease-out 0.6s forwards;
                }

                .wd-success-pulse {
                    position: absolute;
                    inset: -10px;
                    border-radius: 50%;
                    border: 3px solid rgba(16, 185, 129, 0.2);
                    opacity: 0;
                }

                .wd-success-overlay.active .wd-success-pulse {
                    animation: pulseRing 1s ease-out 0.8s forwards;
                }

                .wd-success-title {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.75rem;
                    font-weight: 800;
                    color: var(--slate-900);
                    margin-bottom: 0.5rem;
                    opacity: 0;
                }

                .wd-success-overlay.active .wd-success-title {
                    animation: fadeSlideUp 0.5s ease-out 0.8s forwards;
                }

                .wd-success-amount-display {
                    font-family: 'Outfit', sans-serif;
                    font-size: 2.5rem;
                    font-weight: 800;
                    color: #10b981;
                    margin-bottom: 0.5rem;
                    opacity: 0;
                }

                .wd-success-overlay.active .wd-success-amount-display {
                    animation: fadeSlideUp 0.5s ease-out 1s forwards;
                }

                .wd-success-subtitle {
                    font-size: 0.9375rem;
                    color: var(--slate-500);
                    margin-bottom: 2rem;
                    opacity: 0;
                    text-align: center;
                    line-height: 1.5;
                }

                .wd-success-overlay.active .wd-success-subtitle {
                    animation: fadeSlideUp 0.5s ease-out 1.1s forwards;
                }

                .wd-success-btn {
                    opacity: 0;
                    padding: 0.875rem 2.5rem;
                    border-radius: 14px;
                    border: 2px solid var(--slate-200);
                    background: white;
                    font-family: 'Outfit', sans-serif;
                    font-size: 0.9375rem;
                    font-weight: 700;
                    color: var(--slate-700);
                    cursor: pointer;
                    transition: all 0.2s;
                }

                .wd-success-overlay.active .wd-success-btn {
                    animation: fadeSlideUp 0.5s ease-out 1.4s forwards;
                }

                .wd-success-btn:hover {
                    border-color: #10b981;
                    color: #10b981;
                    background: #f0fdf4;
                }

                /* Confetti */
                .wd-confetti-container {
                    position: absolute;
                    top: 0;
                    left: 0;
                    width: 100%;
                    height: 100%;
                    pointer-events: none;
                    overflow: hidden;
                }

                .wd-confetti-piece {
                    position: absolute;
                    width: 10px;
                    height: 10px;
                    border-radius: 2px;
                    opacity: 0;
                }

                .wd-success-overlay.active .wd-confetti-piece {
                    animation: confettiFall 2s ease-out forwards;
                }

                /* Responsive */
                @media (max-width: 1024px) {
                    .wd-grid {
                        grid-template-columns: 1fr;
                    }
                }

                @media (max-width: 640px) {
                    .wd-hero-amount {
                        font-size: 2.5rem;
                    }

                    .wd-balance-hero {
                        padding: 2rem 1.5rem;
                    }

                    .wd-form-body {
                        padding: 1.5rem;
                    }

                    .wd-header h1 {
                        font-size: 1.5rem;
                    }

                    .wd-quick-amounts {
                        gap: 0.5rem;
                    }

                    .wd-chip {
                        padding: 0.4rem 0.75rem;
                        font-size: 0.75rem;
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

                            <!-- Page Header -->
                            <div class="wd-header wd-animate wd-animate-1">
                                <h1>Withdraw Funds <span>🏦</span></h1>
                                <p>Transfer your wallet balance directly to your linked business bank account.</p>
                            </div>

                            <div class="wd-grid">
                                <!-- Left Column — Form -->
                                <div class="wd-col">

                                    <!-- Balance Hero -->
                                    <div class="wd-balance-hero wd-animate wd-animate-2">
                                        <div class="wd-hero-shimmer"></div>
                                        <div class="wd-hero-deco wd-hero-deco-1"></div>
                                        <div class="wd-hero-deco wd-hero-deco-2"></div>
                                        <div class="wd-hero-deco wd-hero-deco-3"></div>
                                        <div class="wd-hero-inner">
                                            <div class="wd-hero-label">
                                                <span class="material-symbols-outlined"
                                                    style="font-size:18px">account_balance_wallet</span>
                                                Available to Withdraw
                                            </div>
                                            <h2 class="wd-hero-amount" id="available-balance">RM 0.00</h2>
                                            <span class="wd-hero-status">
                                                <span class="material-symbols-outlined"
                                                    style="font-size:14px">verified</span>
                                                Verified Merchant
                                            </span>
                                        </div>
                                    </div>

                                    <!-- Withdraw Form Card -->
                                    <div class="wd-form-card wd-animate wd-animate-3">
                                        <div class="wd-form-card-header">
                                            <div class="wd-form-card-header-icon">
                                                <span class="material-symbols-outlined"
                                                    style="font-size:22px">account_balance</span>
                                            </div>
                                            <div>
                                                <h3>Withdrawal Details</h3>
                                                <p>Enter your bank and amount below</p>
                                            </div>
                                        </div>

                                        <div class="wd-form-body">
                                            <form id="withdrawForm"
                                                onsubmit="event.preventDefault(); submitWithdrawal();">

                                                <!-- Bank Selection -->
                                                <div class="wd-field">
                                                    <label for="bankName">Destination Bank</label>
                                                    <div class="wd-input-wrap">
                                                        <select id="bankName" class="wd-select" required>
                                                            <option value="" disabled selected>— Select Your Bank —
                                                            </option>
                                                            <option value="Maybank">🏦 Maybank</option>
                                                            <option value="CIMB Bank">🏦 CIMB Bank</option>
                                                            <option value="Public Bank">🏦 Public Bank</option>
                                                            <option value="RHB Bank">🏦 RHB Bank</option>
                                                            <option value="Hong Leong Bank">🏦 Hong Leong Bank</option>
                                                            <option value="AmBank">🏦 AmBank</option>
                                                            <option value="Bank Islam">🏦 Bank Islam</option>
                                                            <option value="Alliance Bank">🏦 Alliance Bank</option>
                                                            <option value="Bank Rakyat">🏦 Bank Rakyat</option>
                                                            <option value="Affin Bank">🏦 Affin Bank</option>
                                                        </select>
                                                        <span
                                                            class="material-symbols-outlined wd-input-icon">account_balance</span>
                                                    </div>
                                                </div>

                                                <!-- Account Number -->
                                                <div class="wd-field">
                                                    <label for="accountNumber">Bank Account Number</label>
                                                    <div class="wd-input-wrap">
                                                        <input type="text" id="accountNumber" class="wd-input"
                                                            style="padding-left:3rem" required maxlength="20"
                                                            placeholder="e.g. 1234567890">
                                                        <span
                                                            class="material-symbols-outlined wd-input-icon">numbers</span>
                                                    </div>
                                                </div>

                                                <!-- Amount -->
                                                <div class="wd-field">
                                                    <label for="amount">Withdrawal Amount</label>
                                                    <div class="wd-input-wrap">
                                                        <span class="wd-input-prefix">RM</span>
                                                        <input type="number" id="amount" class="wd-input has-prefix"
                                                            min="10" step="0.01" required placeholder="0.00">
                                                    </div>
                                                    <div class="wd-field-hint">
                                                        <span>Minimum withdrawal: RM 10.00</span>
                                                        <a class="wd-max-link" onclick="setMaxAmount()">Max amount</a>
                                                    </div>

                                                    <!-- Quick Amount Chips -->
                                                    <div class="wd-quick-amounts">
                                                        <button type="button" class="wd-chip"
                                                            onclick="setQuickAmount(50, this)">RM 50</button>
                                                        <button type="button" class="wd-chip"
                                                            onclick="setQuickAmount(100, this)">RM 100</button>
                                                        <button type="button" class="wd-chip"
                                                            onclick="setQuickAmount(200, this)">RM 200</button>
                                                        <button type="button" class="wd-chip"
                                                            onclick="setQuickAmount(500, this)">RM 500</button>
                                                        <button type="button" class="wd-chip"
                                                            onclick="setQuickAmount(1000, this)">RM 1,000</button>
                                                    </div>
                                                </div>

                                                <!-- Info Box -->
                                                <div class="wd-info-box">
                                                    <div class="wd-info-box-icon">
                                                        <span class="material-symbols-outlined"
                                                            style="font-size:20px">info</span>
                                                    </div>
                                                    <div>
                                                        <h4>Important Information</h4>
                                                        <p>Funds will usually be credited to your bank account within
                                                            1–2 business days. Processing fees are waived for premium
                                                            merchants. Double check your account number before
                                                            submitting.</p>
                                                    </div>
                                                </div>

                                                <!-- Submit -->
                                                <button type="submit" class="wd-submit-btn" id="withdrawBtn">
                                                    <span class="material-symbols-outlined"
                                                        style="font-size:22px">account_balance</span>
                                                    Submit Withdrawal Request
                                                </button>
                                            </form>
                                        </div>
                                    </div>

                                </div>

                                <!-- Right Column — Sidebar -->
                                <div class="wd-col">

                                    <!-- How It Works -->
                                    <div class="wd-sidebar-card wd-sidebar-card-padded wd-animate wd-animate-3">
                                        <h4 class="wd-sidebar-title">
                                            <span class="material-symbols-outlined">rocket_launch</span>
                                            How It Works
                                        </h4>
                                        <div class="wd-steps">
                                            <div class="wd-step">
                                                <div class="wd-step-number emerald">1</div>
                                                <div class="wd-step-text">
                                                    <h5>Select Your Bank</h5>
                                                    <p>Choose the bank where you want to receive funds</p>
                                                </div>
                                            </div>
                                            <div class="wd-step">
                                                <div class="wd-step-number blue">2</div>
                                                <div class="wd-step-text">
                                                    <h5>Enter Amount</h5>
                                                    <p>Set the amount you want to withdraw</p>
                                                </div>
                                            </div>
                                            <div class="wd-step">
                                                <div class="wd-step-number amber">3</div>
                                                <div class="wd-step-text">
                                                    <h5>Confirmation</h5>
                                                    <p>Funds arrive within 1–2 business days</p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Recent Withdrawals -->
                                    <div class="wd-sidebar-card wd-sidebar-card-padded wd-animate wd-animate-4">
                                        <h4 class="wd-sidebar-title">
                                            <span class="material-symbols-outlined">history</span>
                                            Recent Withdrawals
                                        </h4>
                                        <div id="recent-withdrawals">
                                            <div class="wd-history-empty">
                                                <span class="material-symbols-outlined"
                                                    style="font-size:32px;display:block;margin-bottom:0.5rem;opacity:0.4">hourglass_empty</span>
                                                Loading...
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Tip Card -->
                                    <div class="wd-tip-card wd-animate wd-animate-5">
                                        <div class="wd-tip-label">
                                            <span class="material-symbols-outlined"
                                                style="font-size:16px">lightbulb</span>
                                            Pro Tip
                                        </div>
                                        <p>Withdraw during business hours (9 AM – 5 PM) for faster processing. Weekend
                                            withdrawals will be processed on the next business day.</p>
                                    </div>

                                </div>
                            </div>

                        </div>
                    </main>
                </div>
            </div>

            <!-- Success Overlay -->
            <div class="wd-success-overlay" id="wd-success-overlay">
                <div class="wd-confetti-container" id="wd-confetti-container"></div>
                <div class="wd-success-check-wrap">
                    <svg viewBox="0 0 120 120" width="120" height="120">
                        <circle class="wd-success-circle" cx="60" cy="60" r="52" />
                        <polyline class="wd-success-check" points="38,62 52,76 82,46" />
                    </svg>
                    <div class="wd-success-pulse"></div>
                </div>
                <div class="wd-success-title">Withdrawal Submitted!</div>
                <div class="wd-success-amount-display" id="wd-success-amount">RM 0.00</div>
                <div class="wd-success-subtitle">Your withdrawal is being processed.<br>Funds will arrive within 1–2
                    business days.</div>
                <button class="wd-success-btn"
                    onclick="window.location.href='${pageContext.request.contextPath}/merchant/transactions.jsp'">View
                    Transactions</button>
            </div>

            <script src="${pageContext.request.contextPath}/js/api.js?v=2?v=1.1"></script>
            <script src="${pageContext.request.contextPath}/js/app.js?v=1.1"></script>
            <script>
                document.addEventListener('DOMContentLoaded', () => {
                    if (!requireAuth('${pageContext.request.contextPath}')) return;
                    initSidebar();

                    const user = API.getUserInfo();
                    if (user && user.role !== 'Merchant') {
                        window.location.href = '${pageContext.request.contextPath}/customer/dashboard';
                        return;
                    }

                    loadBalance();
                    loadRecentWithdrawals();
                });

                // ============================
                // Load Balance
                // ============================
                async function loadBalance() {
                    try {
                        const balance = await API.get('/Merchant/balance');
                        const amt = balance.availableBalance || balance.balance || 0;
                        document.getElementById('available-balance').textContent = API.formatCurrency(amt);
                        document.getElementById('amount').max = amt;
                        window._merchantBalance = amt;
                    } catch (error) {
                        console.error('Failed to load merchant balance:', error);
                        document.getElementById('available-balance').textContent = 'RM 0.00';
                    }
                }

                // ============================
                // Load Recent Withdrawals
                // ============================
                async function loadRecentWithdrawals() {
                    const container = document.getElementById('recent-withdrawals');
                    try {
                        const transactions = await API.get('/Merchant/transactions');
                        // Filter for withdrawal / send transactions
                        const withdrawals = transactions.filter(tx => {
                            const type = (tx.type || tx.transactionType || '').toLowerCase();
                            return type === 'send' || type === 'withdrawal' || type === 'withdraw' || type === 'transfer';
                        }).slice(0, 5);

                        if (withdrawals.length === 0) {
                            container.innerHTML = `
                                <div class="wd-history-empty">
                                    <span class="material-symbols-outlined" style="font-size:32px;display:block;margin-bottom:0.5rem;opacity:0.4">receipt_long</span>
                                    No recent withdrawals
                                </div>
                            `;
                            return;
                        }

                        container.innerHTML = withdrawals.map(tx => {
                            const displayDate = formatDate(tx.timestamp || tx.transactionDate);
                            const status = tx.status || 'Completed';
                            const statusCls = status.toLowerCase() === 'completed' ? 'completed' : 'pending';
                            const bankName = tx.otherParty || tx.description || 'Bank Transfer';

                            return `
                                <div class="wd-history-item">
                                    <div class="wd-history-left">
                                        <div class="wd-history-icon">
                                            <span class="material-symbols-outlined" style="font-size:18px">account_balance</span>
                                        </div>
                                        <div>
                                            <div class="wd-history-name">\${bankName}</div>
                                            <div class="wd-history-date">\${displayDate}</div>
                                        </div>
                                    </div>
                                    <div>
                                        <div class="wd-history-amount">-\${API.formatCurrency(tx.amount)}</div>
                                        <div class="wd-history-status \${statusCls}">\${status}</div>
                                    </div>
                                </div>
                            `;
                        }).join('');
                    } catch (e) {
                        container.innerHTML = `
                            <div class="wd-history-empty">
                                <span class="material-symbols-outlined" style="font-size:32px;display:block;margin-bottom:0.5rem;opacity:0.4">receipt_long</span>
                                No recent withdrawals
                            </div>
                        `;
                    }
                }

                // ============================
                // Quick Amount Helpers
                // ============================
                function setQuickAmount(val, el) {
                    document.getElementById('amount').value = val;
                    // Update active chip state
                    document.querySelectorAll('.wd-chip').forEach(c => c.classList.remove('active'));
                    if (el) el.classList.add('active');
                }

                function setMaxAmount() {
                    const max = window._merchantBalance || 0;
                    document.getElementById('amount').value = max;
                    document.querySelectorAll('.wd-chip').forEach(c => c.classList.remove('active'));
                }

                // ============================
                // Submit Withdrawal
                // ============================
                async function submitWithdrawal() {
                    const btn = document.getElementById('withdrawBtn');
                    const originalHTML = btn.innerHTML;

                    const amtVal = parseFloat(document.getElementById('amount').value);
                    const bankVal = document.getElementById('bankName').value;
                    const accVal = document.getElementById('accountNumber').value;

                    if (!bankVal) {
                        API.showNotification('Please select a destination bank.', 'warning');
                        return;
                    }
                    if (!accVal || accVal.trim().length < 5) {
                        API.showNotification('Please enter a valid bank account number (at least 5 digits).', 'warning');
                        return;
                    }
                    if (!amtVal || amtVal < 10) {
                        API.showNotification('Minimum withdrawal amount is RM 10.00', 'warning');
                        return;
                    }
                    if (window._merchantBalance !== undefined && amtVal > window._merchantBalance) {
                        API.showNotification('Withdrawal amount exceeds your available balance.', 'warning');
                        return;
                    }

                    btn.innerHTML = '<span class="material-symbols-outlined" style="animation: spin 1s linear infinite; display:inline-block">sync</span>&nbsp;Processing...';
                    btn.disabled = true;

                    try {
                        await API.post('/Merchant/withdraw', {
                            amount: amtVal,
                            bankName: bankVal,
                            bankAccount: accVal,
                            description: 'Withdrawal to ' + bankVal
                        });

                        // Show success with amount
                        document.getElementById('wd-success-amount').textContent = API.formatCurrency(amtVal);
                        generateConfetti();
                        document.getElementById('wd-success-overlay').classList.add('active');

                    } catch (error) {
                        API.showNotification('Withdrawal failed: ' + (error.message || 'Unknown error'), 'error');
                        btn.innerHTML = originalHTML;
                        btn.disabled = false;
                    }
                }

                // ============================
                // Confetti Generator
                // ============================
                function generateConfetti() {
                    const container = document.getElementById('wd-confetti-container');
                    container.innerHTML = '';
                    const colors = ['#10b981', '#059669', '#34d399', '#6ee7b7', '#a7f3d0', '#047857', '#fbbf24', '#f59e0b', '#3b82f6', '#8b5cf6'];
                    for (let i = 0; i < 40; i++) {
                        const piece = document.createElement('div');
                        piece.className = 'wd-confetti-piece';
                        piece.style.left = Math.random() * 100 + '%';
                        piece.style.top = Math.random() * -20 + '%';
                        piece.style.background = colors[Math.floor(Math.random() * colors.length)];
                        piece.style.width = (6 + Math.random() * 8) + 'px';
                        piece.style.height = (6 + Math.random() * 8) + 'px';
                        piece.style.borderRadius = Math.random() > 0.5 ? '50%' : '2px';
                        piece.style.animationDelay = (Math.random() * 1) + 's';
                        piece.style.animationDuration = (1.5 + Math.random() * 1.5) + 's';
                        container.appendChild(piece);
                    }
                }
            </script>
        </body>

        </html>