<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% request.setAttribute("currentPage", "dashboard" ); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Merchant Dashboard - Nexus Wallet</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
            <!-- Fonts -->
            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
            <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap"
                rel="stylesheet">
            <!-- Icons -->
            <link
                href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200"
                rel="stylesheet" />
            <style>
                /* ===== Merchant Dashboard Premium Overrides ===== */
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

                @keyframes spin {
                    from {
                        transform: rotate(0deg);
                    }

                    to {
                        transform: rotate(360deg);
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

                @keyframes pulse-glow {

                    0%,
                    100% {
                        box-shadow: 0 0 0 0 rgba(16, 185, 129, 0.3);
                    }

                    50% {
                        box-shadow: 0 0 20px 4px rgba(16, 185, 129, 0.15);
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

                @keyframes overlayIn {
                    from {
                        opacity: 0;
                    }

                    to {
                        opacity: 1;
                    }
                }

                .dash-animate {
                    opacity: 0;
                    animation: fadeInUp 0.55s ease-out forwards;
                }

                .dash-animate-1 {
                    animation-delay: 0s;
                }

                .dash-animate-2 {
                    animation-delay: 0.1s;
                }

                .dash-animate-3 {
                    animation-delay: 0.18s;
                }

                .dash-animate-4 {
                    animation-delay: 0.26s;
                }

                .dash-animate-5 {
                    animation-delay: 0.34s;
                }

                .dash-animate-6 {
                    animation-delay: 0.42s;
                }

                /* Welcome Section */
                .dash-welcome {
                    margin-bottom: 2rem;
                }

                .dash-welcome-row {
                    display: flex;
                    align-items: flex-end;
                    justify-content: space-between;
                    flex-wrap: wrap;
                    gap: 0.5rem;
                }

                .dash-welcome h1 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.875rem;
                    font-weight: 800;
                    color: var(--slate-900);
                    letter-spacing: -0.03em;
                    line-height: 1.2;
                }

                .dash-welcome h1 span {
                    color: #10b981;
                }

                .dash-welcome p {
                    font-size: 0.9375rem;
                    color: var(--slate-500);
                    margin-top: 0.25rem;
                }

                .dash-date-badge {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.5rem;
                    background: white;
                    border: 1px solid var(--slate-200);
                    border-radius: 999px;
                    padding: 0.5rem 1rem;
                    font-size: 0.8125rem;
                    font-weight: 600;
                    color: var(--slate-600);
                    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
                }

                .dash-date-badge .material-symbols-outlined {
                    font-size: 16px;
                    color: #10b981;
                }

                /* Premium Merchant Balance Card — Emerald Gradient */
                .balance-card {
                    background: linear-gradient(135deg, #064e3b 0%, #047857 40%, #059669 70%, #10b981 100%);
                    border-radius: 24px;
                    padding: 2.25rem 2.5rem;
                    color: white;
                    position: relative;
                    overflow: hidden;
                    box-shadow: 0 20px 50px -12px rgba(16, 185, 129, 0.4),
                        0 0 0 1px rgba(255, 255, 255, 0.05) inset;
                }

                .balance-card::before {
                    content: '';
                    position: absolute;
                    top: -50%;
                    right: -30%;
                    width: 70%;
                    height: 200%;
                    background: radial-gradient(circle, rgba(255, 255, 255, 0.1) 0%, transparent 60%);
                    border-radius: 50%;
                }

                .balance-card::after {
                    content: '';
                    position: absolute;
                    bottom: -40%;
                    left: -15%;
                    width: 50%;
                    height: 120%;
                    background: radial-gradient(circle, rgba(255, 255, 255, 0.06) 0%, transparent 60%);
                    border-radius: 50%;
                }

                /* Animated shimmer line */
                .balance-shimmer {
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    bottom: 0;
                    background: linear-gradient(90deg, transparent 0%, rgba(255, 255, 255, 0.04) 50%, transparent 100%);
                    background-size: 1000px 100%;
                    animation: shimmer 6s linear infinite;
                    pointer-events: none;
                }

                /* Floating deco shapes */
                .balance-deco {
                    position: absolute;
                    border-radius: 50%;
                    pointer-events: none;
                    border: 1px solid rgba(255, 255, 255, 0.08);
                }

                .balance-deco-1 {
                    width: 80px;
                    height: 80px;
                    top: -20px;
                    right: 60px;
                    animation: float 4s ease-in-out infinite;
                }

                .balance-deco-2 {
                    width: 40px;
                    height: 40px;
                    bottom: 15px;
                    right: 30px;
                    animation: float 3s ease-in-out 1s infinite;
                }

                .balance-deco-3 {
                    width: 24px;
                    height: 24px;
                    top: 30px;
                    right: 120px;
                    animation: float 5s ease-in-out 0.5s infinite;
                    background: rgba(255, 255, 255, 0.05);
                }

                .balance-card-inner {
                    position: relative;
                    z-index: 2;
                    display: flex;
                    justify-content: space-between;
                    align-items: flex-end;
                }

                .balance-label {
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                    font-size: 0.875rem;
                    font-weight: 500;
                    color: rgba(255, 255, 255, 0.8);
                    margin-bottom: 0.5rem;
                    text-transform: uppercase;
                    letter-spacing: 0.05em;
                }

                .balance-total {
                    font-family: 'Outfit', sans-serif;
                    font-size: 2.75rem;
                    font-weight: 800;
                    letter-spacing: -0.03em;
                    line-height: 1;
                    margin-bottom: 0.875rem;
                }

                .balance-status {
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

                .btn-withdraw {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.5rem;
                    background: white;
                    color: #10b981;
                    font-weight: 700;
                    font-size: 0.9rem;
                    padding: 0.8rem 1.75rem;
                    border-radius: 14px;
                    border: none;
                    cursor: pointer;
                    box-shadow: 0 4px 14px rgba(0, 0, 0, 0.12), 0 0 0 1px rgba(16, 185, 129, 0.1);
                    transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
                    font-family: inherit;
                    flex-shrink: 0;
                }

                .btn-withdraw:hover {
                    transform: translateY(-3px) scale(1.02);
                    box-shadow: 0 8px 24px rgba(0, 0, 0, 0.18);
                    color: #059669;
                }

                /* Stats Row Upgrade */
                .stats-row {
                    display: grid;
                    grid-template-columns: repeat(3, 1fr);
                    gap: 1.25rem;
                    perspective: 1000px;
                }

                .stat-card {
                    background: linear-gradient(145deg, #ffffff 0%, #f8fafc 100%);
                    border-radius: 20px;
                    padding: 1.5rem;
                    border: 1px solid rgba(226, 232, 240, 0.8);
                    position: relative;
                    overflow: hidden;
                    box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.02), 0 2px 4px -1px rgba(0, 0, 0, 0.02), 0 0 0 1px rgba(255, 255, 255, 0.5) inset;
                    transition: all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
                    transform-style: preserve-3d;
                    display: flex;
                    flex-direction: column;
                    justify-content: space-between;
                }

                .stat-card::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 3px;
                    background: linear-gradient(90deg, #10b981 0%, #6ee7b7 100%);
                    opacity: 0;
                    transition: opacity 0.3s;
                }

                .stat-card::after {
                    content: '';
                    position: absolute;
                    top: -50%;
                    left: -50%;
                    width: 200%;
                    height: 200%;
                    background: radial-gradient(circle at 50% 50%, rgba(16, 185, 129, 0.1) 0%, transparent 50%);
                    opacity: 0;
                    transition: opacity 0.4s;
                    pointer-events: none;
                }

                .stat-card:hover {
                    transform: translateY(-6px) rotateX(2deg);
                    box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.12), 0 0 0 1px rgba(255, 255, 255, 0.5) inset, 0 0 30px rgba(16, 185, 129, 0.15);
                }

                .stat-card:hover::before,
                .stat-card:hover::after {
                    opacity: 1;
                }

                .stat-card-header {
                    display: flex;
                    align-items: flex-start;
                    justify-content: space-between;
                    margin-bottom: 1rem;
                    position: relative;
                    z-index: 1;
                }

                .stat-icon {
                    width: 52px;
                    height: 52px;
                    border-radius: 16px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 26px;
                    position: relative;
                    overflow: hidden;
                    transition: all 0.3s;
                    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
                }

                .stat-card:hover .stat-icon {
                    transform: scale(1.1) translateZ(20px);
                    box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
                }

                .stat-icon::before {
                    content: '';
                    position: absolute;
                    inset: 0;
                    opacity: 0.2;
                    transition: opacity 0.3s;
                }

                .stat-card:hover .stat-icon::before {
                    opacity: 0.3;
                }

                .stat-icon-emerald {
                    background: linear-gradient(135deg, #dcfce7 0%, #bbf7d0 100%);
                    color: #16a34a;
                }

                .stat-icon-emerald::before {
                    background: radial-gradient(circle at 30% 30%, #22c55e 0%, transparent 70%);
                }

                .stat-icon-blue {
                    background: linear-gradient(135deg, #eff6ff 0%, #dbeafe 100%);
                    color: #2563eb;
                }

                .stat-icon-blue::before {
                    background: radial-gradient(circle at 30% 30%, #3b82f6 0%, transparent 70%);
                }

                .stat-icon-amber {
                    background: linear-gradient(135deg, #fffbeb 0%, #fde68a 100%);
                    color: #d97706;
                }

                .stat-icon-amber::before {
                    background: radial-gradient(circle at 30% 30%, #f59e0b 0%, transparent 70%);
                }

                .stat-icon-purple {
                    background: linear-gradient(135deg, #faf5ff 0%, #f3e8ff 100%);
                    color: #9333ea;
                }

                .stat-icon-purple::before {
                    background: radial-gradient(circle at 30% 30%, #a855f7 0%, transparent 70%);
                }

                /* Amount Display */
                .stat-body {
                    margin-top: 0.5rem;
                    position: relative;
                    z-index: 1;
                }

                .stat-label {
                    font-size: 0.8125rem;
                    font-weight: 600;
                    color: #64748b;
                    text-transform: uppercase;
                    letter-spacing: 0.04em;
                    margin-bottom: 0.5rem;
                    transition: color 0.3s;
                }

                .stat-card:hover .stat-label {
                    color: #475569;
                }

                .stat-value {
                    font-family: 'Outfit', sans-serif;
                    font-size: 2rem;
                    font-weight: 800;
                    letter-spacing: -0.02em;
                    line-height: 1.1;
                    transition: all 0.3s;
                    background: linear-gradient(135deg, #0f172a 0%, #334155 100%);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                    background-clip: text;
                }

                .stat-card:hover .stat-value {
                    transform: translateZ(25px);
                    background: linear-gradient(135deg, #10b981 0%, #0f172a 100%);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                    background-clip: text;
                }

                /* Quick Actions Upgrade */
                .qa-grid {
                    display: grid;
                    grid-template-columns: repeat(4, 1fr);
                    gap: 1rem;
                }

                .qa-card {
                    display: flex;
                    flex-direction: column;
                    align-items: center;
                    justify-content: center;
                    gap: 0.875rem;
                    padding: 1.5rem 1rem;
                    border-radius: 20px;
                    background: linear-gradient(145deg, #ffffff 0%, #f8fafc 100%);
                    border: 1px solid rgba(226, 232, 240, 0.8);
                    cursor: pointer;
                    transition: all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
                    box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.02), 0 2px 4px -1px rgba(0, 0, 0, 0.02);
                    position: relative;
                    overflow: hidden;
                    transform-style: preserve-3d;
                }

                .qa-card::before {
                    content: '';
                    position: absolute;
                    inset: 0;
                    border-radius: 20px;
                    padding: 1.5px;
                    background: linear-gradient(135deg, var(--qa-gradient-start, transparent) 0%, var(--qa-gradient-end, transparent) 100%);
                    -webkit-mask: linear-gradient(#fff 0 0) content-box, linear-gradient(#fff 0 0);
                    -webkit-mask-composite: xor;
                    mask: linear-gradient(#fff 0 0) content-box, linear-gradient(#fff 0 0);
                    mask-composite: exclude;
                    opacity: 0;
                    transition: opacity 0.3s;
                }

                .qa-card:hover {
                    transform: translateY(-6px) scale(1.02);
                    box-shadow: 0 20px 40px -12px rgba(0, 0, 0, 0.1), 0 0 0 1px rgba(255, 255, 255, 0.5) inset;
                }

                .qa-card:hover::before {
                    opacity: 1;
                }

                .qa-card:active {
                    transform: translateY(-2px) scale(0.98);
                }

                /* QA Card Gradients */
                .qa-card:nth-child(1) {
                    --qa-gradient-start: #22c55e;
                    --qa-gradient-end: #10b981;
                }

                .qa-card:nth-child(2) {
                    --qa-gradient-start: #0ea5e9;
                    --qa-gradient-end: #0284c7;
                }

                .qa-card:nth-child(3) {
                    --qa-gradient-start: #3b82f6;
                    --qa-gradient-end: #6366f1;
                }

                .qa-card:nth-child(4) {
                    --qa-gradient-start: #f59e0b;
                    --qa-gradient-end: #d97706;
                }

                .qa-icon {
                    width: 56px;
                    height: 56px;
                    border-radius: 16px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 26px;
                    transition: all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
                    position: relative;
                    overflow: hidden;
                }

                .qa-icon::before {
                    content: '';
                    position: absolute;
                    inset: 0;
                    opacity: 0;
                    transition: opacity 0.3s;
                }

                .qa-icon-emerald {
                    background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%);
                    color: #16a34a;
                }

                .qa-icon-emerald::before {
                    background: radial-gradient(circle at 30% 30%, #22c55e 0%, transparent 70%);
                }

                .qa-icon-teal {
                    background: linear-gradient(135deg, #f0fdfa 0%, #ccfbf1 100%);
                    color: #0d9488;
                }

                .qa-icon-teal::before {
                    background: radial-gradient(circle at 30% 30%, #14b8a6 0%, transparent 70%);
                }

                .qa-icon-blue {
                    background: linear-gradient(135deg, #eff6ff 0%, #dbeafe 100%);
                    color: #2563eb;
                }

                .qa-icon-blue::before {
                    background: radial-gradient(circle at 30% 30%, #3b82f6 0%, transparent 70%);
                }

                .qa-icon-amber {
                    background: linear-gradient(135deg, #fffbeb 0%, #fef3c7 100%);
                    color: #d97706;
                }

                .qa-icon-amber::before {
                    background: radial-gradient(circle at 30% 30%, #f59e0b 0%, transparent 70%);
                }

                .qa-card:hover .qa-icon {
                    transform: scale(1.1);
                    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
                }

                .qa-card:hover .qa-icon::before {
                    opacity: 0.2;
                }

                .qa-card:hover .qa-icon-emerald {
                    background: linear-gradient(135deg, #16a34a 0%, #22c55e 100%);
                    color: white;
                }

                .qa-card:hover .qa-icon-teal {
                    background: linear-gradient(135deg, #0d9488 0%, #14b8a6 100%);
                    color: white;
                }

                .qa-card:hover .qa-icon-blue {
                    background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);
                    color: white;
                }

                .qa-card:hover .qa-icon-amber {
                    background: linear-gradient(135deg, #d97706 0%, #f59e0b 100%);
                    color: white;
                }

                .qa-card-label {
                    font-size: 0.875rem;
                    font-weight: 600;
                    color: #475569;
                    transition: color 0.3s;
                }

                .qa-card:hover .qa-card-label {
                    color: #0f172a;
                }

                /* Dash Cards Upgrade */
                .dash-card {
                    background: white;
                    border-radius: 16px;
                    border: 1px solid var(--slate-200);
                    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
                    overflow: hidden;
                }

                .dash-card-header {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    padding: 1.25rem 1.5rem;
                    border-bottom: 1px solid var(--slate-100);
                }

                .dash-card-header h3 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    margin: 0;
                }

                .dash-card-padded {
                    padding: 1.5rem;
                }

                .dash-section-title {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    margin-bottom: 1rem;
                }

                /* Info Rows */
                .info-row {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    padding: 0.75rem 0;
                }

                .info-row+.info-row {
                    border-top: 1px solid var(--slate-100);
                }

                .info-label {
                    font-size: 0.875rem;
                    color: var(--slate-500);
                    font-weight: 500;
                }

                .info-value {
                    font-size: 0.875rem;
                    font-weight: 700;
                    color: var(--slate-900);
                }

                .info-value.status-active {
                    color: #10b981;
                }

                /* Tip Card */
                .tip-card {
                    background: linear-gradient(135deg, #064e3b, #065f46, #047857);
                    border-radius: 16px;
                    padding: 1.5rem;
                    color: white;
                    border: none;
                }

                .tip-card-label {
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                    font-size: 0.75rem;
                    font-weight: 700;
                    text-transform: uppercase;
                    letter-spacing: 0.05em;
                    color: #6ee7b7;
                    margin-bottom: 0.75rem;
                }

                .tip-card p {
                    font-size: 0.875rem;
                    color: #d1fae5;
                    line-height: 1.6;
                    margin: 0;
                }

                /* Transaction Rows Upgrade */
                .tx-row {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    padding: 1rem 1.5rem;
                    border-bottom: 1px solid var(--slate-100);
                    transition: all 0.25s ease;
                    border-left: 3px solid transparent;
                    background: white;
                }

                .tx-row:last-child {
                    border-bottom: none;
                }

                .tx-row:hover {
                    background: #f8fafc;
                    border-left-color: #10b981;
                    padding-left: 1.75rem;
                }

                .tx-left {
                    display: flex;
                    align-items: center;
                    gap: 1rem;
                }

                .tx-icon {
                    width: 44px;
                    height: 44px;
                    border-radius: 12px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    flex-shrink: 0;
                    transition: transform 0.3s cubic-bezier(0.16, 1, 0.3, 1);
                }

                .tx-row:hover .tx-icon {
                    transform: scale(1.1);
                }

                .tx-name {
                    font-size: 0.875rem;
                    font-weight: 600;
                    color: var(--slate-900);
                }

                .tx-desc {
                    font-size: 0.75rem;
                    color: var(--slate-500);
                }

                .tx-amount {
                    font-size: 0.875rem;
                    font-weight: 700;
                    text-align: right;
                }

                .tx-amount.positive {
                    color: #10b981;
                }

                .tx-amount.negative {
                    color: var(--slate-700);
                }

                .tx-status {
                    font-size: 0.6875rem;
                    font-weight: 600;
                    text-transform: uppercase;
                    letter-spacing: 0.03em;
                    text-align: right;
                }

                .tx-status.completed {
                    color: #10b981;
                }

                .tx-status.pending {
                    color: #d97706;
                }

                .tx-status.failed {
                    color: #ef4444;
                }

                /* Dash Layout */
                .dash-grid {
                    display: grid;
                    grid-template-columns: 1.6fr 1fr;
                    gap: 1.5rem;
                }

                .dash-col {
                    display: flex;
                    flex-direction: column;
                    gap: 1.5rem;
                }

                .link-primary {
                    color: #10b981;
                    font-weight: 600;
                    font-size: 0.875rem;
                    text-decoration: none;
                }

                .link-primary:hover {
                    text-decoration: underline;
                }

                /* ===== WITHDRAW MODAL ===== */
                .modal-overlay {
                    display: none;
                    position: fixed;
                    inset: 0;
                    background: rgba(0, 0, 0, 0.55);
                    backdrop-filter: blur(4px);
                    z-index: 9999;
                    align-items: center;
                    justify-content: center;
                    padding: 1rem;
                }

                .modal-overlay.active {
                    display: flex;
                    animation: overlayIn 0.2s ease-out;
                }

                .modal-box {
                    background: white;
                    border-radius: 24px;
                    width: 100%;
                    max-width: 460px;
                    box-shadow: 0 25px 60px -10px rgba(0, 0, 0, 0.3);
                    overflow: hidden;
                    animation: modalIn 0.3s cubic-bezier(0.16, 1, 0.3, 1);
                }

                .modal-header {
                    background: #10b981;
                    padding: 1.5rem 2rem;
                    color: white;
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                }

                .modal-header h2 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.25rem;
                    font-weight: 800;
                    margin: 0;
                    letter-spacing: -0.02em;
                }

                .modal-header-sub {
                    font-size: 0.8125rem;
                    color: rgba(255, 255, 255, 0.8);
                    margin-top: 0.2rem;
                }

                .modal-close {
                    width: 32px;
                    height: 32px;
                    border-radius: 50%;
                    background: rgba(255, 255, 255, 0.2);
                    border: none;
                    color: white;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    cursor: pointer;
                    font-size: 18px;
                    transition: background 0.2s;
                    flex-shrink: 0;
                }

                .modal-close:hover {
                    background: rgba(255, 255, 255, 0.35);
                }

                .modal-body {
                    padding: 1.75rem 2rem;
                }

                .modal-balance-display {
                    background: #ecfdf5;
                    border-radius: 12px;
                    border: 1px solid #bbf7d0;
                    padding: 1rem 1.25rem;
                    display: flex;
                    align-items: center;
                    gap: 1rem;
                    margin-bottom: 1.5rem;
                }

                .modal-balance-display .bal-icon {
                    width: 48px;
                    height: 48px;
                    border-radius: 12px;
                    background: #10b981;
                    color: white;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    flex-shrink: 0;
                }

                .modal-balance-label {
                    font-size: 0.75rem;
                    font-weight: 700;
                    color: #059669;
                    text-transform: uppercase;
                    letter-spacing: 0.05em;
                }

                .modal-balance-amount {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.5rem;
                    font-weight: 800;
                    color: #064e3b;
                    letter-spacing: -0.02em;
                    line-height: 1.2;
                }

                .modal-field {
                    margin-bottom: 1.25rem;
                }

                .modal-field label {
                    display: block;
                    font-size: 0.8125rem;
                    font-weight: 700;
                    color: var(--slate-700);
                    margin-bottom: 0.5rem;
                }

                .modal-field input,
                .modal-field select {
                    width: 100%;
                    box-sizing: border-box;
                    padding: 0.875rem 1rem;
                    border: 1.5px solid var(--slate-200);
                    border-radius: 12px;
                    font-family: 'Outfit', sans-serif;
                    font-size: 0.9375rem;
                    background: #f8fafc;
                    color: var(--slate-900);
                    transition: all 0.2s;
                    outline: none;
                }

                .modal-field input:focus,
                .modal-field select:focus {
                    border-color: #10b981;
                    background: white;
                    box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.12);
                }

                .modal-field .field-hint {
                    font-size: 0.75rem;
                    color: var(--slate-400);
                    margin-top: 0.35rem;
                }

                .amount-input-wrap {
                    position: relative;
                }

                .amount-input-wrap input {
                    padding-left: 3.25rem;
                }

                .amount-prefix {
                    position: absolute;
                    left: 1rem;
                    top: 50%;
                    transform: translateY(-50%);
                    font-size: 0.9375rem;
                    font-weight: 700;
                    color: #10b981;
                    pointer-events: none;
                }

                .quick-amounts {
                    display: flex;
                    gap: 0.75rem;
                    flex-wrap: wrap;
                    margin-top: 0.75rem;
                }

                .quick-amt-btn {
                    background: #f0fdf4;
                    color: #059669;
                    border: 1px solid #bbf7d0;
                    border-radius: 6px;
                    padding: 0.4rem 1rem;
                    font-size: 0.8125rem;
                    font-weight: 700;
                    cursor: pointer;
                    font-family: 'Outfit', sans-serif;
                    transition: all 0.2s;
                }

                .quick-amt-btn:hover {
                    background: #10b981;
                    color: white;
                    border-color: #10b981;
                }

                .modal-footer {
                    padding: 0 2rem 1.75rem;
                }

                .btn-modal-submit {
                    width: 100%;
                    background: #10b981;
                    color: white;
                    border: none;
                    padding: 1rem;
                    border-radius: 12px;
                    font-family: 'Outfit', sans-serif;
                    font-size: 1rem;
                    font-weight: 800;
                    cursor: pointer;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    gap: 0.5rem;
                    box-shadow: 0 4px 14px rgba(16, 185, 129, 0.25);
                    transition: all 0.25s;
                }

                .btn-modal-submit:hover:not(:disabled) {
                    transform: translateY(-2px);
                    box-shadow: 0 8px 24px rgba(16, 185, 129, 0.4);
                }

                .btn-modal-submit:disabled {
                    opacity: 0.7;
                    cursor: not-allowed;
                }

                .modal-success-box {
                    display: none;
                    text-align: center;
                    padding: 2rem;
                }

                .modal-success-icon {
                    width: 70px;
                    height: 70px;
                    border-radius: 50%;
                    background: linear-gradient(135deg, #10b981, #059669);
                    color: white;
                    font-size: 36px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    margin: 0 auto 1rem auto;
                    box-shadow: 0 10px 24px rgba(16, 185, 129, 0.3);
                }

                .modal-success-title {
                    font-size: 1.25rem;
                    font-weight: 800;
                    color: var(--slate-900);
                    margin-bottom: 0.5rem;
                }

                .modal-success-sub {
                    font-size: 0.9rem;
                    color: var(--slate-500);
                }

                /* Responsive */
                @media (max-width: 1024px) {
                    .dash-grid {
                        grid-template-columns: 1fr;
                    }

                    .qa-grid {
                        grid-template-columns: repeat(2, 1fr);
                    }

                    .stats-row {
                        grid-template-columns: 1fr;
                    }
                }

                @media (max-width: 600px) {
                    .balance-total {
                        font-size: 2rem;
                    }

                    .balance-card-inner {
                        flex-direction: column;
                        align-items: flex-start;
                        gap: 1.25rem;
                    }

                    .btn-withdraw {
                        width: 100%;
                        justify-content: center;
                    }

                    .qa-grid {
                        grid-template-columns: repeat(2, 1fr);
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

                            <!-- Welcome -->
                            <div class="dash-welcome dash-animate dash-animate-1">
                                <div class="dash-welcome-row">
                                    <div>
                                        <h1>Welcome back, <span><span id="welcome-name">Merchant</span>! 🏪</span></h1>
                                        <p>Here's an overview of your business performance today.</p>
                                    </div>
                                    <div class="dash-date-badge">
                                        <span class="material-symbols-outlined">calendar_today</span>
                                        <span id="current-date-display">Today</span>
                                    </div>
                                </div>
                            </div>

                            <!-- Stats Row -->
                            <div class="stats-row dash-animate dash-animate-2" style="margin-bottom: 1.5rem;">
                                <!-- Today's Sales -->
                                <div class="stat-card income">
                                    <div class="stat-card-header">
                                        <div class="stat-icon-wrap">
                                            <div class="stat-icon stat-icon-emerald">
                                                <span class="material-symbols-outlined">trending_up</span>
                                            </div>
                                        </div>
                                        <div class="stat-trend up">
                                            <span class="material-symbols-outlined">arrow_upward</span>
                                            Today
                                        </div>
                                    </div>
                                    <svg class="stat-sparkline" viewBox="0 0 100 40">
                                        <defs>
                                            <linearGradient id="incomeGradient" x1="0%" y1="0%" x2="100%" y2="0%">
                                                <stop offset="0%" stop-color="#22c55e" stop-opacity="0.3" />
                                                <stop offset="50%" stop-color="#22c55e" />
                                                <stop offset="100%" stop-color="#16a34a" />
                                            </linearGradient>
                                        </defs>
                                        <path d="M0,35 Q10,30 20,32 T40,20 T60,25 T80,10 T100,5"
                                            stroke="url(#incomeGradient)" />
                                    </svg>
                                    <div class="stat-body">
                                        <div class="stat-label">Today's Sales</div>
                                        <div class="stat-value" id="today-sales">RM 0.00</div>
                                    </div>
                                </div>

                                <!-- Total Transactions -->
                                <div class="stat-card savings">
                                    <div class="stat-card-header">
                                        <div class="stat-icon-wrap">
                                            <div class="stat-icon stat-icon-blue">
                                                <span class="material-symbols-outlined">receipt_long</span>
                                            </div>
                                        </div>
                                        <div class="stat-trend up"
                                            style="background: rgba(59, 130, 246, 0.15); color: #2563eb; border-color: rgba(59, 130, 246, 0.2)">
                                            <span class="material-symbols-outlined">bar_chart</span>
                                            Total
                                        </div>
                                    </div>
                                    <svg class="stat-sparkline" viewBox="0 0 100 40">
                                        <defs>
                                            <linearGradient id="savingsGradient" x1="0%" y1="0%" x2="100%" y2="0%">
                                                <stop offset="0%" stop-color="#3b82f6" stop-opacity="0.3" />
                                                <stop offset="50%" stop-color="#3b82f6" />
                                                <stop offset="100%" stop-color="#2563eb" />
                                            </linearGradient>
                                        </defs>
                                        <path d="M0,25 Q15,30 25,20 T50,15 T75,25 T100,10"
                                            stroke="url(#savingsGradient)" />
                                    </svg>
                                    <div class="stat-body">
                                        <div class="stat-label">Total Transactions</div>
                                        <div class="stat-value" id="total-txCount">—</div>
                                    </div>
                                </div>

                                <!-- Active Payment Codes -->
                                <div class="stat-card"
                                    style="--card-accent: #f59e0b; --card-accent-light: #fde68a; --card-accent-glow: rgba(245, 158, 11, 0.2);">
                                    <div class="stat-card-header">
                                        <div class="stat-icon-wrap">
                                            <div class="stat-icon stat-icon-amber">
                                                <span class="material-symbols-outlined">qr_code_2</span>
                                            </div>
                                        </div>
                                        <div class="stat-trend"
                                            style="background: rgba(245, 158, 11, 0.15); color: #d97706; border-color: rgba(245, 158, 11, 0.2)">
                                            <span class="material-symbols-outlined">bolt</span>
                                            Active
                                        </div>
                                    </div>
                                    <svg class="stat-sparkline" viewBox="0 0 100 40">
                                        <defs>
                                            <linearGradient id="amberGradient" x1="0%" y1="0%" x2="100%" y2="0%">
                                                <stop offset="0%" stop-color="#f59e0b" stop-opacity="0.3" />
                                                <stop offset="50%" stop-color="#f59e0b" />
                                                <stop offset="100%" stop-color="#d97706" />
                                            </linearGradient>
                                        </defs>
                                        <path d="M0,30 Q20,35 40,25 T60,20 T80,15 T100,20"
                                            stroke="url(#amberGradient)" />
                                    </svg>
                                    <div class="stat-body">
                                        <div class="stat-label">Active Payment Codes</div>
                                        <div class="stat-value" id="active-codes">—</div>
                                    </div>
                                </div>
                            </div>

                            <div class="dash-grid">
                                <!-- Left Column -->
                                <div class="dash-col">

                                    <!-- Balance Card -->
                                    <div class="balance-card dash-animate dash-animate-3">
                                        <div class="balance-shimmer"></div>
                                        <div class="balance-deco balance-deco-1"></div>
                                        <div class="balance-deco balance-deco-2"></div>
                                        <div class="balance-deco balance-deco-3"></div>

                                        <div class="balance-card-inner">
                                            <div>
                                                <div class="balance-label">
                                                    <span class="material-symbols-outlined"
                                                        style="font-size:18px">account_balance_wallet</span>
                                                    Merchant Balance (MYR)
                                                </div>
                                                <h2 id="balance-amount" class="balance-total">RM 0.00</h2>
                                                <span class="balance-status">
                                                    <span class="material-symbols-outlined"
                                                        style="font-size:14px">verified</span>
                                                    Verified Merchant
                                                </span>
                                            </div>
                                            <button class="btn-withdraw" onclick="openWithdrawModal()">
                                                <span class="material-symbols-outlined"
                                                    style="font-size:20px">account_balance</span>
                                                Withdraw
                                            </button>
                                        </div>
                                    </div>

                                    <!-- Quick Actions -->
                                    <div class="dash-animate dash-animate-4">
                                        <h3 class="dash-section-title">Quick Actions</h3>
                                        <div class="qa-grid">
                                            <div class="qa-card" onclick="openPaymentCodeModal()">
                                                <div class="qa-icon qa-icon-emerald">
                                                    <span class="material-symbols-outlined">qr_code_2</span>
                                                </div>
                                                <span class="qa-card-label">Payment Codes</span>
                                            </div>
                                            <div class="qa-card" onclick="openWithdrawModal()">
                                                <div class="qa-icon qa-icon-teal">
                                                    <span class="material-symbols-outlined">account_balance</span>
                                                </div>
                                                <span class="qa-card-label">Withdraw</span>
                                            </div>
                                            <div class="qa-card" onclick="openTransactionsModal()">
                                                <div class="qa-icon qa-icon-blue">
                                                    <span class="material-symbols-outlined">history</span>
                                                </div>
                                                <span class="qa-card-label">Transactions</span>
                                            </div>
                                            <div class="qa-card" onclick="openSettingsModal()">
                                                <div class="qa-icon qa-icon-amber">
                                                    <span class="material-symbols-outlined">settings</span>
                                                </div>
                                                <span class="qa-card-label">Settings</span>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Recent Transactions -->
                                    <div class="dash-card dash-animate dash-animate-5">
                                        <div class="dash-card-header">
                                            <h3>Recent Transactions</h3>
                                            <a href="${pageContext.request.contextPath}/merchant/transactions.jsp"
                                                class="link-primary">View All</a>
                                        </div>
                                        <div id="recent-transactions">
                                            <div style="padding:2.5rem;text-align:center;color:var(--slate-400);">
                                                <span class="material-symbols-outlined"
                                                    style="font-size:40px;display:block;margin-bottom:0.5rem;opacity:0.5">hourglass_empty</span>
                                                <span style="font-size:0.875rem;">Loading transactions...</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Right Column -->
                                <div class="dash-col dash-animate dash-animate-6">

                                    <!-- Merchant Info -->
                                    <div class="dash-card dash-card-padded">
                                        <h3 class="dash-section-title">Merchant Info</h3>
                                        <div class="info-row">
                                            <span class="info-label">Business Name</span>
                                            <span id="info-business-name" class="info-value">Loading...</span>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">Account Type</span>
                                            <span class="info-value">Merchant</span>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">Email</span>
                                            <span id="info-email" class="info-value">—</span>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">Status</span>
                                            <span class="info-value status-active">Active</span>
                                        </div>
                                    </div>

                                    <!-- Revenue Summary -->
                                    <div class="dash-card dash-card-padded">
                                        <h3 class="dash-section-title">Revenue Summary</h3>
                                        <div class="info-row">
                                            <span class="info-label">This Month</span>
                                            <span id="revenue-month" class="info-value">RM 0.00</span>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">Total Revenue</span>
                                            <span id="revenue-total" class="info-value">RM 0.00</span>
                                        </div>
                                    </div>

                                    <!-- Quick Tip -->
                                    <div class="tip-card">
                                        <div class="tip-card-label">
                                            <span class="material-symbols-outlined"
                                                style="font-size:18px">lightbulb</span>
                                            Business Tip
                                        </div>
                                        <p>Generate dynamic QR payment codes to let customers pay instantly. Track all
                                            incoming sales in real-time from your transactions page.</p>
                                    </div>
                                </div>
                            </div>
                        </div>

                </div>
                </main>
            </div>
            </div>

            <!-- CSS for History Modal -->
            <style>
                /* History modal transaction list */
                .history-list {
                    max-height: 400px;
                    overflow-y: auto;
                }

                .history-item {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    padding: 0.875rem 0;
                    gap: 0.75rem;
                }

                .history-item+.history-item {
                    border-top: 1px solid var(--slate-100);
                }

                .history-left {
                    display: flex;
                    align-items: center;
                    gap: 0.75rem;
                }

                .history-icon {
                    width: 40px;
                    height: 40px;
                    border-radius: 10px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    flex-shrink: 0;
                }

                .history-name {
                    font-size: 0.875rem;
                    font-weight: 600;
                    color: var(--slate-900);
                }

                .history-desc {
                    font-size: 0.75rem;
                    color: var(--slate-500);
                    margin-top: 2px;
                }

                .history-amount {
                    font-size: 0.875rem;
                    font-weight: 700;
                    text-align: right;
                    white-space: nowrap;
                }

                .history-date {
                    font-size: 0.6875rem;
                    color: var(--slate-400);
                    text-align: right;
                    margin-top: 2px;
                }

                .history-empty {
                    text-align: center;
                    padding: 3rem 1rem;
                    color: var(--slate-400);
                }

                .history-view-all {
                    display: block;
                    width: 100%;
                    text-align: center;
                    margin-top: 1rem;
                    padding: 0.75rem;
                    border-radius: 12px;
                    border: 2px solid var(--slate-200);
                    background: white;
                    font-family: 'Outfit', sans-serif;
                    font-size: 0.875rem;
                    font-weight: 700;
                    color: var(--primary);
                    cursor: pointer;
                    transition: all 0.2s;
                }

                .history-view-all:hover {
                    border-color: var(--primary);
                    background: #eff6ff;
                }
            </style>

            <!-- ===== WITHDRAW MODAL ===== -->
            <div class="modal-overlay" id="withdrawModal" onclick="handleOverlayClick(event)">
                <div class="modal-box" id="withdrawModalBox">

                    <!-- Header -->
                    <div class="modal-header">
                        <div>
                            <h2>Withdraw Funds</h2>
                            <div class="modal-header-sub">Transfer your merchant balance to your bank account</div>
                        </div>
                        <button class="modal-close" onclick="closeWithdrawModal()" aria-label="Close">
                            <span class="material-symbols-outlined" style="font-size:20px">close</span>
                        </button>
                    </div>

                    <!-- Form Body -->
                    <div class="modal-body" id="withdrawFormBody">

                        <!-- Live Balance Display -->
                        <div class="modal-balance-display">
                            <div class="bal-icon">
                                <span class="material-symbols-outlined"
                                    style="font-size:22px">account_balance_wallet</span>
                            </div>
                            <div>
                                <div class="modal-balance-label">Available Balance</div>
                                <div class="modal-balance-amount" id="modal-balance">RM 0.00</div>
                            </div>
                        </div>

                        <!-- Amount Field -->
                        <div class="modal-field">
                            <label for="wd-amount">Withdrawal Amount</label>
                            <div class="amount-input-wrap">
                                <span class="amount-prefix">RM</span>
                                <input type="number" id="wd-amount" placeholder="0.00" min="10" step="0.01">
                            </div>
                            <div class="field-hint">Minimum withdrawal: RM 10.00</div>
                            <div class="quick-amounts">
                                <button class="quick-amt-btn" onclick="setAmount(50)">RM 50</button>
                                <button class="quick-amt-btn" onclick="setAmount(100)">RM 100</button>
                                <button class="quick-amt-btn" onclick="setAmount(200)">RM 200</button>
                                <button class="quick-amt-btn" onclick="setAmount(500)">RM 500</button>
                            </div>
                        </div>

                        <!-- Bank Selection -->
                        <div class="modal-field">
                            <label for="wd-bank">Destination Bank</label>
                            <select id="wd-bank">
                                <option value="">— Select Bank —</option>
                                <option value="Maybank">Maybank</option>
                                <option value="CIMB Bank">CIMB Bank</option>
                                <option value="Public Bank">Public Bank</option>
                                <option value="RHB Bank">RHB Bank</option>
                                <option value="Hong Leong Bank">Hong Leong Bank</option>
                                <option value="AmBank">AmBank</option>
                                <option value="Bank Islam">Bank Islam</option>
                                <option value="Alliance Bank">Alliance Bank</option>
                                <option value="Bank Rakyat">Bank Rakyat</option>
                                <option value="Affin Bank">Affin Bank</option>
                            </select>
                        </div>

                        <!-- Account Number -->
                        <div class="modal-field">
                            <label for="wd-account">Bank Account Number</label>
                            <input type="text" id="wd-account" placeholder="e.g. 1234567890" maxlength="20">
                            <div class="field-hint">Enter your bank account number</div>
                        </div>

                    </div>

                    <!-- Success State (hidden initially) -->
                    <div class="modal-success-box" id="withdrawSuccessBox">
                        <div class="modal-success-icon">
                            <span class="material-symbols-outlined">check</span>
                        </div>
                        <div class="modal-success-title">Withdrawal Requested!</div>
                        <div class="modal-success-sub">Your withdrawal is being processed.<br>Funds will arrive within
                            1–3 business days.</div>
                    </div>

                    <!-- Footer -->
                    <div class="modal-footer" id="withdrawModalFooter">
                        <button class="btn-modal-submit" id="withdrawSubmitBtn" onclick="submitWithdrawModal()">
                            <span class="material-symbols-outlined" style="font-size:20px">account_balance</span>
                            Confirm Withdrawal
                        </button>
                    </div>

                </div>
            </div>

            <style>
                @keyframes qrModalDropIn {
                    0% {
                        opacity: 0;
                        transform: scale(0.9) translateY(-20px);
                    }

                    100% {
                        opacity: 1;
                        transform: scale(1) translateY(0);
                    }
                }

                @keyframes qrPulseGlow {
                    0% {
                        box-shadow: 0 0 0 0 rgba(16, 185, 129, 0.2);
                    }

                    70% {
                        box-shadow: 0 0 0 20px rgba(16, 185, 129, 0);
                    }

                    100% {
                        box-shadow: 0 0 0 0 rgba(16, 185, 129, 0);
                    }
                }

                @keyframes qrCheckPop {
                    0% {
                        transform: scale(0);
                        opacity: 0;
                    }

                    60% {
                        transform: scale(1.2);
                        opacity: 1;
                    }

                    100% {
                        transform: scale(1);
                        opacity: 1;
                    }
                }

                .qr-premium-modal {
                    animation: qrModalDropIn 0.5s cubic-bezier(0.16, 1, 0.3, 1) forwards;
                    padding: 0;
                    overflow: hidden;
                    border-radius: 24px;
                    border: none;
                    max-width: 420px;
                    box-shadow: 0 30px 60px -15px rgba(0, 0, 0, 0.3);
                    background: white;
                }

                .qr-premium-header {
                    background: linear-gradient(135deg, #10b981 0%, #047857 100%);
                    position: relative;
                    overflow: hidden;
                    padding: 2rem;
                    border-bottom: none;
                    display: flex;
                    align-items: flex-start;
                    justify-content: space-between;
                }

                .qr-premium-header::before {
                    content: '';
                    position: absolute;
                    top: -50%;
                    left: -50%;
                    width: 200%;
                    height: 200%;
                    background: radial-gradient(circle, rgba(255, 255, 255, 0.15) 0%, transparent 60%);
                    transform: rotate(25deg);
                }

                .qr-premium-close {
                    background: rgba(255, 255, 255, 0.2);
                    border-radius: 50%;
                    width: 36px;
                    height: 36px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    color: white;
                    border: none;
                    cursor: pointer;
                    transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                    position: relative;
                    z-index: 2;
                    backdrop-filter: blur(4px);
                }

                .qr-premium-close:hover {
                    background: rgba(255, 255, 255, 0.3);
                    transform: rotate(90deg);
                }

                .qr-input-focus:focus-within {
                    border-color: #10b981 !important;
                    box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.1) !important;
                }

                .qr-btn-super {
                    background: linear-gradient(135deg, #10b981 0%, #059669 100%);
                    background-size: 200% auto;
                    transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
                    box-shadow: 0 10px 25px -5px rgba(16, 185, 129, 0.4);
                }

                .qr-btn-super:hover {
                    background-position: right center;
                    transform: translateY(-2px);
                    box-shadow: 0 15px 35px -5px rgba(16, 185, 129, 0.5);
                }

                .qr-btn-super:active {
                    transform: translateY(1px);
                    box-shadow: 0 5px 15px -5px rgba(16, 185, 129, 0.4);
                }

                .qr-success-plate {
                    background: #f8fafc;
                    padding: 1.5rem;
                    border-radius: 20px;
                    border: 1px solid #e2e8f0;
                    margin: 0 auto 2rem;
                    display: inline-block;
                    position: relative;
                }

                .qr-code-img-wrapper {
                    background: white;
                    padding: 1rem;
                    border-radius: 16px;
                    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
                    animation: qrPulseGlow 3s infinite;
                }

                .qr-gradient-text {
                    background: linear-gradient(135deg, #0f172a 0%, #334155 100%);
                    -webkit-background-clip: text;
                    background-clip: text;
                    -webkit-text-fill-color: transparent;
                }

                .qr-check-icon {
                    position: absolute;
                    top: -15px;
                    right: -15px;
                    background: #10b981;
                    color: white;
                    border-radius: 50%;
                    width: 40px;
                    height: 40px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    box-shadow: 0 4px 10px rgba(16, 185, 129, 0.3);
                    border: 3px solid white;
                    animation: qrCheckPop 0.6s cubic-bezier(0.175, 0.885, 0.32, 1.275) forwards;
                    animation-delay: 0.2s;
                    opacity: 0;
                }
            </style>
            <!-- ===== PAYMENT CODES MODAL ===== -->
            <div class="modal-overlay" id="paymentCodeModal" onclick="handleOverlayClick(event)">
                <div class="modal-box qr-premium-modal">
                    <div class="qr-premium-header">
                        <div style="position:relative; z-index:2;">
                            <h2
                                style="color: white; margin: 0 0 0.5rem 0; font-size: 1.5rem; font-weight: 800; font-family: 'Outfit', sans-serif; letter-spacing: -0.5px;">
                                Generate QR Code</h2>
                            <div
                                style="color: rgba(255,255,255,0.9); font-size: 0.9rem; font-weight: 500; font-family: 'Inter', sans-serif;">
                                Create a dynamic payment instantly</div>
                        </div>
                        <button class="qr-premium-close" onclick="closePaymentCodeModal()" aria-label="Close">
                            <span class="material-symbols-outlined"
                                style="font-size: 20px; font-weight: 600;">close</span>
                        </button>
                    </div>

                    <div class="modal-body" id="paymentCodeFormBody" style="padding: 2.5rem 2rem; background: white;">
                        <div class="modal-field" style="margin-bottom: 1.5rem;">
                            <label for="qr-amount"
                                style="display:block; margin-bottom:0.75rem; font-weight:700; color:#334155; font-size:0.95rem; font-family: 'Outfit', sans-serif;">Collection
                                Amount</label>
                            <div class="qr-input-focus"
                                style="display:flex; align-items:center; background: #f8fafc; border: 2px solid #e2e8f0; border-radius: 16px; overflow:hidden; transition: all 0.3s ease;">
                                <div
                                    style="padding: 1rem 0.5rem 1rem 1.25rem; color: #10b981; font-weight: 800; font-size: 1.1rem; font-family: 'Outfit', sans-serif; display:flex; align-items:center; gap:0.5rem;">
                                    <span class="material-symbols-outlined" style="font-size:20px;">payments</span>
                                    RM
                                </div>
                                <input type="number" id="qr-amount" placeholder="0.00" min="0" step="0.01"
                                    style="width:100%; padding:1rem 1.25rem 1rem 0.25rem; border:none; outline:none; font-family:'Outfit', sans-serif; font-size:1.25rem; font-weight:600; color:#0f172a; background:transparent;">
                            </div>
                            <div
                                style="color: #64748b; font-size: 0.8rem; margin-top: 0.75rem; font-weight: 500; font-family: 'Inter', sans-serif; display:flex; align-items:center; gap:0.25rem;">
                                <span class="material-symbols-outlined" style="font-size:14px">info</span> Leave blank
                                to let customer enter amount
                            </div>
                        </div>

                        <div class="modal-field" style="margin-bottom: 2.5rem;">
                            <label for="qr-desc"
                                style="display:block; margin-bottom:0.75rem; font-weight:700; color:#334155; font-size:0.95rem; font-family: 'Outfit', sans-serif;">Payment
                                Description</label>
                            <div class="qr-input-focus"
                                style="background: #f8fafc; border: 2px solid #e2e8f0; border-radius: 16px; overflow:hidden; transition: all 0.3s ease; display:flex; align-items:center;">
                                <span class="material-symbols-outlined"
                                    style="padding-left:1.25rem; color:#94a3b8; font-size:20px;">edit_note</span>
                                <input type="text" id="qr-desc" placeholder="e.g., Table 4 Order" maxlength="50"
                                    style="width:100%; padding:1rem 1.25rem 1rem 0.75rem; border:none; outline:none; font-size:1rem; font-weight:500; color:#0f172a; background:transparent; font-family: 'Inter', sans-serif;">
                            </div>
                        </div>

                        <button class="btn-modal-submit qr-btn-super" id="generateQrBtn"
                            onclick="submitPaymentCodeModal()"
                            style="width: 100%; color: white; padding: 1.25rem; border-radius: 16px; border: none; font-weight: 800; font-size: 1.1rem; cursor: pointer; display: flex; align-items: center; justify-content: center; gap: 0.75rem; font-family: 'Outfit', sans-serif; letter-spacing: 0.5px;">
                            <span class="material-symbols-outlined" style="font-size:24px;">qr_code_scanner</span>
                            Generate Payment Code
                        </button>
                    </div>

                    <!-- QR Success Box -->
                    <div class="modal-success-box" id="qrSuccessBox"
                        style="display:none; padding: 3rem 2rem; background: white; text-align: center;">

                        <div class="qr-success-plate">
                            <div class="qr-check-icon">
                                <span class="material-symbols-outlined"
                                    style="font-size: 24px; font-weight: 800;">check</span>
                            </div>
                            <div class="qr-code-img-wrapper" id="qr-code-display">
                                <!-- QR code injected here -->
                            </div>
                        </div>

                        <div
                            style="font-size: 0.85rem; font-weight: 800; color: #10b981; text-transform: uppercase; letter-spacing: 0.1em; margin-bottom: 0.75rem; font-family: 'Outfit', sans-serif; display:flex; align-items:center; justify-content:center; gap:0.25rem;">
                            <span class="material-symbols-outlined" style="font-size:16px;">verified</span> Code Active
                            & Ready
                        </div>

                        <div class="qr-gradient-text"
                            style="font-size:2.75rem; font-weight:900; margin-bottom:0.5rem; font-family: 'Outfit', sans-serif; letter-spacing: -1px;"
                            id="qr-display-amount"></div>
                        <div style="font-size:1rem; color:#64748b; margin-bottom:2.5rem; line-height:1.6; font-family: 'Inter', sans-serif; font-weight:500; max-width: 80%; margin-left: auto; margin-right: auto;"
                            id="qr-display-desc"></div>

                        <div style="display:flex; gap:1rem; padding: 0 1rem;">
                            <button class="btn-modal-submit qr-btn-super" onclick="closePaymentCodeModal()"
                                style="flex:1; color:white; border-radius:16px; border:none; padding:1.15rem; font-weight:800; font-size:1.05rem; cursor:pointer; font-family: 'Outfit', sans-serif;">
                                Done
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- ===== TRANSACTIONS MODAL ===== -->
            <div class="modal-overlay" id="transactionsModal" onclick="handleOverlayClick(event)">
                <div class="modal-box">
                    <div class="modal-header">
                        <div>
                            <h2>Transaction History</h2>
                            <div class="modal-header-sub">Your latest incoming and outgoing transactions</div>
                        </div>
                        <button class="modal-close" onclick="closeTransactionsModal()" aria-label="Close">
                            <span class="material-symbols-outlined" style="font-size:20px">close</span>
                        </button>
                    </div>
                    <div class="history-list" id="modal-transactions-list" style="padding: 0 24px;">
                        <div class="history-empty">
                            <span class="material-symbols-outlined"
                                style="font-size:48px;opacity:0.3;display:block;margin-bottom:0.5rem;animation:spin 1s linear infinite">autorenew</span>
                            Loading transactions...
                        </div>
                    </div>
                    <div style="padding: 0 24px 24px 24px;">
                        <button class="history-view-all"
                            onclick="closeTransactionsModal(); window.location.href='${pageContext.request.contextPath}/merchant/transactions.jsp'">
                            View All Transactions
                        </button>
                    </div>
                </div>
            </div>

            <!-- ===== SETTINGS MODAL ===== -->
            <div class="modal-overlay" id="settingsModal" onclick="handleOverlayClick(event)">
                <div class="modal-box">
                    <div class="modal-header" style="background: linear-gradient(135deg, #f59e0b 0%, #b45309 100%);">
                        <div>
                            <h2>Quick Settings</h2>
                            <div class="modal-header-sub">Your merchant profile overview</div>
                        </div>
                        <button class="modal-close" onclick="closeSettingsModal()" aria-label="Close">
                            <span class="material-symbols-outlined" style="font-size:20px">close</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <div
                            style="display:flex; align-items:center; gap:1rem; margin-bottom:1.5rem; padding-bottom:1.5rem; border-bottom:1px solid #f1f5f9;">
                            <div
                                style="width:64px; height:64px; border-radius:50%; background:#fef3c7; color:#d97706; display:flex; align-items:center; justify-content:center; font-size:32px; font-weight:700;">
                                <span class="material-symbols-outlined" style="font-size:32px">storefront</span>
                            </div>
                            <div>
                                <h3 id="modal-setting-name"
                                    style="margin:0; font-family:'Outfit',sans-serif; font-size:1.25rem; color:#0f172a;">
                                    Business Name</h3>
                                <div id="modal-setting-email"
                                    style="font-size:0.875rem; color:#64748b; margin-top:0.25rem;">email@example.com
                                </div>
                            </div>
                        </div>

                        <div style="display:flex; flex-direction:column; gap:0.75rem; margin-bottom:1.5rem;">
                            <div
                                style="display:flex; justify-content:space-between; align-items:center; padding:0.75rem; background:#f8fafc; border-radius:12px;">
                                <span style="font-size:0.875rem; font-weight:600; color:#475569;">Account Status</span>
                                <span
                                    style="font-size:0.75rem; font-weight:700; color:#10b981; background:#dcfce7; padding:0.25rem 0.75rem; border-radius:999px;">Verified
                                    Merchant</span>
                            </div>
                            <div
                                style="display:flex; justify-content:space-between; align-items:center; padding:0.75rem; background:#f8fafc; border-radius:12px;">
                                <span style="font-size:0.875rem; font-weight:600; color:#475569;">Currency</span>
                                <span style="font-size:0.875rem; font-weight:700; color:#0f172a;">MYR</span>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <a href="${pageContext.request.contextPath}/merchant/settings.jsp"
                            style="display:flex; align-items:center; justify-content:center; gap:0.5rem; text-decoration:none; width:100%; padding:1rem; border-radius:14px; font-family:'Outfit',sans-serif; font-weight:700; font-size:1rem; color:white; background:linear-gradient(135deg, #f59e0b, #d97706); box-shadow:0 4px 14px rgba(245,158,11,0.3); transition:all 0.25s;">
                            <span class="material-symbols-outlined" style="font-size:20px">edit</span>
                            Manage Full Settings
                        </a>
                    </div>
                </div>
            </div>

            <!-- Scripts -->
            <!-- Add QR code generator library -->
            <script src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>
            <script src="${pageContext.request.contextPath}/js/api.js?v=2?v=1.1"></script>
            <script src="${pageContext.request.contextPath}/js/app.js?v=1.1"></script>
            <script src="${pageContext.request.contextPath}/js/merchant.js"></script>

            <script>
                // ============================
                // Auth Guard & Init
                // ============================
                if (!requireAuth('${pageContext.request.contextPath}')) { /* redirected */ }
                else {
                    initSidebar();
                    initMerchantDashboard();
                }

                // ============================
                // Dashboard Data Loader
                // ============================
                async function initMerchantDashboard() {
                    const user = API.getUserInfo();

                    // Set current date
                    const dateDisplay = document.getElementById('current-date-display');
                    if (dateDisplay) {
                        dateDisplay.textContent = new Date().toLocaleDateString('en-US', { weekday: 'short', month: 'short', day: 'numeric' });
                    }

                    // Set welcome name from local user info immediately
                    if (user) {
                        const welcomeEl = document.getElementById('welcome-name');
                        if (welcomeEl) welcomeEl.textContent = user.username || 'Merchant';

                        const emailEl = document.getElementById('info-email');
                        if (emailEl) emailEl.textContent = user.email || '—';
                    }

                    // 1. Load Merchant Balance
                    try {
                        const balanceData = await API.get('/Merchant/balance');
                        const balanceVal = balanceData.availableBalance || balanceData.balance || 0;
                        const balanceEl = document.getElementById('balance-amount');
                        if (balanceEl) balanceEl.textContent = API.formatCurrency(balanceVal);
                        // Store for modal use
                        window._merchantBalance = balanceVal;
                    } catch (e) {
                        console.error('Balance load error:', e);
                    }

                    // 2. Load Merchant Profile (business name)
                    try {
                        const profile = await API.get('/Merchant/profile');
                        const businessName = profile.businessName || (user ? user.username : 'My Business') || 'My Business';

                        const welcomeEl = document.getElementById('welcome-name');
                        if (welcomeEl) welcomeEl.textContent = businessName;

                        const infoNameEl = document.getElementById('info-business-name');
                        if (infoNameEl) infoNameEl.textContent = businessName;

                        // Sync sidebar
                        const sidebarName = document.getElementById('sidebar-user-name');
                        if (sidebarName) sidebarName.textContent = businessName;
                    } catch (e) {
                        console.error('Profile load error:', e);
                        // Fallback from local user info
                        const infoNameEl = document.getElementById('info-business-name');
                        if (infoNameEl && user) infoNameEl.textContent = user.username || 'My Business';
                    }

                    // 3. Load Merchant Transactions
                    try {
                        const transactions = await API.get('/Merchant/transactions');
                        const container = document.getElementById('recent-transactions');
                        const txCountEl = document.getElementById('total-txCount');
                        const todaySalesEl = document.getElementById('today-sales');
                        const revenueMonthEl = document.getElementById('revenue-month');
                        const revenueTotalEl = document.getElementById('revenue-total');

                        if (txCountEl) txCountEl.textContent = transactions.length;

                        const today = new Date().toISOString().split('T')[0];
                        const thisMonth = today.substring(0, 7);
                        let todaySales = 0, monthRevenue = 0, totalRevenue = 0;

                        transactions.forEach(tx => {
                            const txType = tx.type || tx.transactionType || '';
                            const isIncoming = txType === 'Received' || txType === 'PAYMENT_RECEIVED' || txType === 'Payment' || txType === 'TopUp';
                            if (isIncoming) {
                                totalRevenue += tx.amount;
                                const txDate = (tx.timestamp || tx.transactionDate || '').substring(0, 10);
                                if (txDate === today) todaySales += tx.amount;
                                if (txDate.startsWith(thisMonth)) monthRevenue += tx.amount;
                            }
                        });

                        if (todaySalesEl) todaySalesEl.textContent = API.formatCurrency(todaySales);
                        if (revenueMonthEl) revenueMonthEl.textContent = API.formatCurrency(monthRevenue);
                        if (revenueTotalEl) revenueTotalEl.textContent = API.formatCurrency(totalRevenue);

                        // Render recent transactions
                        if (container && transactions.length > 0) {
                            const recent = transactions.slice(0, 5);
                            container.innerHTML = recent.map(tx => {
                                const txType = tx.type || tx.transactionType || 'Transaction';
                                const isPositive = txType === 'Received' || txType === 'PAYMENT_RECEIVED' || txType === 'TopUp';
                                const icon = isPositive ? 'arrow_downward' : 'arrow_upward';
                                const iconBg = isPositive ? '#ecfdf5' : '#eff6ff';
                                const iconColor = isPositive ? '#10b981' : '#2563eb';
                                const sign = isPositive ? '+' : '-';
                                const amountClass = isPositive ? 'positive' : 'negative';
                                const displayName = tx.otherParty || tx.senderName || tx.description || txType;
                                const displayDate = formatDate(tx.timestamp || tx.transactionDate);
                                const status = tx.status || 'Completed';
                                const statusCls = status.toLowerCase() === 'completed' ? 'completed'
                                    : status.toLowerCase() === 'pending' ? 'pending' : 'failed';

                                return '<div class="tx-row">' +
                                    '<div class="tx-left">' +
                                    '<div class="tx-icon" style="background:' + iconBg + ';color:' + iconColor + '">' +
                                    '<span class="material-symbols-outlined" style="font-size:20px">' + icon + '</span>' +
                                    '</div>' +
                                    '<div>' +
                                    '<span class="tx-name">' + displayName + '</span><br>' +
                                    '<span class="tx-desc">' + txType.replace('_', ' ') + ' &bull; ' + displayDate + '</span>' +
                                    '</div>' +
                                    '</div>' +
                                    '<div>' +
                                    '<span class="tx-amount ' + amountClass + '">' + sign + API.formatCurrency(tx.amount) + '</span><br>' +
                                    '<span class="tx-status ' + statusCls + '">' + status + '</span>' +
                                    '</div>' +
                                    '</div>';
                            }).join('');
                        } else if (container) {
                            container.innerHTML = '<div style="padding:2.5rem;text-align:center;color:var(--slate-400);">' +
                                '<span class="material-symbols-outlined" style="font-size:40px;display:block;margin-bottom:0.5rem;opacity:0.5">receipt_long</span>' +
                                '<span style="font-size:0.875rem;">No transactions yet. Start accepting payments!</span>' +
                                '</div>';
                        }
                    } catch (e) {
                        console.error('Transactions load error:', e);
                        const container = document.getElementById('recent-transactions');
                        if (container) {
                            container.innerHTML = '<div style="padding:2.5rem;text-align:center;color:var(--slate-400);">' +
                                '<span class="material-symbols-outlined" style="font-size:40px;display:block;margin-bottom:0.5rem;opacity:0.5">error</span>' +
                                '<span style="font-size:0.875rem;">Failed to load transactions.</span>' +
                                '</div>';
                        }
                    }

                    // 4. Load Payment Codes count
                    try {
                        const codes = await API.get('/Merchant/payment-codes');
                        const activeCount = codes.filter(c => c.status === 'ACTIVE').length;
                        const activeCodesEl = document.getElementById('active-codes');
                        if (activeCodesEl) activeCodesEl.textContent = activeCount;
                    } catch (e) {
                        console.error('Payment codes load error:', e);
                        const el = document.getElementById('active-codes');
                        if (el) el.textContent = '0';
                    }
                }

                // ============================
                // Withdraw Modal Logic
                // ============================
                async function openWithdrawModal() {
                    const modal = document.getElementById('withdrawModal');
                    // Reset to form state
                    document.getElementById('withdrawFormBody').style.display = 'block';
                    document.getElementById('withdrawSuccessBox').style.display = 'none';
                    document.getElementById('withdrawModalFooter').style.display = 'block';
                    document.getElementById('wd-amount').value = '';
                    document.getElementById('wd-bank').value = '';
                    document.getElementById('wd-account').value = '';
                    resetWithdrawBtn();

                    modal.classList.add('active');

                    // Load fresh balance into modal
                    try {
                        const balanceData = await API.get('/Merchant/balance');
                        const balanceVal = balanceData.availableBalance || balanceData.balance || 0;
                        document.getElementById('modal-balance').textContent = API.formatCurrency(balanceVal);
                        document.getElementById('wd-amount').max = balanceVal;
                        window._merchantBalance = balanceVal;
                    } catch (e) {
                        // Use cached balance if already loaded
                        if (window._merchantBalance !== undefined) {
                            document.getElementById('modal-balance').textContent = API.formatCurrency(window._merchantBalance);
                        }
                    }
                }

                function closeWithdrawModal() {
                    document.getElementById('withdrawModal').classList.remove('active');
                }

                function handleOverlayClick(e) {
                    if (e.target === document.getElementById('withdrawModal')) {
                        closeWithdrawModal();
                    }
                }

                function setAmount(val) {
                    document.getElementById('wd-amount').value = val;
                }

                function resetWithdrawBtn() {
                    const btn = document.getElementById('withdrawSubmitBtn');
                    btn.innerHTML = '<span class="material-symbols-outlined" style="font-size:20px">account_balance</span> Confirm Withdrawal';
                    btn.disabled = false;
                    btn.style.background = '';
                }

                async function submitWithdrawModal() {
                    const btn = document.getElementById('withdrawSubmitBtn');
                    const amtVal = parseFloat(document.getElementById('wd-amount').value);
                    const bankVal = document.getElementById('wd-bank').value;
                    const accVal = document.getElementById('wd-account').value.trim();

                    if (!amtVal || amtVal < 10) {
                        API.showNotification('Minimum withdrawal amount is RM 10.00', 'warning');
                        return;
                    }
                    if (window._merchantBalance !== undefined && amtVal > window._merchantBalance) {
                        API.showNotification('Withdrawal amount exceeds your available balance.', 'warning');
                        return;
                    }
                    if (!bankVal) {
                        API.showNotification('Please select a destination bank.', 'warning');
                        return;
                    }
                    if (!accVal || accVal.length < 5) {
                        API.showNotification('Please enter a valid bank account number (at least 5 digits).', 'warning');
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

                        // Show success
                        document.getElementById('withdrawFormBody').style.display = 'none';
                        document.getElementById('withdrawModalFooter').style.display = 'none';
                        document.getElementById('withdrawSuccessBox').style.display = 'block';

                        // Refresh balance on dashboard after success
                        setTimeout(async () => {
                            try {
                                const balanceData = await API.get('/Merchant/balance');
                                const val = balanceData.availableBalance || balanceData.balance || 0;
                                document.getElementById('balance-amount').textContent = API.formatCurrency(val);
                                window._merchantBalance = val;
                            } catch (_) { }
                        }, 500);

                        // Auto-close modal after 3 seconds
                        setTimeout(() => { closeWithdrawModal(); }, 3000);

                    } catch (error) {
                        API.showNotification('Withdrawal failed: ' + (error.message || 'Unknown error. Please try again.'), 'error');
                        resetWithdrawBtn();
                    }
                }

                // Close modal on Escape key
                document.addEventListener('keydown', (e) => {
                    if (e.key === 'Escape') {
                        closeWithdrawModal();
                        closePaymentCodeModal();
                        closeTransactionsModal();
                        closeSettingsModal();
                    }
                });

                // ============================
                // General Modal Handlers
                // ============================
                function handleOverlayClick(e) {
                    if (e.target.classList.contains('modal-overlay')) {
                        e.target.classList.remove('active');
                    }
                }

                // ============================
                // Payment Codes Modal
                // ============================
                function openPaymentCodeModal() {
                    document.getElementById('paymentCodeFormBody').style.display = 'block';
                    document.getElementById('qrSuccessBox').style.display = 'none';

                    document.getElementById('qr-amount').value = '';
                    document.getElementById('qr-desc').value = '';

                    const btn = document.getElementById('generateQrBtn');
                    btn.innerHTML = '<span class="material-symbols-outlined" style="font-size:20px;">qr_code_2</span> Generate Code';
                    btn.disabled = false;

                    document.getElementById('paymentCodeModal').classList.add('active');
                }

                function closePaymentCodeModal() {
                    document.getElementById('paymentCodeModal').classList.remove('active');
                }

                async function submitPaymentCodeModal() {
                    const btn = document.getElementById('generateQrBtn');
                    const amtStr = document.getElementById('qr-amount').value;
                    const amount = amtStr ? parseFloat(amtStr) : null;
                    const description = document.getElementById('qr-desc').value.trim() || 'Payment';

                    btn.innerHTML = '<span class="material-symbols-outlined" style="animation: spin 1s linear infinite; display:inline-block">sync</span>&nbsp;Generating...';
                    btn.disabled = true;

                    try {
                        const payload = { description };
                        if (amount !== null && amount > 0) {
                            payload.amount = amount;
                        }

                        // Call API to create dynamic code
                        const res = await API.post('/Merchant/create-payment-code', {
                            amount: amount || 0,
                            description: description,
                            expiryMinutes: 1440,
                            isOneTimeUse: false
                        });

                        // Switch to success view
                        document.getElementById('paymentCodeFormBody').style.display = 'none';
                        document.getElementById('qrSuccessBox').style.display = 'block';

                        document.getElementById('qr-display-amount').textContent = amount ? API.formatCurrency(amount) : 'Open Amount';
                        document.getElementById('qr-display-desc').textContent = description;

                        // Generate QR using QRServer
                        const qrContainer = document.getElementById('qr-code-display');
                        const qrText = encodeURIComponent(res.code || '');
                        qrContainer.innerHTML = '<img src="https://api.qrserver.com/v1/create-qr-code/?size=200x200&data=' + qrText + '" alt="QR Code" style="display:block; margin:auto;" />' +
                            '<div style="text-align:center; font-family:monospace; margin-top:1rem; font-size:1.25rem; font-weight:bold; letter-spacing:2px; color:var(--slate-800)">' + (res.code || '') + '</div>';

                        // Refresh codes count on dash
                        initMerchantDashboard();
                    } catch (err) {
                        API.showNotification('Failed to generate code: ' + (err.message || 'Error occurred'), 'error');
                        btn.innerHTML = '<span class="material-symbols-outlined" style="font-size:20px">qr_code_2</span> Generate Code';
                        btn.disabled = false;
                    }
                }

                // ============================
                // Transactions Modal
                // ============================
                async function openTransactionsModal() {
                    const modal = document.getElementById('transactionsModal');
                    const listContainer = document.getElementById('modal-transactions-list');
                    modal.classList.add('active');

                    listContainer.innerHTML = '<div class="history-empty"><span class="material-symbols-outlined" style="font-size:48px;opacity:0.3;display:block;margin-bottom:0.5rem;animation:spin 1s linear infinite">autorenew</span>Loading...</div>';

                    try {
                        const transactions = await API.get('/Merchant/transactions');
                        if (!transactions || transactions.length === 0) {
                            listContainer.innerHTML = '<div class="history-empty"><span class="material-symbols-outlined" style="font-size:48px;opacity:0.3;display:block;margin-bottom:0.5rem">receipt_long</span>No transactions yet</div>';
                            return;
                        }

                        // Reuse the existing render logic but style identically to Customer Portal history modal
                        const recent = transactions.slice(0, 15); // Show up to 15 in modal
                        listContainer.innerHTML = recent.map(tx => {
                            const txType = tx.type || tx.transactionType || 'Transaction';
                            const isPositive = txType === 'Received' || txType === 'PAYMENT_RECEIVED' || txType === 'TopUp';

                            // Map icon similar to getTxIcon from customer
                            let iconName = isPositive ? 'arrow_downward' : 'arrow_upward';
                            let iconBg = isPositive ? '#ecfdf5' : '#eff6ff';
                            let iconColor = isPositive ? '#10b981' : '#2563eb';

                            if (txType.toLowerCase().includes('withdraw')) {
                                iconName = 'account_balance';
                                iconBg = '#fef2f2';
                                iconColor = '#dc2626';
                            } else if (txType.toLowerCase().includes('fee')) {
                                iconName = 'receipt_long';
                                iconBg = '#fefce8';
                                iconColor = '#eab308';
                            }

                            const sign = isPositive ? '+' : '-';
                            const amtColor = isPositive ? '#16a34a' : 'var(--slate-900)';
                            const displayName = tx.otherParty || tx.senderName || tx.description || txType;
                            const displayDate = formatDate(tx.timestamp || tx.transactionDate);

                            return '<div class="history-item">' +
                                '<div class="history-left">' +
                                '<div class="history-icon" style="background:' + iconBg + ';color:' + iconColor + '"><span class="material-symbols-outlined" style="font-size:20px">' + iconName + '</span></div>' +
                                '<div><div class="history-name">' + displayName + '</div><div class="history-desc">' + txType.replace('_', ' ') + '</div></div>' +
                                '</div>' +
                                '<div><div class="history-amount" style="color:' + amtColor + '">' + sign + API.formatCurrency(tx.amount) + '</div><div class="history-date">' + displayDate + '</div></div>' +
                                '</div>';
                        }).join('');
                    } catch (e) {
                        listContainer.innerHTML = '<div class="history-empty">Failed to load transactions.</div>';
                    }
                }

                function closeTransactionsModal() {
                    document.getElementById('transactionsModal').classList.remove('active');
                }

                // ============================
                // Settings Modal
                // ============================
                function openSettingsModal() {
                    const user = API.getUserInfo();
                    const bName = document.getElementById('info-business-name').textContent;

                    document.getElementById('modal-setting-name').textContent = bName;
                    document.getElementById('modal-setting-email').textContent = user ? user.email : '—';

                    document.getElementById('settingsModal').classList.add('active');
                }

                function closeSettingsModal() {
                    document.getElementById('settingsModal').classList.remove('active');
                }
            </script>
        </body>

        </html>