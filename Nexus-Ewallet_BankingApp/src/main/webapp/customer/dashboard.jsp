<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% request.setAttribute("currentPage", "dashboard" ); request.setAttribute("pageTitle", "" ); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Dashboard - Nexus Wallet</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
            <style>
                /* ===== Dashboard Premium Overrides ===== */
                .app-layout {
                    font-family: 'Outfit', 'Inter', sans-serif;
                }

                .main-scroll {
                    background: linear-gradient(180deg, #f8fafc 0%, #f1f5f9 100%);
                }

                /* Entrance Animations */
                @keyframes fadeInUp {
                    from {
                        opacity: 0;
                        transform: translateY(24px);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                @keyframes fadeInRight {
                    from {
                        opacity: 0;
                        transform: translateX(-20px);
                    }

                    to {
                        opacity: 1;
                        transform: translateX(0);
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
                        box-shadow: 0 0 0 0 rgba(37, 99, 235, 0.3);
                    }

                    50% {
                        box-shadow: 0 0 20px 4px rgba(37, 99, 235, 0.15);
                    }
                }

                .dash-animate {
                    opacity: 0;
                    animation: fadeInUp 0.6s ease-out forwards;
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
                    margin-bottom: 1.75rem;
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
                    color: var(--primary);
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
                    color: var(--primary);
                }

                /* Premium Balance Card */
                .balance-card {
                    background: linear-gradient(135deg, #1e3a8a 0%, #2563eb 40%, #4f46e5 70%, #7c3aed 100%);
                    border-radius: 24px;
                    padding: 2rem 2.25rem;
                    color: white;
                    position: relative;
                    overflow: hidden;
                    box-shadow: 0 20px 50px -12px rgba(37, 99, 235, 0.4),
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
                    font-size: 0.8125rem;
                    font-weight: 500;
                    color: rgba(255, 255, 255, 0.7);
                    margin-bottom: 0.625rem;
                    text-transform: uppercase;
                    letter-spacing: 0.05em;
                }

                .balance-total {
                    font-family: 'Outfit', sans-serif;
                    font-size: 3rem;
                    font-weight: 800;
                    letter-spacing: -0.04em;
                    line-height: 1;
                    margin-bottom: 0.875rem;
                }

                .balance-status {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.375rem;
                    background: rgba(255, 255, 255, 0.15);
                    backdrop-filter: blur(8px);
                    padding: 0.3rem 0.875rem;
                    border-radius: 999px;
                    font-size: 0.75rem;
                    font-weight: 600;
                    border: 1px solid rgba(255, 255, 255, 0.1);
                }

                .btn-add-money {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.5rem;
                    background: white;
                    color: var(--primary);
                    font-weight: 700;
                    font-size: 0.875rem;
                    padding: 0.75rem 1.75rem;
                    border-radius: 14px;
                    border: none;
                    cursor: pointer;
                    box-shadow: 0 4px 14px rgba(0, 0, 0, 0.1), 0 0 0 1px rgba(37, 99, 235, 0.1);
                    transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
                    font-family: inherit;
                }

                .btn-add-money:hover {
                    transform: translateY(-3px) scale(1.02);
                    box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
                }

                /* Stats Row */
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
                    box-shadow:
                        0 4px 6px -1px rgba(0, 0, 0, 0.02),
                        0 2px 4px -1px rgba(0, 0, 0, 0.02),
                        0 0 0 1px rgba(255, 255, 255, 0.5) inset;
                    transition: all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
                    transform-style: preserve-3d;
                }

                .stat-card::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 3px;
                    background: linear-gradient(90deg, var(--card-accent, #22c55e) 0%, var(--card-accent-light, #86efac) 100%);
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
                    background: radial-gradient(circle at 50% 50%, var(--card-accent-glow, rgba(34, 197, 94, 0.1)) 0%, transparent 50%);
                    opacity: 0;
                    transition: opacity 0.4s;
                    pointer-events: none;
                }

                .stat-card:hover {
                    transform: translateY(-6px) rotateX(2deg);
                    box-shadow:
                        0 25px 50px -12px rgba(0, 0, 0, 0.12),
                        0 0 0 1px rgba(255, 255, 255, 0.5) inset,
                        0 0 30px var(--card-accent-glow, rgba(34, 197, 94, 0.15));
                }

                .stat-card:hover::before {
                    opacity: 1;
                }

                .stat-card:hover::after {
                    opacity: 1;
                }

                /* Card accent colors */
                .stat-card.income {
                    --card-accent: #22c55e;
                    --card-accent-light: #86efac;
                    --card-accent-glow: rgba(34, 197, 94, 0.2);
                }

                .stat-card.expense {
                    --card-accent: #ef4444;
                    --card-accent-light: #fca5a5;
                    --card-accent-glow: rgba(239, 68, 68, 0.2);
                }

                .stat-card.savings {
                    --card-accent: #3b82f6;
                    --card-accent-light: #93c5fd;
                    --card-accent-glow: rgba(59, 130, 246, 0.2);
                }

                .stat-card-header {
                    display: flex;
                    align-items: flex-start;
                    justify-content: space-between;
                    margin-bottom: 1rem;
                    position: relative;
                    z-index: 1;
                }

                .stat-icon-wrap {
                    display: flex;
                    align-items: center;
                    gap: 0.75rem;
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

                .stat-icon.income {
                    background: linear-gradient(135deg, #dcfce7 0%, #bbf7d0 100%);
                    color: #16a34a;
                }

                .stat-icon.income::before {
                    background: radial-gradient(circle at 30% 30%, #22c55e 0%, transparent 70%);
                }

                .stat-icon.expense {
                    background: linear-gradient(135deg, #fef2f2 0%, #fecaca 100%);
                    color: #dc2626;
                }

                .stat-icon.expense::before {
                    background: radial-gradient(circle at 30% 30%, #ef4444 0%, transparent 70%);
                }

                .stat-icon.savings {
                    background: linear-gradient(135deg, #eff6ff 0%, #dbeafe 100%);
                    color: #2563eb;
                }

                .stat-icon.savings::before {
                    background: radial-gradient(circle at 30% 30%, #3b82f6 0%, transparent 70%);
                }

                /* Glassmorphism trend badge */
                .stat-trend {
                    display: inline-flex;
                    align-items: center;
                    gap: 4px;
                    padding: 0.5rem 1rem;
                    border-radius: 20px;
                    font-size: 0.8125rem;
                    font-weight: 700;
                    backdrop-filter: blur(12px);
                    border: 1px solid rgba(255, 255, 255, 0.6);
                    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.06);
                    transition: all 0.3s;
                }

                .stat-card:hover .stat-trend {
                    transform: translateZ(15px);
                    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
                }

                .stat-trend.up {
                    background: rgba(34, 197, 94, 0.15);
                    color: #16a34a;
                }

                .stat-trend.down {
                    background: rgba(239, 68, 68, 0.15);
                    color: #dc2626;
                }

                .stat-trend .material-symbols-outlined {
                    font-size: 16px;
                }

                /* Sparkline SVG */
                .stat-sparkline {
                    position: absolute;
                    top: 1rem;
                    right: 1rem;
                    width: 100px;
                    height: 40px;
                    opacity: 0.8;
                    transition: all 0.3s;
                }

                .stat-card:hover .stat-sparkline {
                    opacity: 1;
                    transform: translateZ(10px);
                }

                .stat-sparkline path {
                    fill: none;
                    stroke-width: 2.5;
                    stroke-linecap: round;
                    stroke-linejoin: round;
                }

                .stat-card.income .stat-sparkline path {
                    stroke: url(#incomeGradient);
                }

                .stat-card.expense .stat-sparkline path {
                    stroke: url(#expenseGradient);
                }

                .stat-card.savings .stat-sparkline path {
                    stroke: url(#savingsGradient);
                }

                /* Amount display */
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

                .stat-amount {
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

                .stat-card:hover .stat-amount {
                    transform: translateZ(25px);
                    background: linear-gradient(135deg, var(--card-accent, #0f172a) 0%, #0f172a 100%);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                    background-clip: text;
                }

                /* Comparison bar */
                .stat-comparison {
                    margin-top: 1.25rem;
                    padding-top: 1.25rem;
                    border-top: 1px solid rgba(226, 232, 240, 0.8);
                    position: relative;
                    z-index: 1;
                }

                .stat-comparison-bar {
                    height: 8px;
                    background: #f1f5f9;
                    border-radius: 999px;
                    overflow: hidden;
                    position: relative;
                    box-shadow: inset 0 1px 2px rgba(0, 0, 0, 0.05);
                }

                .stat-comparison-fill {
                    height: 100%;
                    border-radius: 999px;
                    transition: width 0.8s cubic-bezier(0.16, 1, 0.3, 1);
                    position: relative;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
                }

                .stat-comparison-fill::after {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    bottom: 0;
                    background: linear-gradient(90deg, transparent 0%, rgba(255, 255, 255, 0.4) 50%, transparent 100%);
                    animation: shimmer 2s infinite;
                }

                .stat-card.income .stat-comparison-fill {
                    background: linear-gradient(90deg, #22c55e, #4ade80);
                }

                .stat-card.expense .stat-comparison-fill {
                    background: linear-gradient(90deg, #ef4444, #f87171);
                }

                .stat-card.savings .stat-comparison-fill {
                    background: linear-gradient(90deg, #3b82f6, #60a5fa);
                }

                .stat-comparison-label {
                    display: flex;
                    justify-content: space-between;
                    margin-top: 0.625rem;
                    font-size: 0.75rem;
                    color: #64748b;
                    font-weight: 500;
                    transition: color 0.3s;
                }

                .stat-card:hover .stat-comparison-label {
                    color: #475569;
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
                    box-shadow:
                        0 4px 6px -1px rgba(0, 0, 0, 0.02),
                        0 2px 4px -1px rgba(0, 0, 0, 0.02);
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
                    box-shadow:
                        0 20px 40px -12px rgba(0, 0, 0, 0.1),
                        0 0 0 1px rgba(255, 255, 255, 0.5) inset;
                }

                .qa-card:hover::before {
                    opacity: 1;
                }

                .qa-card:active {
                    transform: translateY(-2px) scale(0.98);
                }

                /* QA Card specific gradients */
                .qa-card:nth-child(1) {
                    --qa-gradient-start: #3b82f6;
                    --qa-gradient-end: #8b5cf6;
                }

                .qa-card:nth-child(2) {
                    --qa-gradient-start: #9333ea;
                    --qa-gradient-end: #ec4899;
                }

                .qa-card:nth-child(3) {
                    --qa-gradient-start: #f97316;
                    --qa-gradient-end: #fbbf24;
                }

                .qa-card:nth-child(4) {
                    --qa-gradient-start: #22c55e;
                    --qa-gradient-end: #10b981;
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

                .qa-icon-blue {
                    background: linear-gradient(135deg, #eff6ff 0%, #dbeafe 100%);
                    color: #2563eb;
                }

                .qa-icon-blue::before {
                    background: radial-gradient(circle at 30% 30%, #3b82f6 0%, transparent 70%);
                }

                .qa-icon-purple {
                    background: linear-gradient(135deg, #faf5ff 0%, #f3e8ff 100%);
                    color: #9333ea;
                }

                .qa-icon-purple::before {
                    background: radial-gradient(circle at 30% 30%, #9333ea 0%, transparent 70%);
                }

                .qa-icon-orange {
                    background: linear-gradient(135deg, #fff7ed 0%, #ffedd5 100%);
                    color: #ea580c;
                }

                .qa-icon-orange::before {
                    background: radial-gradient(circle at 30% 30%, #f97316 0%, transparent 70%);
                }

                .qa-icon-green {
                    background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%);
                    color: #16a34a;
                }

                .qa-icon-green::before {
                    background: radial-gradient(circle at 30% 30%, #22c55e 0%, transparent 70%);
                }

                .qa-card:hover .qa-icon {
                    transform: scale(1.1);
                    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
                }

                .qa-card:hover .qa-icon::before {
                    opacity: 0.2;
                }

                .qa-card:hover .qa-icon-blue {
                    background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);
                    color: white;
                }

                .qa-card:hover .qa-icon-purple {
                    background: linear-gradient(135deg, #9333ea 0%, #a855f7 100%);
                    color: white;
                }

                .qa-card:hover .qa-icon-orange {
                    background: linear-gradient(135deg, #ea580c 0%, #f97316 100%);
                    color: white;
                }

                .qa-card:hover .qa-icon-green {
                    background: linear-gradient(135deg, #16a34a 0%, #22c55e 100%);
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

                /* Payment Code QA Card Gradient */
                .qa-card.qa-payment-code {
                    --qa-gradient-start: #ec4899;
                    --qa-gradient-end: #f43f5e;
                }

                .qa-icon-pink {
                    background: linear-gradient(135deg, #fdf2f8 0%, #fce7f3 100%);
                    color: #db2777;
                }

                .qa-icon-pink::before {
                    background: radial-gradient(circle at 30% 30%, #ec4899 0%, transparent 70%);
                }

                .qa-card:hover .qa-icon-pink {
                    background: linear-gradient(135deg, #db2777 0%, #be185d 100%);
                    color: white;
                }

                /* Cards Upgrade */
                .dash-card {
                    background: white;
                    border-radius: 20px;
                    border: 1px solid var(--slate-200);
                    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
                    overflow: hidden;
                    transition: all 0.25s;
                }

                .dash-card:hover {
                    box-shadow: 0 8px 24px -8px rgba(0, 0, 0, 0.08);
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

                /* Wallet Info Rows */
                .info-row {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    padding: 0.875rem 0;
                }

                .info-row+.info-row {
                    border-top: 1px solid var(--slate-100);
                }

                .info-label {
                    font-size: 0.875rem;
                    color: var(--slate-500);
                    font-weight: 500;
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                }

                .info-label .material-symbols-outlined {
                    font-size: 18px;
                    color: var(--slate-400);
                }

                .info-value {
                    font-size: 0.875rem;
                    font-weight: 700;
                    color: var(--slate-900);
                }

                .info-value.status-active {
                    color: #16a34a;
                    background: #dcfce7;
                    padding: 0.2rem 0.75rem;
                    border-radius: 999px;
                    font-size: 0.75rem;
                }

                .info-value.status-verified {
                    color: #2563eb;
                    background: #eff6ff;
                    padding: 0.2rem 0.75rem;
                    border-radius: 999px;
                    font-size: 0.75rem;
                }

                /* Spending Limit */
                .spending-progress {
                    margin-top: 0.75rem;
                }

                .spending-bar-bg {
                    height: 10px;
                    background: var(--slate-100);
                    border-radius: 999px;
                    overflow: hidden;
                }

                .spending-bar-fill {
                    height: 100%;
                    background: linear-gradient(90deg, #2563eb, #7c3aed);
                    border-radius: 999px;
                    transition: width 0.8s cubic-bezier(0.16, 1, 0.3, 1);
                }

                .spending-label-row {
                    display: flex;
                    justify-content: space-between;
                    margin-top: 0.5rem;
                    font-size: 0.75rem;
                    color: var(--slate-500);
                    font-weight: 500;
                }

                /* Promo Banner */
                .promo-banner {
                    background: linear-gradient(135deg, #0f172a 0%, #1e293b 50%, #334155 100%);
                    border-radius: 20px;
                    padding: 1.75rem;
                    color: white;
                    border: none;
                    position: relative;
                    overflow: hidden;
                }

                .promo-banner::before {
                    content: '';
                    position: absolute;
                    top: -30%;
                    right: -20%;
                    width: 60%;
                    height: 160%;
                    background: radial-gradient(circle, rgba(99, 102, 241, 0.15) 0%, transparent 60%);
                    border-radius: 50%;
                }

                .promo-tag {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.375rem;
                    background: rgba(99, 102, 241, 0.2);
                    border: 1px solid rgba(99, 102, 241, 0.3);
                    padding: 0.25rem 0.75rem;
                    border-radius: 999px;
                    font-size: 0.6875rem;
                    font-weight: 700;
                    color: #a5b4fc;
                    text-transform: uppercase;
                    letter-spacing: 0.06em;
                    margin-bottom: 0.875rem;
                }

                .promo-banner h4 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.125rem;
                    font-weight: 700;
                    margin-bottom: 0.5rem;
                    position: relative;
                }

                .promo-banner p {
                    font-size: 0.8125rem;
                    color: #94a3b8;
                    line-height: 1.5;
                    margin-bottom: 1rem;
                    position: relative;
                }

                .promo-btn {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.5rem;
                    background: linear-gradient(135deg, #6366f1, #8b5cf6);
                    color: white;
                    font-weight: 700;
                    font-size: 0.8125rem;
                    padding: 0.625rem 1.25rem;
                    border-radius: 10px;
                    border: none;
                    cursor: pointer;
                    transition: all 0.2s;
                    font-family: inherit;
                    position: relative;
                }

                .promo-btn:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 6px 16px rgba(99, 102, 241, 0.4);
                }

                /* Tip Card */
                .tip-card {
                    background: linear-gradient(135deg, #ecfdf5, #f0fdf4);
                    border-radius: 16px;
                    padding: 1.25rem;
                    border: 1px solid #bbf7d0;
                }

                .tip-card-label {
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                    font-size: 0.75rem;
                    font-weight: 700;
                    text-transform: uppercase;
                    letter-spacing: 0.05em;
                    color: #16a34a;
                    margin-bottom: 0.5rem;
                }

                .tip-card p {
                    font-size: 0.8125rem;
                    color: #166534;
                    line-height: 1.6;
                }

                /* Layout */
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

                @media (max-width: 640px) {
                    .balance-total {
                        font-size: 2.25rem;
                    }

                    .stats-row {
                        grid-template-columns: 1fr;
                    }

                    .dash-welcome h1 {
                        font-size: 1.5rem;
                    }
                }

                /* ===== Top Up Modal ===== */
                .topup-overlay {
                    position: fixed;
                    inset: 0;
                    background: rgba(0, 0, 0, 0.5);
                    backdrop-filter: blur(6px);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    z-index: 1000;
                    opacity: 0;
                    pointer-events: none;
                    transition: opacity 0.25s ease;
                }

                .topup-overlay.active {
                    opacity: 1;
                    pointer-events: all;
                }

                .topup-modal {
                    background: white;
                    border-radius: 24px;
                    padding: 2.5rem;
                    width: 100%;
                    max-width: 440px;
                    box-shadow: 0 25px 60px rgba(0, 0, 0, 0.25);
                    transform: translateY(30px) scale(0.95);
                    transition: transform 0.35s cubic-bezier(0.16, 1, 0.3, 1);
                }

                .topup-overlay.active .topup-modal {
                    transform: translateY(0) scale(1);
                }

                .topup-modal-header {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    margin-bottom: 2rem;
                }

                .topup-modal-header h2 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.375rem;
                    font-weight: 700;
                    color: var(--slate-900);
                }

                .topup-close-btn {
                    width: 36px;
                    height: 36px;
                    border-radius: 50%;
                    border: 1px solid var(--slate-200);
                    background: var(--slate-50);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    cursor: pointer;
                    transition: all 0.2s;
                    color: var(--slate-500);
                }

                .topup-close-btn:hover {
                    background: var(--slate-100);
                    color: var(--slate-900);
                }

                .topup-amount-display {
                    text-align: center;
                    margin-bottom: 1.75rem;
                }

                .topup-amount-label {
                    font-size: 0.8125rem;
                    font-weight: 600;
                    color: var(--slate-500);
                    margin-bottom: 0.5rem;
                }

                .topup-amount-value {
                    font-family: 'Outfit', sans-serif;
                    font-size: 3rem;
                    font-weight: 800;
                    color: var(--slate-900);
                    letter-spacing: -0.03em;
                }

                .topup-amount-value span {
                    color: var(--primary);
                }

                .topup-min-note {
                    font-size: 0.75rem;
                    color: var(--slate-400);
                    margin-top: 0.5rem;
                }

                .topup-min-note.error {
                    color: #dc2626;
                    font-weight: 600;
                }

                .topup-presets {
                    display: grid;
                    grid-template-columns: repeat(3, 1fr);
                    gap: 0.625rem;
                    margin-bottom: 1.5rem;
                }

                .topup-preset-btn {
                    height: 48px;
                    border-radius: 12px;
                    border: 2px solid var(--slate-200);
                    background: white;
                    font-family: 'Outfit', sans-serif;
                    font-size: 0.9375rem;
                    font-weight: 700;
                    color: var(--slate-700);
                    cursor: pointer;
                    transition: all 0.2s;
                }

                .topup-preset-btn:hover {
                    border-color: var(--primary);
                    color: var(--primary);
                    background: #eff6ff;
                }

                .topup-preset-btn.selected {
                    border-color: var(--primary);
                    color: white;
                    background: var(--primary);
                    box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3);
                }

                .topup-custom-wrap {
                    margin-bottom: 1.5rem;
                }

                .topup-custom-wrap label {
                    display: block;
                    font-size: 0.8125rem;
                    font-weight: 600;
                    color: var(--slate-600);
                    margin-bottom: 0.5rem;
                }

                .topup-custom-input {
                    width: 100%;
                    height: 52px;
                    border-radius: 14px;
                    border: 2px solid var(--slate-200);
                    padding: 0 1rem;
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.125rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    outline: none;
                    transition: all 0.2s;
                    background: var(--slate-50);
                    text-align: center;
                }

                .topup-custom-input:focus {
                    border-color: var(--primary);
                    box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.1);
                    background: white;
                }

                .topup-custom-input::placeholder {
                    color: var(--slate-300);
                    font-weight: 500;
                }

                .topup-confirm-btn {
                    width: 100%;
                    height: 52px;
                    border-radius: 14px;
                    border: none;
                    font-family: 'Outfit', sans-serif;
                    font-size: 1rem;
                    font-weight: 700;
                    color: white;
                    background: linear-gradient(135deg, #2563eb, #4f46e5);
                    cursor: pointer;
                    transition: all 0.2s;
                    box-shadow: 0 4px 14px rgba(37, 99, 235, 0.3);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    gap: 0.5rem;
                }

                .topup-confirm-btn:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 8px 24px rgba(37, 99, 235, 0.4);
                }

                .topup-confirm-btn:disabled {
                    opacity: 0.5;
                    cursor: not-allowed;
                    transform: none;
                    box-shadow: 0 4px 14px rgba(37, 99, 235, 0.15);
                }

                /* ===== Password Step ===== */
                .topup-step {
                    transition: opacity 0.3s, transform 0.3s;
                }

                .topup-step.hidden {
                    display: none !important;
                }

                .topup-password-step {
                    text-align: center;
                }

                .topup-lock-icon {
                    width: 64px;
                    height: 64px;
                    border-radius: 50%;
                    background: linear-gradient(135deg, #eff6ff, #dbeafe);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    margin: 0 auto 1.25rem;
                }

                .topup-lock-icon .material-symbols-outlined {
                    font-size: 28px;
                    color: var(--primary);
                }

                .topup-pw-title {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.25rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    margin-bottom: 0.375rem;
                }

                .topup-pw-subtitle {
                    font-size: 0.8125rem;
                    color: var(--slate-500);
                    margin-bottom: 1.5rem;
                }

                .topup-pw-amount-badge {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.375rem;
                    background: var(--slate-100);
                    border-radius: 999px;
                    padding: 0.5rem 1.25rem;
                    margin-bottom: 1.5rem;
                    font-family: 'Outfit', sans-serif;
                    font-size: 1rem;
                    font-weight: 700;
                    color: var(--slate-900);
                }

                .topup-pw-input-wrap {
                    position: relative;
                    margin-bottom: 0.5rem;
                }

                .topup-pw-input {
                    width: 100%;
                    height: 52px;
                    border-radius: 14px;
                    border: 2px solid var(--slate-200);
                    padding: 0 3rem 0 1rem;
                    font-size: 1rem;
                    font-family: inherit;
                    font-weight: 600;
                    color: var(--slate-900);
                    outline: none;
                    transition: all 0.2s;
                    background: var(--slate-50);
                    text-align: center;
                    letter-spacing: 0.2em;
                }

                .topup-pw-input:focus {
                    border-color: var(--primary);
                    box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.1);
                    background: white;
                }

                .topup-pw-input.error {
                    border-color: #dc2626;
                    box-shadow: 0 0 0 4px rgba(220, 38, 38, 0.1);
                    animation: shakeInput 0.4s ease;
                }

                @keyframes shakeInput {

                    0%,
                    100% {
                        transform: translateX(0);
                    }

                    20% {
                        transform: translateX(-8px);
                    }

                    40% {
                        transform: translateX(8px);
                    }

                    60% {
                        transform: translateX(-6px);
                    }

                    80% {
                        transform: translateX(6px);
                    }
                }

                .topup-pw-toggle {
                    position: absolute;
                    right: 12px;
                    top: 50%;
                    transform: translateY(-50%);
                    background: none;
                    border: none;
                    cursor: pointer;
                    color: var(--slate-400);
                    transition: color 0.2s;
                    padding: 4px;
                }

                .topup-pw-toggle:hover {
                    color: var(--slate-600);
                }

                .topup-pw-error {
                    font-size: 0.75rem;
                    color: #dc2626;
                    font-weight: 600;
                    min-height: 1.25rem;
                    margin-bottom: 1rem;
                }

                .topup-pw-btns {
                    display: flex;
                    gap: 0.75rem;
                }

                .topup-pw-back {
                    flex: 0 0 auto;
                    height: 52px;
                    width: 52px;
                    border-radius: 14px;
                    border: 2px solid var(--slate-200);
                    background: white;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    cursor: pointer;
                    transition: all 0.2s;
                    color: var(--slate-500);
                }

                .topup-pw-back:hover {
                    border-color: var(--slate-400);
                    color: var(--slate-700);
                }

                /* ===== Success Overlay ===== */
                .topup-success-overlay {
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

                .topup-success-overlay.active {
                    opacity: 1;
                    pointer-events: all;
                }

                .success-check-wrap {
                    width: 120px;
                    height: 120px;
                    margin-bottom: 2rem;
                    position: relative;
                }

                .success-circle {
                    fill: none;
                    stroke: #22c55e;
                    stroke-width: 4;
                    stroke-dasharray: 330;
                    stroke-dashoffset: 330;
                    stroke-linecap: round;
                }

                .topup-success-overlay.active .success-circle {
                    animation: drawCircle 0.6s ease-out 0.1s forwards;
                }

                @keyframes drawCircle {
                    to {
                        stroke-dashoffset: 0;
                    }
                }

                .success-check {
                    fill: none;
                    stroke: #22c55e;
                    stroke-width: 5;
                    stroke-dasharray: 60;
                    stroke-dashoffset: 60;
                    stroke-linecap: round;
                    stroke-linejoin: round;
                }

                .topup-success-overlay.active .success-check {
                    animation: drawCheck 0.4s ease-out 0.6s forwards;
                }

                @keyframes drawCheck {
                    to {
                        stroke-dashoffset: 0;
                    }
                }

                .success-pulse {
                    position: absolute;
                    inset: -10px;
                    border-radius: 50%;
                    border: 3px solid rgba(34, 197, 94, 0.2);
                    opacity: 0;
                }

                .topup-success-overlay.active .success-pulse {
                    animation: pulseRing 1s ease-out 0.8s forwards;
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

                .success-title {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.75rem;
                    font-weight: 800;
                    color: var(--slate-900);
                    margin-bottom: 0.5rem;
                    opacity: 0;
                }

                .topup-success-overlay.active .success-title {
                    animation: fadeSlideUp 0.5s ease-out 0.8s forwards;
                }

                .success-amount-display {
                    font-family: 'Outfit', sans-serif;
                    font-size: 2.5rem;
                    font-weight: 800;
                    color: var(--primary);
                    margin-bottom: 0.5rem;
                    opacity: 0;
                }

                .topup-success-overlay.active .success-amount-display {
                    animation: fadeSlideUp 0.5s ease-out 1s forwards;
                }

                .success-subtitle {
                    font-size: 0.9375rem;
                    color: var(--slate-500);
                    margin-bottom: 2rem;
                    opacity: 0;
                }

                .topup-success-overlay.active .success-subtitle {
                    animation: fadeSlideUp 0.5s ease-out 1.1s forwards;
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

                /* Confetti */
                .confetti-container {
                    position: absolute;
                    top: 0;
                    left: 0;
                    width: 100%;
                    height: 100%;
                    pointer-events: none;
                    overflow: hidden;
                }

                .confetti-piece {
                    position: absolute;
                    width: 10px;
                    height: 10px;
                    border-radius: 2px;
                    opacity: 0;
                }

                .topup-success-overlay.active .confetti-piece {
                    animation: confettiFall 2s ease-out forwards;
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

                @keyframes spin {
                    from {
                        transform: rotate(0deg);
                    }

                    to {
                        transform: rotate(360deg);
                    }
                }

                /* ===== Shared Modal Base ===== */
                .qa-modal-overlay {
                    position: fixed;
                    inset: 0;
                    background: rgba(0, 0, 0, 0.5);
                    backdrop-filter: blur(6px);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    z-index: 1000;
                    opacity: 0;
                    pointer-events: none;
                    transition: opacity 0.25s ease;
                }

                .qa-modal-overlay.active {
                    opacity: 1;
                    pointer-events: all;
                }

                .qa-modal {
                    background: white;
                    border-radius: 24px;
                    padding: 2.5rem;
                    width: 100%;
                    box-shadow: 0 25px 60px rgba(0, 0, 0, 0.25);
                    transform: translateY(30px) scale(0.95);
                    transition: transform 0.35s cubic-bezier(0.16, 1, 0.3, 1);
                }

                .qa-modal-overlay.active .qa-modal {
                    transform: translateY(0) scale(1);
                }

                .qa-modal-sm {
                    max-width: 440px;
                }

                .qa-modal-md {
                    max-width: 560px;
                }

                .qa-modal-lg {
                    max-width: 640px;
                    max-height: 80vh;
                    overflow-y: auto;
                }

                .qa-modal-header {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    margin-bottom: 1.5rem;
                }

                .qa-modal-header h2 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.375rem;
                    font-weight: 700;
                    color: var(--slate-900);
                }

                .qa-close-btn {
                    width: 36px;
                    height: 36px;
                    border-radius: 50%;
                    border: 1px solid var(--slate-200);
                    background: var(--slate-50);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    cursor: pointer;
                    transition: all 0.2s;
                    color: var(--slate-500);
                }

                .qa-close-btn:hover {
                    background: var(--slate-100);
                    color: var(--slate-900);
                }

                /* Form elements */
                .qa-form-group {
                    margin-bottom: 1.25rem;
                }

                .qa-form-group label {
                    display: block;
                    font-size: 0.8125rem;
                    font-weight: 600;
                    color: var(--slate-600);
                    margin-bottom: 0.5rem;
                }

                .qa-input {
                    width: 100%;
                    height: 48px;
                    border-radius: 12px;
                    border: 2px solid var(--slate-200);
                    padding: 0 1rem;
                    font-size: 0.9375rem;
                    font-family: inherit;
                    font-weight: 500;
                    color: var(--slate-900);
                    outline: none;
                    transition: all 0.2s;
                    background: var(--slate-50);
                }

                .qa-input:focus {
                    border-color: var(--primary);
                    background: white;
                    box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.1);
                }

                .qa-input::placeholder {
                    color: var(--slate-400);
                    font-weight: 400;
                }

                .qa-textarea {
                    width: 100%;
                    min-height: 80px;
                    border-radius: 12px;
                    border: 2px solid var(--slate-200);
                    padding: 0.75rem 1rem;
                    font-size: 0.875rem;
                    font-family: inherit;
                    font-weight: 500;
                    color: var(--slate-900);
                    outline: none;
                    transition: all 0.2s;
                    background: var(--slate-50);
                    resize: vertical;
                }

                .qa-textarea:focus {
                    border-color: var(--primary);
                    background: white;
                    box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.1);
                }

                .qa-btn-primary {
                    width: 100%;
                    height: 52px;
                    border-radius: 12px;
                    border: none;
                    font-family: 'Outfit', sans-serif;
                    font-size: 1rem;
                    font-weight: 700;
                    color: white;
                    background: #3b5bdb;
                    cursor: pointer;
                    transition: all 0.2s;
                    box-shadow: 0 4px 14px rgba(59, 91, 219, 0.3);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    gap: 0.5rem;
                }

                .qa-btn-primary:hover {
                    background: #4c6ef5;
                    transform: translateY(-2px);
                    box-shadow: 0 8px 24px rgba(59, 91, 219, 0.4);
                }

                .qa-btn-primary:disabled {
                    background: #a5b4fc;
                    box-shadow: none;
                    cursor: not-allowed;
                    transform: none;
                }

                /* Bill Pay categories */
                .bill-categories {
                    display: grid;
                    grid-template-columns: repeat(4, 1fr);
                    gap: 0.625rem;
                    margin-bottom: 1.5rem;
                }

                .bill-cat-btn {
                    display: flex;
                    flex-direction: column;
                    align-items: center;
                    gap: 0.5rem;
                    padding: 0.875rem 0.5rem;
                    border-radius: 12px;
                    border: 2px solid var(--slate-200);
                    background: white;
                    cursor: pointer;
                    transition: all 0.2s;
                    font-family: inherit;
                }

                .bill-cat-btn:hover {
                    border-color: var(--primary);
                }

                .bill-cat-btn.active {
                    border-color: var(--primary);
                    background: #eff6ff;
                }

                .bill-cat-icon {
                    width: 40px;
                    height: 40px;
                    border-radius: 10px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 20px;
                }

                .bill-cat-btn span:last-child {
                    font-size: 0.6875rem;
                    font-weight: 600;
                    color: var(--slate-600);
                }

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
        </head>

        <body>
            <div class="app-layout">
                <jsp:include page="/WEB-INF/includes/sidebar.jsp" />
                <div class="main-content">
                    <jsp:include page="/WEB-INF/includes/header.jsp" />
                    <main class="main-scroll">
                        <div class="container-xl">
                            <!-- Welcome -->
                            <div class="dash-welcome dash-animate dash-animate-1">
                                <div class="dash-welcome-row">
                                    <div>
                                        <h1>Welcome back, <span id="dash-username">User</span>!</h1>
                                        <p id="dash-greeting">Here's what's happening with your finances today.</p>
                                    </div>
                                    <div class="dash-date-badge" id="dash-date">
                                        <span class="material-symbols-outlined">calendar_today</span>
                                        <span id="dash-date-text">Loading...</span>
                                    </div>
                                </div>
                            </div>

                            <div class="dash-grid">
                                <!-- Left Column -->
                                <div class="dash-col">

                                    <!-- Balance Card -->
                                    <div class="balance-card dash-animate dash-animate-2">
                                        <div class="balance-shimmer"></div>
                                        <div class="balance-deco balance-deco-1"></div>
                                        <div class="balance-deco balance-deco-2"></div>
                                        <div class="balance-deco balance-deco-3"></div>
                                        <div class="balance-card-inner">
                                            <div>
                                                <div class="balance-label">
                                                    <span class="material-symbols-outlined"
                                                        style="font-size:16px">account_balance_wallet</span>
                                                    TOTAL BALANCE (<span id="balance-currency">MYR</span>)
                                                </div>
                                                <h2 id="balance-amount" class="balance-total">RM 0.00</h2>
                                                <span class="balance-status">
                                                    <span class="material-symbols-outlined"
                                                        style="font-size:14px">verified</span>
                                                    Active &bull; Verified
                                                </span>
                                            </div>
                                            <button class="btn-add-money" onclick="openTopUpModal()">
                                                <span class="material-symbols-outlined"
                                                    style="font-size:20px">add</span>
                                                Add Money
                                            </button>
                                        </div>
                                    </div>

                                    <!-- Stats Row -->
                                    <div class="stats-row dash-animate dash-animate-3">
                                        <!-- Income Card -->
                                        <div class="stat-card income">
                                            <svg class="stat-sparkline" viewBox="0 0 80 32">
                                                <path d="M0,28 Q10,26 20,20 T40,16 T60,8 T80,4" />
                                            </svg>
                                            <div class="stat-card-header">
                                                <div class="stat-icon-wrap">
                                                    <div class="stat-icon income">
                                                        <span class="material-symbols-outlined">trending_up</span>
                                                    </div>
                                                    <span class="stat-trend up">
                                                        <span class="material-symbols-outlined">arrow_upward</span>
                                                        12%
                                                    </span>
                                                </div>
                                            </div>
                                            <div class="stat-body">
                                                <div class="stat-label">Total Income</div>
                                                <div class="stat-amount" id="stat-income">RM 0.00</div>
                                            </div>
                                            <div class="stat-comparison">
                                                <div class="stat-comparison-bar">
                                                    <div class="stat-comparison-fill" style="width: 75%"></div>
                                                </div>
                                                <div class="stat-comparison-label">
                                                    <span>vs last month</span>
                                                    <span>+RM 1,240</span>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Expenses Card -->
                                        <div class="stat-card expense">
                                            <svg class="stat-sparkline" viewBox="0 0 80 32">
                                                <path d="M0,8 Q10,10 20,16 T40,20 T60,24 T80,28" />
                                            </svg>
                                            <div class="stat-card-header">
                                                <div class="stat-icon-wrap">
                                                    <div class="stat-icon expense">
                                                        <span class="material-symbols-outlined">trending_down</span>
                                                    </div>
                                                    <span class="stat-trend down">
                                                        <span class="material-symbols-outlined">arrow_downward</span>
                                                        5%
                                                    </span>
                                                </div>
                                            </div>
                                            <div class="stat-body">
                                                <div class="stat-label">Total Expenses</div>
                                                <div class="stat-amount" id="stat-expenses">RM 0.00</div>
                                            </div>
                                            <div class="stat-comparison">
                                                <div class="stat-comparison-bar">
                                                    <div class="stat-comparison-fill" style="width: 45%"></div>
                                                </div>
                                                <div class="stat-comparison-label">
                                                    <span>vs last month</span>
                                                    <span>-RM 320</span>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Savings Card -->
                                        <div class="stat-card savings">
                                            <svg class="stat-sparkline" viewBox="0 0 80 32">
                                                <path d="M0,24 Q15,22 25,18 T45,14 T60,10 T80,6" />
                                            </svg>
                                            <div class="stat-card-header">
                                                <div class="stat-icon-wrap">
                                                    <div class="stat-icon savings">
                                                        <span class="material-symbols-outlined">savings</span>
                                                    </div>
                                                    <span class="stat-trend up">
                                                        <span class="material-symbols-outlined">arrow_upward</span>
                                                        8%
                                                    </span>
                                                </div>
                                            </div>
                                            <div class="stat-body">
                                                <div class="stat-label">Total Savings</div>
                                                <div class="stat-amount" id="stat-savings">RM 0.00</div>
                                            </div>
                                            <div class="stat-comparison">
                                                <div class="stat-comparison-bar">
                                                    <div class="stat-comparison-fill" style="width: 62%"></div>
                                                </div>
                                                <div class="stat-comparison-label">
                                                    <span>vs last month</span>
                                                    <span>+RM 890</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Quick Actions -->
                                    <div class="dash-animate dash-animate-4">
                                        <h3 class="dash-section-title">Quick Actions</h3>
                                        <div class="qa-grid">
                                            <button class="qa-card" onclick="openSendModal()">
                                                <div class="qa-icon qa-icon-blue">
                                                    <span class="material-symbols-outlined">send</span>
                                                </div>
                                                <span class="qa-card-label">Send</span>
                                            </button>
                                            <button class="qa-card" onclick="openTopUpModal()">
                                                <div class="qa-icon qa-icon-purple">
                                                    <span class="material-symbols-outlined">download</span>
                                                </div>
                                                <span class="qa-card-label">Top Up</span>
                                            </button>
                                            <!-- <button class="qa-card" onclick="openBillPayModal()">
                                                <div class="qa-icon qa-icon-orange">
                                                    <span class="material-symbols-outlined">receipt_long</span>
                                                </div>
                                                <span class="qa-card-label">Bill Pay</span>
                                            </button> -->
                                            <button class="qa-card qa-payment-code" onclick="openPaymentCodeModal()">
                                                <div class="qa-icon qa-icon-pink">
                                                    <span class="material-symbols-outlined">qr_code_scanner</span>
                                                </div>
                                                <span class="qa-card-label">Payment Code</span>
                                            </button>
                                            <button class="qa-card" onclick="openHistoryModal()">
                                                <div class="qa-icon qa-icon-green">
                                                    <span class="material-symbols-outlined">history</span>
                                                </div>
                                                <span class="qa-card-label">History</span>
                                            </button>
                                        </div>
                                    </div>


                                </div>

                                <!-- Right Column -->
                                <div class="dash-col">

                                    <!-- Wallet Info -->
                                    <div class="dash-card dash-card-padded dash-animate dash-animate-3">
                                        <h3 class="dash-section-title">Account Details</h3>
                                        <div class="info-row">
                                            <span class="info-label">
                                                <span class="material-symbols-outlined">currency_exchange</span>
                                                Currency
                                            </span>
                                            <!-- Button triggers Currency Select Modal -->
                                            <button onclick="toggleCurrencyPopup()"
                                                style="display:flex; align-items:center; gap:0.5rem; padding:0.375rem 0.75rem; border-radius:8px; border:1px solid var(--slate-200); background:white; cursor:pointer; font-family:'Outfit',sans-serif; font-size:0.875rem; font-weight:600; color:var(--slate-700)">
                                                <span id="current-currency-flag" style="font-size:16px;">🇲🇾</span>
                                                <span id="current-currency-text">MYR (RM)</span>
                                                <span class="material-symbols-outlined"
                                                    style="font-size:16px">expand_more</span>
                                            </button>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">
                                                <span class="material-symbols-outlined">toggle_on</span>
                                                Status
                                            </span>
                                            <span class="info-value status-active">Active</span>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">
                                                <span class="material-symbols-outlined">verified_user</span>
                                                Verification
                                            </span>
                                            <span class="info-value status-verified">Verified</span>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">
                                                <span class="material-symbols-outlined">shield</span>
                                                Security
                                            </span>
                                            <span class="info-value" style="color:#16a34a">Strong</span>
                                        </div>
                                    </div>

                                    <!-- Monthly Spending Limit -->
                                    <div class="dash-card dash-card-padded dash-animate dash-animate-4">
                                        <h3 class="dash-section-title">Monthly Spending</h3>
                                        <div class="info-row">
                                            <span class="info-label">
                                                <span class="material-symbols-outlined">speed</span>
                                                Budget Limit
                                            </span>
                                            <span id="spending-limit-amount" class="info-value">Not set</span>
                                        </div>
                                        <div class="spending-progress">
                                            <div class="spending-bar-bg">
                                                <div id="spending-limit-bar" class="spending-bar-fill" style="width:0%">
                                                </div>
                                            </div>
                                            <div class="spending-label-row">
                                                <span>RM 0 spent</span>
                                                <span id="spending-limit-label">No limit</span>
                                            </div>
                                        </div>
                                        <button class="btn btn-outline btn-full"
                                            style="margin-top:1rem;border-radius:12px;font-weight:600;display:flex;align-items:center;justify-content:center;gap:0.375rem"
                                            onclick="toggleLimitPopup()">
                                            <span class="material-symbols-outlined" style="font-size:18px">tune</span>
                                            Adjust Limit
                                        </button>
                                    </div>


                                    <!-- Quick Tip -->
                                    <div class="tip-card dash-animate dash-animate-6">
                                        <div class="tip-card-label">
                                            <span class="material-symbols-outlined"
                                                style="font-size:18px">lightbulb</span>
                                            Quick Tip
                                        </div>
                                        <p>Set a spending limit to stay on top of your budget. You can adjust it anytime
                                            from this dashboard.</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </main>
                </div>
            </div>

            <!-- Currency Selector Popup Overlay -->
            <div class="qa-modal-overlay" id="currency-select-popup"
                onclick="if(event.target===this) toggleCurrencyPopup()">
                <div class="qa-modal qa-modal-sm" style="max-height:80vh; overflow-y:auto;">
                    <div class="qa-modal-header">
                        <h2>Select Currency</h2>
                        <button class="qa-close-btn" onclick="toggleCurrencyPopup()">
                            <span class="material-symbols-outlined" style="font-size:20px">close</span>
                        </button>
                    </div>

                    <div style="display:flex; flex-direction:column; gap:0.5rem; padding-top:1rem;">
                        <button onclick="selectCurrency('MYR', 'RM', '🇲🇾')" class="currency-btn">
                            <span class="currency-flag">
                                <svg viewBox="0 0 72 36" width="36" height="28">
                                    <!-- 14 Red stripes -->
                                    <rect fill="#CC0000" x="0" y="0" width="72" height="36" />
                                    <!-- 7 White stripes -->
                                    <rect fill="#FFFFFF" x="0" y="2.57" width="72" height="2.57" />
                                    <rect fill="#FFFFFF" x="0" y="7.71" width="72" height="2.57" />
                                    <rect fill="#FFFFFF" x="0" y="12.85" width="72" height="2.57" />
                                    <rect fill="#FFFFFF" x="0" y="18" width="72" height="2.57" />
                                    <rect fill="#FFFFFF" x="0" y="23.14" width="72" height="2.57" />
                                    <rect fill="#FFFFFF" x="0" y="28.28" width="72" height="2.57" />
                                    <!-- Blue canton -->
                                    <rect fill="#000066" x="0" y="0" width="36" height="20" />
                                    <!-- Yellow crescent -->
                                    <circle fill="#FFCC00" cx="14" cy="10" r="6" />
                                    <circle fill="#000066" cx="15" cy="10" r="5" />
                                    <!-- 14-point star -->
                                    <polygon fill="#FFCC00"
                                        points="18,5 19,8 22,8 20,10 21,13 18,11 15,13 16,10 14,8 17,8" />
                                </svg>
                            </span>
                            <div style="text-align:left">
                                <div style="font-weight:700; color:var(--slate-900)">Malaysian Ringgit</div>
                                <div style="font-size:0.75rem; color:var(--slate-500)">MYR (RM)</div>
                            </div>
                        </button>

                        <button onclick="selectCurrency('USD', '$', '🇺🇸')" class="currency-btn">
                            <span class="currency-flag">
                                <svg viewBox="0 0 72 36" width="36" height="28">
                                    <path fill="#B22234" d="M0 0h72v36H0z" />
                                    <path fill="#FFFFFF"
                                        d="M0 2.77h72v2.77H0zm0 5.54h72v2.77H0zm0 5.54h72v2.77H0zm0 5.54h72v2.77H0zm0 5.54h72v2.77H0zm0 5.54h72v2.77H0zm0 5.54h72v2.77H0z" />
                                    <path fill="#3C3B6E" d="M0 0h30v20H0z" />
                                    <g fill="#FFFFFF">
                                        <path
                                            d="M2 1.5h1v1H2zm2 0h1v1H4zm2 0h1v1H6zm2 0h1v1H8zm2 0h1v1h-1zM2 3.5h1v1H2zm2 0h1v1H4zm2 0h1v1H6zm2 0h1v1H8zm2 0h1v1h-1zM2 5.5h1v1H2zm2 0h1v1H4zm2 0h1v1H6zm2 0h1v1H8zm2 0h1v1h-1zM2 7.5h1v1H2zm2 0h1v1H4zm2 0h1v1H6zm2 0h1v1H8zm2 0h1v1h-1zM2 9.5h1v1H2zm2 0h1v1H4zm2 0h1v1H6zm2 0h1v1H8zm2 0h1v1h-1zM2 11.5h1v1H2zm2 0h1v1H4zm2 0h1v1H6zm2 0h1v1H8zm2 0h1v1h-1zM2 13.5h1v1H2zm2 0h1v1H4zm2 0h1v1H6zm2 0h1v1H8zm2 0h1v1h-1zM2 15.5h1v1H2zm2 0h1v1H4zm2 0h1v1H6zm2 0h1v1H8zm2 0h1v1h-1zM2 17.5h1v1H2zm2 0h1v1H4zm2 0h1v1H6zm2 0h1v1H8zm2 0h1v1h-1z" />
                                    </g>
                                </svg>
                            </span>
                            <div style="text-align:left">
                                <div style="font-weight:700; color:var(--slate-900)">US Dollar</div>
                                <div style="font-size:0.75rem; color:var(--slate-500)">USD ($)</div>
                            </div>
                        </button>

                        <button onclick="selectCurrency('EUR', '€', '🇪🇺')" class="currency-btn">
                            <span class="currency-flag">
                                <svg viewBox="0 0 72 36" width="36" height="28">
                                    <path fill="#003399" d="M0 0h72v36H0z" />
                                    <g fill="#FFCC00">
                                        <path d="M36 4l.8 2.4h2.5l-2 1.5.8 2.4-2-1.5-2 1.5.8-2.4-2-1.5h2.5z" />
                                        <path d="M36 10l.8 2.4h2.5l-2 1.5.8 2.4-2-1.5-2 1.5.8-2.4-2-1.5h2.5z" />
                                        <path d="M36 16l.8 2.4h2.5l-2 1.5.8 2.4-2-1.5-2 1.5.8-2.4-2-1.5h2.5z" />
                                        <path d="M36 22l.8 2.4h2.5l-2 1.5.8 2.4-2-1.5-2 1.5.8-2.4-2-1.5h2.5z" />
                                        <path d="M36 28l.8 2.4h2.5l-2 1.5.8 2.4-2-1.5-2 1.5.8-2.4-2-1.5h2.5z" />
                                    </g>
                                </svg>
                            </span>
                            <div style="text-align:left">
                                <div style="font-weight:700; color:var(--slate-900)">Euro</div>
                                <div style="font-size:0.75rem; color:var(--slate-500)">EUR (€)</div>
                            </div>
                        </button>

                        <button onclick="selectCurrency('SGD', 'S$', '🇸🇬')" class="currency-btn">
                            <span class="currency-flag">
                                <svg viewBox="0 0 72 36" width="36" height="28">
                                    <path fill="#ED2939" d="M0 0h72v18H0z" />
                                    <path fill="#FFFFFF" d="M0 18h72v18H0z" />
                                    <g fill="#FFFFFF">
                                        <path d="M18 5l2.5 7.5h8l-6.5 5 2.5 7.5-6.5-5-6.5 5 2.5-7.5-6.5-5h8z" />
                                    </g>
                                </svg>
                            </span>
                            <div style="text-align:left">
                                <div style="font-weight:700; color:var(--slate-900)">Singapore Dollar</div>
                                <div style="font-size:0.75rem; color:var(--slate-500)">SGD (S$)</div>
                            </div>
                        </button>

                        <button onclick="selectCurrency('GBP', '£', '🇬🇧')" class="currency-btn">
                            <span class="currency-flag">
                                <svg viewBox="0 0 72 36" width="36" height="28">
                                    <path fill="#012169" d="M0 0h72v36H0z" />
                                    <path fill="#FFFFFF" d="M0 0l72 36M72 0L0 36" stroke="#FFFFFF" stroke-width="12" />
                                    <path fill="#C8102E" d="M0 0l72 36M72 0L0 36" stroke="#C8102E" stroke-width="8" />
                                    <path fill="#FFFFFF" d="M36 0v36M0 18h72" stroke="#FFFFFF" stroke-width="20" />
                                    <path fill="#C8102E" d="M36 0v36M0 18h72" stroke="#C8102E" stroke-width="12" />
                                </svg>
                            </span>
                            <div style="text-align:left">
                                <div style="font-weight:700; color:var(--slate-900)">British Pound</div>
                                <div style="font-size:0.75rem; color:var(--slate-500)">GBP (£)</div>
                            </div>
                        </button>

                        <button onclick="selectCurrency('AUD', 'A$', '🇦🇺')" class="currency-btn">
                            <span class="currency-flag">
                                <svg viewBox="0 0 72 36" width="36" height="28">
                                    <path fill="#012169" d="M0 0h72v36H0z" />
                                    <path fill="#FFFFFF" d="M0 0l36 18M36 0L0 18" stroke="#FFFFFF" stroke-width="6" />
                                    <path fill="#C8102E" d="M0 0l36 18M36 0L0 18" stroke="#C8102E" stroke-width="4" />
                                    <path fill="#FFFFFF" d="M18 0v18M0 9h36" stroke="#FFFFFF" stroke-width="10" />
                                    <path fill="#C8102E" d="M18 0v18M0 9h36" stroke="#C8102E" stroke-width="6" />
                                    <g fill="#FFFFFF">
                                        <path d="M54 3l2 6h6l-5 4 2 6-5-4-5 4 2-6-5-4h6z" />
                                        <path d="M54 12l2 6h6l-5 4 2 6-5-4-5 4 2-6-5-4h6z" />
                                        <path d="M54 21l2 6h6l-5 4 2 6-5-4-5 4 2-6-5-4h6z" />
                                    </g>
                                </svg>
                            </span>
                            <div style="text-align:left">
                                <div style="font-weight:700; color:var(--slate-900)">Australian Dollar</div>
                                <div style="font-size:0.75rem; color:var(--slate-500)">AUD (A$)</div>
                            </div>
                        </button>

                        <button onclick="selectCurrency('JPY', '¥', '🇯🇵')" class="currency-btn">
                            <span class="currency-flag">
                                <svg viewBox="0 0 72 36" width="36" height="28">
                                    <path fill="#FFFFFF" d="M0 0h72v36H0z" />
                                    <circle fill="#BC002D" cx="36" cy="18" r="12" />
                                </svg>
                            </span>
                            <div style="text-align:left">
                                <div style="font-weight:700; color:var(--slate-900)">Japanese Yen</div>
                                <div style="font-size:0.75rem; color:var(--slate-500)">JPY (¥)</div>
                            </div>
                        </button>
                    </div>
                </div>
            </div>

            <style>
                .currency-btn {
                    display: flex;
                    align-items: center;
                    gap: 1rem;
                    padding: 1rem;
                    width: 100%;
                    background: white;
                    border: 1px solid var(--slate-200);
                    border-radius: 12px;
                    cursor: pointer;
                    transition: all 0.2s;
                    font-family: 'Outfit', sans-serif;
                }

                .currency-btn:hover {
                    border-color: var(--primary);
                    background: #eff6ff;
                }

                .currency-flag {
                    font-size: 28px;
                    line-height: 1;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    width: 48px;
                    height: 48px;
                    background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
                    border-radius: 50%;
                    border: 1px solid #e2e8f0;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
                }
            </style>

            <!-- Spending Limit Popup Overlay - Premium Redesign -->
            <div class="qa-modal-overlay limit-overlay" id="spending-limit-popup"
                onclick="if(event.target===this) toggleLimitPopup()">
                <div class="limit-modal">

                    <!-- Header -->
                    <div class="limit-header">
                        <button class="limit-close-btn" onclick="toggleLimitPopup()">
                            <span class="material-symbols-outlined">close</span>
                        </button>
                        <div class="limit-icon-wrap">
                            <div class="limit-icon">
                                <span class="material-symbols-outlined">savings</span>
                            </div>
                        </div>
                        <h2 class="limit-title">Set Spending Limit</h2>
                        <p class="limit-subtitle">Control your monthly budget with a<br>personalized spending cap</p>
                    </div>

                    <!-- Budget Display -->
                    <div class="limit-budget-display">
                        <div class="limit-budget-label">MONTHLY BUDGET</div>
                        <div class="limit-budget-amount" id="spending-limit-display">RM 10,000.00</div>
                        <div class="limit-budget-range">
                            <span class="limit-range-min">RM 0</span>
                            <div class="limit-range-track">
                                <div class="limit-range-fill" id="limit-range-fill" style="width: 100%;"></div>
                                <div class="limit-range-marks">
                                    <span></span><span></span><span></span><span></span><span></span>
                                </div>
                            </div>
                            <span class="limit-range-max">RM 10,000+</span>
                        </div>
                    </div>

                    <!-- Custom Slider -->
                    <div class="limit-slider-container">
                        <input type="range" id="spending-limit-slider" class="limit-slider" min="0" max="10000"
                            step="50" value="10000" oninput="onLimitSliderChange(this.value)" />
                        <div class="limit-slider-thumb-wrapper" id="limit-slider-thumb">
                            <div class="limit-slider-thumb-inner"></div>
                        </div>
                    </div>

                    <!-- Quick Presets -->
                    <div class="limit-presets">
                        <button class="limit-preset" onclick="setLimitPreset(500)">RM 500</button>
                        <button class="limit-preset" onclick="setLimitPreset(1000)">RM 1,000</button>
                        <button class="limit-preset" onclick="setLimitPreset(2500)">RM 2,500</button>
                        <button class="limit-preset" onclick="setLimitPreset(5000)">RM 5,000</button>
                    </div>

                    <!-- Save Button -->
                    <button class="limit-save-btn" id="save-limit-btn" onclick="saveSpendingLimit()">
                        <span class="limit-btn-icon">
                            <span class="material-symbols-outlined">check_circle</span>
                        </span>
                        <span class="limit-btn-text">Save Limit</span>
                    </button>
                </div>
            </div>

            <style>
                /* Spending Limit Modal - Premium Design */
                .limit-overlay {
                    backdrop-filter: blur(12px);
                    background: rgba(15, 23, 42, 0.6);
                }

                .limit-modal {
                    position: relative;
                    width: 100%;
                    max-width: 440px;
                    background: linear-gradient(145deg, #ffffff 0%, #f8fafc 100%);
                    border-radius: 28px;
                    padding: 2.5rem;
                    box-shadow:
                        0 25px 60px -12px rgba(0, 0, 0, 0.25),
                        0 0 0 1px rgba(255, 255, 255, 0.5) inset;
                    transform: scale(0.95) translateY(20px);
                    opacity: 0;
                    transition: all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
                    overflow: hidden;
                }

                .limit-overlay.active .limit-modal {
                    transform: scale(1) translateY(0);
                    opacity: 1;
                }

                .limit-modal-glow {
                    position: absolute;
                    top: -50%;
                    left: -50%;
                    width: 200%;
                    height: 200%;
                    background: radial-gradient(ellipse at 50% 0%, rgba(59, 130, 246, 0.08) 0%, transparent 50%);
                    pointer-events: none;
                }

                /* Header */
                .limit-header {
                    text-align: center;
                    margin-bottom: 2rem;
                    position: relative;
                }

                .limit-close-btn {
                    position: absolute;
                    top: -0.5rem;
                    right: -0.5rem;
                    width: 40px;
                    height: 40px;
                    border-radius: 50%;
                    border: none;
                    background: rgba(241, 245, 249, 0.8);
                    color: #64748b;
                    cursor: pointer;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    transition: all 0.2s;
                    backdrop-filter: blur(8px);
                }

                .limit-close-btn:hover {
                    background: rgba(226, 232, 240, 1);
                    color: #0f172a;
                    transform: rotate(90deg);
                }

                .limit-close-btn .material-symbols-outlined {
                    font-size: 20px;
                }

                .limit-icon-wrap {
                    margin-bottom: 1.25rem;
                }

                .limit-icon {
                    width: 72px;
                    height: 72px;
                    border-radius: 24px;
                    background: linear-gradient(135deg, #eff6ff 0%, #dbeafe 50%, #bfdbfe 100%);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    margin: 0 auto;
                    box-shadow:
                        0 10px 30px -8px rgba(59, 130, 246, 0.3),
                        0 4px 10px -4px rgba(59, 130, 246, 0.2),
                        0 0 0 1px rgba(255, 255, 255, 0.5) inset;
                    position: relative;
                    overflow: hidden;
                }

                .limit-icon::before {
                    content: '';
                    position: absolute;
                    inset: 0;
                    background: radial-gradient(circle at 30% 30%, rgba(59, 130, 246, 0.3) 0%, transparent 70%);
                }

                .limit-icon .material-symbols-outlined {
                    font-size: 36px;
                    color: #2563eb;
                    position: relative;
                    z-index: 1;
                }

                .limit-title {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.5rem;
                    font-weight: 700;
                    color: #0f172a;
                    margin-bottom: 0.5rem;
                }

                .limit-subtitle {
                    font-size: 0.875rem;
                    color: #64748b;
                    line-height: 1.5;
                    max-width: 280px;
                    margin: 0 auto;
                }

                /* Budget Display */
                .limit-budget-display {
                    background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
                    border-radius: 20px;
                    padding: 1.75rem;
                    margin-bottom: 1.5rem;
                    border: 1px solid rgba(226, 232, 240, 0.8);
                    position: relative;
                    overflow: hidden;
                }

                .limit-budget-display::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 3px;
                    background: linear-gradient(90deg, #3b82f6, #8b5cf6);
                    border-radius: 20px 20px 0 0;
                }

                .limit-budget-label {
                    font-size: 0.75rem;
                    font-weight: 600;
                    color: #64748b;
                    text-transform: uppercase;
                    letter-spacing: 0.08em;
                    margin-bottom: 0.5rem;
                }

                .limit-budget-amount {
                    font-family: 'Outfit', sans-serif;
                    font-size: 2.75rem;
                    font-weight: 800;
                    color: #2563eb;
                    letter-spacing: -0.02em;
                    margin-bottom: 1rem;
                    background: linear-gradient(135deg, #2563eb 0%, #4f46e5 100%);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                    background-clip: text;
                }

                .limit-budget-range {
                    display: flex;
                    align-items: center;
                    gap: 0.75rem;
                }

                .limit-range-min,
                .limit-range-max {
                    font-size: 0.6875rem;
                    font-weight: 600;
                    color: #94a3b8;
                    white-space: nowrap;
                }

                .limit-range-track {
                    flex: 1;
                    height: 8px;
                    background: #e2e8f0;
                    border-radius: 999px;
                    position: relative;
                    overflow: hidden;
                }

                .limit-range-fill {
                    position: absolute;
                    top: 0;
                    left: 0;
                    height: 100%;
                    width: 0%;
                    background: linear-gradient(90deg, #3b82f6, #8b5cf6);
                    border-radius: 999px;
                    transition: width 0.3s cubic-bezier(0.16, 1, 0.3, 1);
                }

                .limit-range-marks {
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 100%;
                    display: flex;
                    justify-content: space-between;
                    padding: 0 2px;
                }

                .limit-range-marks span {
                    width: 2px;
                    height: 4px;
                    background: rgba(255, 255, 255, 0.5);
                    border-radius: 1px;
                    margin-top: 2px;
                }

                /* Custom Slider */
                .limit-slider-container {
                    position: relative;
                    margin-bottom: 1.5rem;
                    padding: 0 0.5rem;
                }

                .limit-slider {
                    -webkit-appearance: none;
                    appearance: none;
                    width: 100%;
                    height: 6px;
                    background: transparent;
                    border-radius: 999px;
                    outline: none;
                    cursor: pointer;
                    position: relative;
                    z-index: 2;
                }

                .limit-slider::-webkit-slider-track {
                    height: 6px;
                    background: linear-gradient(90deg, #e2e8f0 0%, #e2e8f0 100%);
                    border-radius: 999px;
                }

                .limit-slider::-moz-range-track {
                    height: 6px;
                    background: linear-gradient(90deg, #e2e8f0 0%, #e2e8f0 100%);
                    border-radius: 999px;
                    border: none;
                }

                .limit-slider::-webkit-slider-thumb {
                    -webkit-appearance: none;
                    appearance: none;
                    width: 28px;
                    height: 28px;
                    border-radius: 50%;
                    background: linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
                    border: 3px solid #3b82f6;
                    box-shadow:
                        0 4px 12px rgba(59, 130, 246, 0.4),
                        0 0 0 4px rgba(59, 130, 246, 0.1);
                    cursor: grab;
                    transition: all 0.2s;
                    margin-top: -11px;
                }

                .limit-slider::-webkit-slider-thumb:hover {
                    transform: scale(1.15);
                    box-shadow:
                        0 6px 20px rgba(59, 130, 246, 0.5),
                        0 0 0 6px rgba(59, 130, 246, 0.15);
                }

                .limit-slider::-webkit-slider-thumb:active {
                    cursor: grabbing;
                    transform: scale(1.05);
                }

                .limit-slider::-moz-range-thumb {
                    width: 28px;
                    height: 28px;
                    border-radius: 50%;
                    background: linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
                    border: 3px solid #3b82f6;
                    box-shadow:
                        0 4px 12px rgba(59, 130, 246, 0.4),
                        0 0 0 4px rgba(59, 130, 246, 0.1);
                    cursor: grab;
                    transition: all 0.2s;
                }

                /* Presets */
                .limit-presets {
                    display: grid;
                    grid-template-columns: repeat(4, 1fr);
                    gap: 0.75rem;
                    margin-bottom: 1.5rem;
                }

                .limit-preset {
                    padding: 0.75rem 0.5rem;
                    border: 1.5px solid #e2e8f0;
                    border-radius: 12px;
                    background: white;
                    font-family: 'Outfit', sans-serif;
                    font-size: 0.8125rem;
                    font-weight: 600;
                    color: #475569;
                    cursor: pointer;
                    transition: all 0.2s;
                    text-align: center;
                }

                .limit-preset:hover {
                    border-color: #3b82f6;
                    color: #3b82f6;
                    background: #eff6ff;
                    transform: translateY(-2px);
                }

                .limit-preset.active {
                    border-color: #3b82f6;
                    background: linear-gradient(135deg, #3b82f6 0%, #4f46e5 100%);
                    color: white;
                    box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);
                }

                /* Save Button */
                .limit-save-btn {
                    width: 100%;
                    padding: 1rem 1.5rem;
                    border: none;
                    border-radius: 16px;
                    background: linear-gradient(135deg, #3b82f6 0%, #4f46e5 50%, #7c3aed 100%);
                    background-size: 200% 200%;
                    color: white;
                    font-family: 'Outfit', sans-serif;
                    font-size: 1rem;
                    font-weight: 700;
                    cursor: pointer;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    gap: 0.75rem;
                    transition: all 0.3s;
                    box-shadow: 0 4px 16px rgba(59, 130, 246, 0.35);
                    position: relative;
                    overflow: hidden;
                }

                .limit-save-btn::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: -100%;
                    width: 100%;
                    height: 100%;
                    background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
                    transition: left 0.5s;
                }

                .limit-save-btn:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 8px 24px rgba(59, 130, 246, 0.45);
                    background-position: 100% 0;
                }

                .limit-save-btn:hover::before {
                    left: 100%;
                }

                .limit-save-btn:active {
                    transform: translateY(0);
                }

                .limit-btn-icon {
                    display: flex;
                    align-items: center;
                }

                .limit-btn-icon .material-symbols-outlined {
                    font-size: 22px;
                }

                /* Responsive */
                @media (max-width: 480px) {
                    .limit-modal {
                        margin: 1rem;
                        padding: 1.75rem;
                    }

                    .limit-budget-amount {
                        font-size: 2.25rem;
                    }

                    .limit-presets {
                        grid-template-columns: repeat(2, 1fr);
                    }
                }
            </style>

            <!-- Top Up Modal -->
            <div class="qa-modal-overlay" id="topup-overlay" onclick="if(event.target===this) closeTopUpModal()">
                <div class="qa-modal qa-modal-sm" style="text-align:center;">
                    <!-- STEP 1: Amount Selection -->
                    <div id="topup-step-amount" class="topup-step">
                        <div class="qa-modal-header"
                            style="justify-content:center; position:relative; margin-bottom:1.5rem;">
                            <h2 style="font-size:1.25rem;">Top Up Wallet</h2>
                            <button class="qa-close-btn" onclick="closeTopUpModal()"
                                style="position:absolute; right:0; top:50%; transform:translateY(-50%);">
                                <span class="material-symbols-outlined" style="font-size:18px">close</span>
                            </button>
                        </div>

                        <div style="margin-bottom: 1.5rem;">
                            <div
                                style="font-size: 0.8125rem; font-weight: 600; color: var(--slate-500); margin-bottom: 0.5rem;">
                                Enter your preferred amount</div>
                            <div
                                style="font-family: 'Outfit', sans-serif; font-size: 3.5rem; font-weight: 800; color: #3b5bdb; line-height: 1;">
                                RM <span id="topup-display">0</span>
                            </div>
                            <div class="topup-min-note" id="topup-min-note"
                                style="margin-top: 0.5rem; font-size: 0.75rem; color: #a0aec0;">Min reload amount is RM
                                20</div>
                        </div>

                        <div
                            style="display:grid; grid-template-columns: repeat(3, 1fr); gap:0.75rem; margin-bottom:1.5rem;">
                            <button class="topup-preset-btn" onclick="selectTopUpPreset(this, 50)"
                                style="height:44px; border-radius:12px; border:2px solid #e2e8f0; background:white; font-family:'Outfit', sans-serif; font-size:0.875rem; font-weight:700; color:#1e293b; cursor:pointer;"
                                id="preset-50">RM 50</button>
                            <button class="topup-preset-btn" onclick="selectTopUpPreset(this, 100)"
                                style="height:44px; border-radius:12px; border:2px solid #e2e8f0; background:white; font-family:'Outfit', sans-serif; font-size:0.875rem; font-weight:700; color:#1e293b; cursor:pointer;"
                                id="preset-100">RM 100</button>
                            <button class="topup-preset-btn" onclick="selectTopUpPreset(this, 200)"
                                style="height:44px; border-radius:12px; border:2px solid #e2e8f0; background:white; font-family:'Outfit', sans-serif; font-size:0.875rem; font-weight:700; color:#1e293b; cursor:pointer;"
                                id="preset-200">RM 200</button>
                            <button class="topup-preset-btn" onclick="selectTopUpPreset(this, 300)"
                                style="height:44px; border-radius:12px; border:2px solid #e2e8f0; background:white; font-family:'Outfit', sans-serif; font-size:0.875rem; font-weight:700; color:#1e293b; cursor:pointer;"
                                id="preset-300">RM 300</button>
                            <button class="topup-preset-btn" onclick="selectTopUpPreset(this, 500)"
                                style="height:44px; border-radius:12px; border:2px solid #e2e8f0; background:white; font-family:'Outfit', sans-serif; font-size:0.875rem; font-weight:700; color:#1e293b; cursor:pointer;"
                                id="preset-500">RM 500</button>
                            <button class="topup-preset-btn" onclick="showCustomTopUp()"
                                style="height:44px; border-radius:12px; border:2px solid #e2e8f0; background:white; font-family:'Outfit', sans-serif; font-size:0.875rem; font-weight:700; color:#1e293b; cursor:pointer;"
                                id="preset-other">Other</button>
                        </div>

                        <div id="topup-custom-wrap" style="display:none; text-align:left; margin-bottom:1.5rem;">
                            <label
                                style="display:block; font-size:0.75rem; font-weight:600; color:var(--slate-600); margin-bottom:0.5rem;">Custom
                                Amount (RM)</label>
                            <input type="number" id="topup-custom-input" placeholder="Enter amount" min="20" step="1"
                                oninput="handleCustomTopUpInput(this)"
                                style="width:100%; height:48px; border-radius:10px; border:2px solid #3b5bdb; padding:0 1rem; font-family:'Outfit',sans-serif; font-size:1rem; font-weight:600; color:#1e293b; outline:none; text-align:center;" />
                        </div>

                        <button class="qa-btn-primary" id="topup-confirm-btn" onclick="showPasswordStep()">
                            <span class="material-symbols-outlined" style="font-size:20px">account_balance_wallet</span>
                            Top Up Now
                        </button>
                    </div>

                    <!-- STEP 2: Password Confirmation -->
                    <div id="topup-step-password" class="topup-step hidden" style="text-align:center;">
                        <div class="qa-modal-header"
                            style="justify-content:center; position:relative; margin-bottom:1.5rem;">
                            <h2 style="font-size:1.25rem;">Confirm Top Up</h2>
                            <button class="qa-close-btn" onclick="closeTopUpModal()"
                                style="position:absolute; right:0; top:50%; transform:translateY(-50%);">
                                <span class="material-symbols-outlined" style="font-size:18px">close</span>
                            </button>
                        </div>

                        <div
                            style="width:64px; height:64px; border-radius:50%; background:#e0e7ff; display:flex; align-items:center; justify-content:center; margin:0 auto 1rem;">
                            <span class="material-symbols-outlined" style="font-size:28px; color:#3b5bdb;">lock</span>
                        </div>

                        <div
                            style="font-family:'Outfit',sans-serif; font-size:1.25rem; font-weight:700; color:#1e293b; margin-bottom:0.5rem;">
                            Enter Your Password</div>
                        <div style="font-size:0.8125rem; color:#64748b; margin-bottom:1.5rem;">Confirm your identity to
                            proceed with the top up</div>

                        <div
                            style="display:inline-flex; align-items:center; justify-content:center; gap:0.5rem; background:#f8fafc; padding:0.5rem 1rem; border-radius:999px; margin-bottom:1.5rem; font-family:'Outfit',sans-serif; font-size:0.9375rem; font-weight:700; color:#0f172a;">
                            <span class="material-symbols-outlined"
                                style="font-size:20px; color:#3b5bdb;">account_balance_wallet</span>
                            RM <span id="topup-pw-amount">50</span>
                        </div>

                        <div style="position:relative; margin-bottom:1rem;">
                            <input type="password" id="topup-pw-input" placeholder="Enter password"
                                onkeydown="if(event.key==='Enter') processTopUp()"
                                style="width:100%; height:48px; border-radius:12px; border:2px solid #3b5bdb; padding:0 3rem 0 1rem; font-family:inherit; font-weight:600; color:#1e293b; outline:none; text-align:center; letter-spacing:0.1em;" />
                            <button onclick="togglePwVisibility()" type="button"
                                style="position:absolute; right:12px; top:50%; transform:translateY(-50%); background:none; border:none; cursor:pointer; color:#94a3b8; padding:4px;">
                                <span class="material-symbols-outlined" style="font-size:20px"
                                    id="pw-toggle-icon">visibility</span>
                            </button>
                        </div>
                        <div id="topup-pw-error"
                            style="font-size:0.75rem; color:#ef4444; font-weight:600; min-height:1rem; margin-bottom:1rem; text-align:left;">
                        </div>

                        <div style="display:flex; gap:0.75rem;">
                            <button onclick="backToAmountStep()"
                                style="flex:0 0 auto; width:52px; height:52px; border-radius:12px; border:1px solid #e2e8f0; background:white; display:flex; align-items:center; justify-content:center; cursor:pointer; color:#64748b;">
                                <span class="material-symbols-outlined" style="font-size:20px">arrow_back</span>
                            </button>
                            <button class="qa-btn-primary" id="topup-pw-confirm" onclick="processTopUp()"
                                style="flex:1;">
                                <span class="material-symbols-outlined" style="font-size:20px">verified_user</span>
                                Confirm & Top Up
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Success Overlay -->
            <div class="topup-success-overlay" id="topup-success-overlay">
                <div class="confetti-container" id="confetti-container"></div>
                <div class="success-check-wrap">
                    <svg viewBox="0 0 120 120" width="120" height="120">
                        <circle class="success-circle" cx="60" cy="60" r="52" />
                        <polyline class="success-check" points="38,62 52,76 82,46" />
                    </svg>
                    <div class="success-pulse"></div>
                </div>
                <div class="success-title" id="success-title-text">Top Up Successful!</div>
                <div class="success-amount-display" id="success-amount">RM 50.00</div>
                <div class="success-subtitle" id="success-subtitle-text">Your wallet has been topped up successfully
                </div>
            </div>

            <!-- ===== SEND MONEY MODAL ===== -->
            <div class="qa-modal-overlay" id="send-overlay" onclick="if(event.target===this) closeSendModal()">
                <div class="qa-modal qa-modal-sm">
                    <div class="qa-modal-header"
                        style="justify-content:center; position:relative; margin-bottom:1.5rem;">
                        <h2 style="font-size:1.25rem;">Send Money</h2>
                        <button class="qa-close-btn" onclick="closeSendModal()"
                            style="position:absolute; right:0; top:50%; transform:translateY(-50%);">
                            <span class="material-symbols-outlined" style="font-size:18px">close</span>
                        </button>
                    </div>
                    <div class="qa-form-group">
                        <label>Recipient (Email, Username, or Phone)</label>
                        <input type="text" class="qa-input" id="send-recipient"
                            style="border:1px solid #3b5bdb; border-radius:8px;"
                            placeholder="e.g. john@email.com or +60123456789" />
                    </div>
                    <div class="qa-form-group">
                        <label>Amount (RM)</label>
                        <input type="number" class="qa-input" id="send-amount" placeholder="0.00" min="1" step="0.01"
                            style="font-weight:700;font-size:1.125rem; border:1px solid #cbd5e1; border-radius:8px;" />
                    </div>
                    <div class="qa-form-group">
                        <label>Note (Optional)</label>
                        <textarea class="qa-textarea" id="send-note" placeholder="What's this for?"
                            style="border:1px solid #cbd5e1; border-radius:8px;"></textarea>
                    </div>
                    <button class="qa-btn-primary" id="send-confirm-btn" onclick="processSend()">
                        <span class="material-symbols-outlined" style="font-size:20px">send</span>
                        Send Money
                    </button>
                </div>
            </div>

            <!-- ===== BILL PAY MODAL ===== -->
            <div class="qa-modal-overlay" id="billpay-overlay" onclick="if(event.target===this) closeBillPayModal()">
                <div class="qa-modal qa-modal-md">
                    <div class="qa-modal-header"
                        style="justify-content:center; position:relative; margin-bottom:1.5rem;">
                        <h2 style="font-size:1.25rem;">Pay Bills</h2>
                        <button class="qa-close-btn" onclick="closeBillPayModal()"
                            style="position:absolute; right:0; top:50%; transform:translateY(-50%);">
                            <span class="material-symbols-outlined" style="font-size:18px">close</span>
                        </button>
                    </div>
                    <div class="bill-categories">
                        <button class="bill-cat-btn active" onclick="selectBillCat(this,'electricity')"
                            style="border-radius:12px;">
                            <div class="bill-cat-icon" style="background:#fef3c7;color:#d97706; border-radius:8px;">
                                <span class="material-symbols-outlined">bolt</span>
                            </div>
                            <span style="font-size:0.75rem; font-weight:600;">Electricity</span>
                        </button>
                        <button class="bill-cat-btn" onclick="selectBillCat(this,'water')" style="border-radius:12px;">
                            <div class="bill-cat-icon" style="background:#dbeafe;color:#2563eb; border-radius:8px;">
                                <span class="material-symbols-outlined">water_drop</span>
                            </div>
                            <span style="font-size:0.75rem; font-weight:600;">Water</span>
                        </button>
                        <button class="bill-cat-btn" onclick="selectBillCat(this,'internet')"
                            style="border-radius:12px;">
                            <div class="bill-cat-icon" style="background:#f3e8ff;color:#9333ea; border-radius:8px;">
                                <span class="material-symbols-outlined">wifi</span>
                            </div>
                            <span style="font-size:0.75rem; font-weight:600;">Internet</span>
                        </button>
                        <button class="bill-cat-btn" onclick="selectBillCat(this,'phone')" style="border-radius:12px;">
                            <div class="bill-cat-icon" style="background:#dcfce7;color:#16a34a; border-radius:8px;">
                                <span class="material-symbols-outlined">smartphone</span>
                            </div>
                            <span style="font-size:0.75rem; font-weight:600;">Phone</span>
                        </button>
                    </div>
                    <div class="qa-form-group">
                        <label>Biller / Provider</label>
                        <select class="qa-input" id="bill-provider"
                            style="cursor:pointer; border-radius:8px; border:1px solid #cbd5e1;">
                            <option value="">Select provider</option>
                            <option value="TNB">Tenaga Nasional (TNB)</option>
                            <option value="SESB">Sabah Electricity (SESB)</option>
                            <option value="SAJ">SAJ Ranhill (Water)</option>
                            <option value="SYABAS">Syabas (Water)</option>
                            <option value="TM">TM Unifi</option>
                            <option value="MAXIS">Maxis</option>
                            <option value="CELCOM">Celcom</option>
                            <option value="DIGI">Digi</option>
                        </select>
                    </div>
                    <div class="qa-form-group">
                        <label>Account Number</label>
                        <input type="text" class="qa-input" id="bill-account" placeholder="Enter your account number"
                            style="border-radius:8px; border:1px solid #cbd5e1;" />
                    </div>
                    <div class="qa-form-group">
                        <label>Amount (RM)</label>
                        <input type="number" class="qa-input" id="bill-amount" placeholder="0.00" min="1" step="0.01"
                            style="font-weight:700;font-size:1.125rem; border-radius:8px; border:1px solid #cbd5e1;" />
                    </div>
                    <button class="qa-btn-primary" id="billpay-confirm-btn" onclick="processBillPay()">
                        <span class="material-symbols-outlined" style="font-size:20px">receipt_long</span>
                        Pay Bill
                    </button>
                </div>
            </div>

            <!-- ===== PAYMENT CODE MODAL ===== -->
            <div class="qa-modal-overlay" id="paymentcode-overlay"
                onclick="if(event.target===this) closePaymentCodeModal()"
                style="backdrop-filter: blur(8px); background: rgba(15, 23, 42, 0.65);">
                <div class="qa-modal qa-modal-sm"
                    style="padding: 0; background: #ffffff; border-radius: 28px; box-shadow: 0 30px 60px -15px rgba(236, 72, 153, 0.2), 0 0 0 1px rgba(253, 242, 248, 1); overflow: hidden; position: relative;">

                    <!-- Decorative Top Glow -->
                    <div
                        style="position: absolute; top: 0; left: 0; right: 0; height: 150px; background: radial-gradient(circle at top, rgba(252, 231, 243, 0.8) 0%, rgba(255,255,255,0) 70%); pointer-events: none;">
                    </div>

                    <div style="padding: 2.5rem 2.25rem; position: relative; z-index: 1;">
                        <!-- STEP 1: Enter Code -->
                        <div id="pc-step-code">
                            <div class="qa-modal-header"
                                style="justify-content:center; position:relative; margin-bottom:2rem;">
                                <h2 style="font-size:1.5rem; font-weight:800; color:#1e293b; letter-spacing:-0.03em;">
                                    Enter Payment Code</h2>
                                <button class="qa-close-btn" onclick="closePaymentCodeModal()"
                                    style="position:absolute; right:-0.5rem; top:50%; transform:translateY(-50%); background: white; border: 1px solid #f1f5f9; box-shadow: 0 2px 5px rgba(0,0,0,0.05); width: 32px; height: 32px; border-radius: 50%;">
                                    <span class="material-symbols-outlined"
                                        style="font-size:16px; color:#64748b;">close</span>
                                </button>
                            </div>

                            <div style="text-align:center; margin-bottom:2rem;">
                                <div style="position: relative; display: inline-block; margin-bottom: 1.25rem;">
                                    <div
                                        style="width:72px; height:72px; border-radius:20px; background: linear-gradient(135deg, #fdf2f8 0%, #fce7f3 100%); display:flex; align-items:center; justify-content:center; box-shadow: inset 0 2px 4px rgba(255,255,255,0.8), 0 8px 16px -4px rgba(236, 72, 153, 0.2); border: 1px solid #fbcfe8; position: relative; z-index: 2;">
                                        <span class="material-symbols-outlined"
                                            style="font-size:36px; color:#db2777; filter: drop-shadow(0 2px 4px rgba(219, 39, 119, 0.3));">qr_code_scanner</span>
                                    </div>
                                    <div
                                        style="position: absolute; inset: -10px; background: #fdf2f8; border-radius: 28px; z-index: 1; opacity: 0.5; filter: blur(8px);">
                                    </div>
                                </div>
                                <p style="font-size:0.9375rem; color:#64748b; line-height:1.6; padding: 0 0.5rem;">Enter
                                    the unique payment code from the merchant to complete your transaction securely.</p>
                            </div>

                            <div class="qa-form-group" style="margin-bottom: 2rem;">
                                <label
                                    style="font-size: 0.75rem; text-transform: uppercase; letter-spacing: 0.1em; color: #94a3b8; font-weight: 700; margin-bottom: 0.75rem; text-align: center; display: block;">Payment
                                    Code</label>
                                <input type="text" id="payment-code-input"
                                    onkeydown="if(event.key==='Enter') verifyPaymentCode()"
                                    style="width: 100%; height: 60px; border: 2px solid #fbcfe8; border-radius: 16px; background: #fffcfd; font-family: 'Outfit', sans-serif; font-size: 1.5rem; font-weight: 800; color: #1e293b; text-align: center; letter-spacing: 0.2em; text-transform: uppercase; outline: none; transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1); box-shadow: inset 0 2px 4px rgba(0,0,0,0.02);"
                                    placeholder="----" autocomplete="off"
                                    onfocus="this.style.borderColor='#ec4899'; this.style.boxShadow='0 0 0 4px rgba(236, 72, 153, 0.1), inset 0 2px 4px rgba(0,0,0,0.02)'; this.style.background='#ffffff';"
                                    onblur="this.style.borderColor='#fbcfe8'; this.style.boxShadow='inset 0 2px 4px rgba(0,0,0,0.02)'; this.style.background='#fffcfd';" />
                            </div>

                            <button id="paymentcode-verify-btn" onclick="verifyPaymentCode()"
                                style="width: 100%; height: 56px; border-radius: 16px; border: none; background: linear-gradient(135deg, #f43f5e 0%, #e11d48 100%); color: white; font-family: 'Outfit', sans-serif; font-weight: 700; font-size: 1.0625rem; cursor: pointer; display: flex; align-items: center; justify-content: center; gap: 0.5rem; transition: all 0.3s; box-shadow: 0 10px 20px -5px rgba(225, 29, 72, 0.4), inset 0 1px 1px rgba(255,255,255,0.3);"
                                onmouseover="this.style.transform='translateY(-2px)'; this.style.boxShadow='0 14px 24px -6px rgba(225, 29, 72, 0.5), inset 0 1px 1px rgba(255,255,255,0.3)'"
                                onmouseout="this.style.transform='none'; this.style.boxShadow='0 10px 20px -5px rgba(225, 29, 72, 0.4), inset 0 1px 1px rgba(255,255,255,0.3)'">
                                <span class="material-symbols-outlined" style="font-size:22px">verified</span>
                                Verify & Proceed
                            </button>
                        </div>

                        <!-- STEP 2: Confirm Payment with Password -->
                        <div id="pc-step-confirm" class="hidden">
                            <div class="qa-modal-header"
                                style="justify-content:center; position:relative; margin-bottom:1.5rem;">
                                <h2 style="font-size:1.5rem; font-weight:800; color:#1e293b; letter-spacing:-0.03em;">
                                    Confirm Payment</h2>
                                <button class="qa-close-btn" onclick="closePaymentCodeModal()"
                                    style="position:absolute; right:-0.5rem; top:50%; transform:translateY(-50%); background: white; border: 1px solid #f1f5f9; box-shadow: 0 2px 5px rgba(0,0,0,0.05); width: 32px; height: 32px; border-radius: 50%;">
                                    <span class="material-symbols-outlined"
                                        style="font-size:16px; color:#64748b;">close</span>
                                </button>
                            </div>

                            <div
                                style="background: #f8fafc; border-radius: 20px; padding: 1.5rem; margin-bottom: 2rem; border: 1px solid #f1f5f9; text-align: center;">
                                <div
                                    style="width:56px; height:56px; border-radius:16px; background: white; display:inline-flex; align-items:center; justify-content:center; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05), 0 2px 4px -1px rgba(0,0,0,0.03); margin-bottom: 1rem; border: 1px solid #f1f5f9;">
                                    <span class="material-symbols-outlined"
                                        style="font-size:28px; color:#3b82f6;">storefront</span>
                                </div>
                                <div style="font-family:'Outfit',sans-serif; font-size:1.25rem; font-weight:800; color:#0f172a; margin-bottom:0.25rem;"
                                    id="pc-merchant-name">Merchant Name</div>
                                <div style="font-size:0.875rem; color:#64748b; font-weight: 500;" id="pc-description">
                                    Order description</div>

                                <div
                                    style="margin: 1.25rem 0; width: 100%; height: 1px; background: repeating-linear-gradient(90deg, #e2e8f0, #e2e8f0 4px, transparent 4px, transparent 8px);">
                                </div>

                                <div
                                    style="font-size:0.75rem; font-weight:700; color:#94a3b8; text-transform:uppercase; letter-spacing:0.1em; margin-bottom:0.25rem;">
                                    Amount to Pay</div>
                                <div style="font-family:'Outfit',sans-serif; font-size:2.5rem; font-weight:800; color:#10b981; letter-spacing: -0.02em;"
                                    id="pc-amount-display">RM 0.00</div>
                            </div>

                            <div style="text-align:center; margin-bottom: 1.5rem;">
                                <div
                                    style="font-size:0.875rem; color:#475569; font-weight: 600; margin-bottom: 0.75rem;">
                                    Enter password to confirm</div>
                                <div style="position:relative;">
                                    <input type="password" id="pc-pw-input" placeholder="Your Nexus Password"
                                        onkeydown="if(event.key==='Enter') confirmPaymentCode()"
                                        style="width: 100%; height: 52px; border-radius: 14px; border: 2px solid #e2e8f0; background: white; padding: 0 3rem 0 1.25rem; font-family: 'Outfit', sans-serif; font-size: 1rem; font-weight: 600; color: #0f172a; outline: none; transition: all 0.2s;"
                                        onfocus="this.style.borderColor='#3b82f6'; this.style.boxShadow='0 0 0 4px rgba(59, 130, 246, 0.1)';"
                                        onblur="this.style.borderColor='#e2e8f0'; this.style.boxShadow='none';" />
                                    <button onclick="togglePcPwVisibility()" type="button"
                                        style="position:absolute; right:12px; top:50%; transform:translateY(-50%); background:none; border:none; cursor:pointer; color:#94a3b8; padding:4px; transition: color 0.2s;"
                                        onmouseover="this.style.color='#64748b'"
                                        onmouseout="this.style.color='#94a3b8'">
                                        <span class="material-symbols-outlined" style="font-size:20px"
                                            id="pc-pw-toggle-icon">visibility</span>
                                    </button>
                                </div>
                                <div id="pc-pw-error"
                                    style="font-size:0.8125rem; color:#ef4444; font-weight:600; min-height:1.2rem; margin-top:0.5rem; text-align:left; padding-left: 0.5rem;">
                                </div>
                            </div>

                            <div style="display:flex; gap:0.75rem;">
                                <button onclick="backToCodeStep()"
                                    style="flex:0 0 auto; width:56px; height:56px; border-radius:14px; border:2px solid #e2e8f0; background:white; display:flex; align-items:center; justify-content:center; cursor:pointer; color:#64748b; transition: all 0.2s;"
                                    onmouseover="this.style.background='#f8fafc'; this.style.borderColor='#cbd5e1'"
                                    onmouseout="this.style.background='white'; this.style.borderColor='#e2e8f0'">
                                    <span class="material-symbols-outlined" style="font-size:24px">arrow_back</span>
                                </button>
                                <button id="pc-confirm-btn" onclick="confirmPaymentCode()"
                                    style="flex:1; height: 56px; border-radius: 14px; border: none; background: linear-gradient(135deg, #10b981 0%, #059669 100%); color: white; font-family: 'Outfit', sans-serif; font-weight: 700; font-size: 1.0625rem; cursor: pointer; display: flex; align-items: center; justify-content: center; gap: 0.5rem; transition: all 0.3s; box-shadow: 0 8px 16px -4px rgba(16, 185, 129, 0.4), inset 0 1px 1px rgba(255,255,255,0.3);"
                                    onmouseover="this.style.transform='translateY(-2px)'; this.style.boxShadow='0 12px 20px -4px rgba(16, 185, 129, 0.5), inset 0 1px 1px rgba(255,255,255,0.3)'"
                                    onmouseout="this.style.transform='none'; this.style.boxShadow='0 8px 16px -4px rgba(16, 185, 129, 0.4), inset 0 1px 1px rgba(255,255,255,0.3)'">
                                    <span class="material-symbols-outlined" style="font-size:22px">lock_open</span>
                                    Confirm Payment
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- ===== HISTORY MODAL ===== -->
            <div class="qa-modal-overlay" id="history-overlay" onclick="if(event.target===this) closeHistoryModal()">
                <div class="qa-modal qa-modal-lg">
                    <div class="qa-modal-header">
                        <h2>Transaction History</h2>
                        <button class="qa-close-btn" onclick="closeHistoryModal()">
                            <span class="material-symbols-outlined" style="font-size:20px">close</span>
                        </button>
                    </div>
                    <div class="history-list" id="history-list">
                        <div class="history-empty">
                            <span class="material-symbols-outlined"
                                style="font-size:48px;opacity:0.3;display:block;margin-bottom:0.5rem">hourglass_empty</span>
                            Loading transactions...
                        </div>
                    </div>
                    <button class="history-view-all"
                        onclick="closeHistoryModal(); window.location.href=contextPath+'/customer/transactions'">
                        View All Transactions
                    </button>
                </div>
            </div>

            <script src="${pageContext.request.contextPath}/js/api.js?v=4"></script>
            <script src="${pageContext.request.contextPath}/js/app.js?v=3"></script>
            <script>
                const contextPath = '${pageContext.request.contextPath}';
                let topUpAmount = 50;
                let topUpCustomMode = false;

                // ===== SEND MONEY MODAL =====
                async function openSendModal() {
                    let savedCards = [];
                    try {
                        savedCards = await API.getCards();
                    } catch (e) {
                        console.error('Failed to load virtual cards:', e);
                    }
                    const hasActiveCard = savedCards.some(c => c.status === 'Active' && !c.isFrozen);
                    if (!hasActiveCard) {
                        API.showNotification('You need an active (unfrozen) virtual card to send money.', 'error');
                        if (savedCards.length === 0) {
                            setTimeout(() => { window.location.href = contextPath + '/customer/cards.jsp'; }, 1500);
                        }
                        return;
                    }
                    document.getElementById('send-recipient').value = '';
                    document.getElementById('send-amount').value = '';
                    document.getElementById('send-note').value = '';
                    document.getElementById('send-confirm-btn').disabled = false;
                    document.getElementById('send-confirm-btn').innerHTML = '<span class="material-symbols-outlined" style="font-size:20px">send</span> Send Money';
                    document.getElementById('send-overlay').classList.add('active');
                    setTimeout(() => document.getElementById('send-recipient').focus(), 150);
                }
                function closeSendModal() {
                    document.getElementById('send-overlay').classList.remove('active');
                }

                async function processSend() {
                    const recipient = document.getElementById('send-recipient').value.trim();
                    const amount = parseFloat(document.getElementById('send-amount').value);
                    const note = document.getElementById('send-note').value.trim();
                    const btn = document.getElementById('send-confirm-btn');

                    if (!recipient) { API.showNotification('Please enter a recipient.', 'warning'); return; }
                    if (isNaN(amount) || amount < 1) { API.showNotification('Please enter a valid amount (min RM 1).', 'warning'); return; }

                    const originalHTML = btn.innerHTML;
                    btn.disabled = true;
                    btn.innerHTML = '<span class="material-symbols-outlined" style="font-size:20px;animation:spin 1s linear infinite">autorenew</span> Sending...';

                    try {
                        await API.sendMoney(recipient, amount, note || 'Transfer');
                        closeSendModal();
                        // Reuse success overlay
                        document.getElementById('success-title-text').textContent = 'Money Sent!';
                        const currencySym = currentCurrency === 'MYR' ? 'RM ' : (new Intl.NumberFormat('en-US', { style: 'currency', currency: currentCurrency }).format(0).replace(/[0-9.,]/g, '') + ' ');
                        document.getElementById('success-amount').textContent = currencySym + (amount * (exchangeRates[currentCurrency] || 1)).toFixed(2);
                        document.getElementById('success-subtitle-text').textContent = 'Sent to ' + recipient;
                        if (typeof generateConfetti === 'function') generateConfetti();
                        document.getElementById('topup-success-overlay').classList.add('active');
                        setTimeout(() => {
                            document.getElementById('topup-success-overlay').classList.remove('active');
                            location.reload();
                        }, 2500);
                    } catch (e) {
                        API.showNotification('Send failed: ' + e.message, 'error');
                        btn.disabled = false;
                        btn.innerHTML = originalHTML;
                    }
                }

                // ===== BILL PAY MODAL =====
                let selectedBillCat = 'electricity';
                function openBillPayModal() {
                    document.getElementById('bill-provider').value = '';
                    document.getElementById('bill-account').value = '';
                    document.getElementById('bill-amount').value = '';
                    document.getElementById('billpay-confirm-btn').disabled = false;
                    document.getElementById('billpay-confirm-btn').innerHTML = '<span class="material-symbols-outlined" style="font-size:20px">receipt_long</span> Pay Bill';
                    document.querySelectorAll('.bill-cat-btn').forEach((b, i) => b.classList.toggle('active', i === 0));
                    document.getElementById('billpay-overlay').classList.add('active');
                }
                function closeBillPayModal() {
                    document.getElementById('billpay-overlay').classList.remove('active');
                }
                function selectBillCat(btn, cat) {
                    selectedBillCat = cat;
                    document.querySelectorAll('.bill-cat-btn').forEach(b => b.classList.remove('active'));
                    btn.classList.add('active');
                    const accounts = {
                        'electricity': '100456789',
                        'water': '887766554',
                        'internet': '112233445',
                        'phone': '0123456789'
                    };
                    document.getElementById('bill-account').value = accounts[cat] || '';
                }
                async function processBillPay() {
                    const provider = document.getElementById('bill-provider').value;
                    const account = document.getElementById('bill-account').value.trim();
                    const amount = parseFloat(document.getElementById('bill-amount').value);
                    const btn = document.getElementById('billpay-confirm-btn');

                    if (!provider) { API.showNotification('Please select a biller.', 'warning'); return; }
                    if (!account) { API.showNotification('Please enter the account number.', 'warning'); return; }
                    if (isNaN(amount) || amount <= 0) { API.showNotification('Please enter a valid amount.', 'warning'); return; }

                    const originalHTML = btn.innerHTML;
                    btn.disabled = true;
                    btn.innerHTML = '<span class="material-symbols-outlined" style="animation:spin 1s linear infinite">autorenew</span> Processing...';

                    // API Call
                    try {
                        const description = `Bill Payment: ${provider} - ${account}`;
                        await API.sendMoney(provider, amount, description);
                        closeBillPayModal();
                        document.getElementById('success-title-text').textContent = 'Bill Paid!';
                        const currencySym = currentCurrency === 'MYR' ? 'RM ' : (new Intl.NumberFormat('en-US', { style: 'currency', currency: currentCurrency }).format(0).replace(/[0-9.,]/g, '') + ' ');
                        document.getElementById('success-amount').textContent = currencySym + (amount * (exchangeRates[currentCurrency] || 1)).toFixed(2);
                        document.getElementById('success-subtitle-text').textContent = provider + ' (' + account + ')';
                        if (typeof generateConfetti === 'function') generateConfetti();
                        document.getElementById('topup-success-overlay').classList.add('active');
                        setTimeout(() => {
                            document.getElementById('topup-success-overlay').classList.remove('active');
                            location.reload();
                        }, 2500);
                    } catch (e) {
                        API.showNotification('Bill payment failed: ' + e.message, 'error');
                        btn.disabled = false;
                        btn.innerHTML = originalHTML;
                    }
                }

                // ===== PAYMENT CODE MODAL =====
                let pcVerifiedData = null;

                async function openPaymentCodeModal() {
                    let savedCards = [];
                    try {
                        savedCards = await API.getCards();
                    } catch (e) {
                        console.error('Failed to load virtual cards:', e);
                    }
                    const hasActiveCard = savedCards.some(c => c.status === 'Active' && !c.isFrozen);
                    if (!hasActiveCard) {
                        API.showNotification('You need an active (unfrozen) virtual card to use payment codes.', 'error');
                        if (savedCards.length === 0) {
                            setTimeout(() => { window.location.href = contextPath + '/customer/cards.jsp'; }, 1500);
                        }
                        return;
                    }

                    document.getElementById('payment-code-input').value = '';
                    const btn = document.getElementById('paymentcode-verify-btn');
                    btn.disabled = false;
                    btn.innerHTML = '<span class="material-symbols-outlined" style="font-size:20px">verified</span> Verify & Pay';
                    document.getElementById('pc-step-code').classList.remove('hidden');
                    document.getElementById('pc-step-confirm').classList.add('hidden');
                    pcVerifiedData = null;
                    document.getElementById('paymentcode-overlay').classList.add('active');
                    setTimeout(() => document.getElementById('payment-code-input').focus(), 150);
                }

                function closePaymentCodeModal() {
                    document.getElementById('paymentcode-overlay').classList.remove('active');
                    setTimeout(() => {
                        document.getElementById('pc-step-code').classList.remove('hidden');
                        document.getElementById('pc-step-confirm').classList.add('hidden');
                        pcVerifiedData = null;
                    }, 300);
                }

                function backToCodeStep() {
                    document.getElementById('pc-step-confirm').classList.add('hidden');
                    document.getElementById('pc-step-code').classList.remove('hidden');
                    pcVerifiedData = null;
                }

                function togglePcPwVisibility() {
                    const input = document.getElementById('pc-pw-input');
                    const icon = document.getElementById('pc-pw-toggle-icon');
                    if (input.type === 'password') {
                        input.type = 'text'; icon.textContent = 'visibility_off';
                    } else {
                        input.type = 'password'; icon.textContent = 'visibility';
                    }
                }

                async function verifyPaymentCode() {
                    const codeInput = document.getElementById('payment-code-input');
                    const code = codeInput.value.trim().toUpperCase();
                    const btn = document.getElementById('paymentcode-verify-btn');

                    if (!code) {
                        API.showNotification('Please enter a payment code.', 'warning');
                        codeInput.focus();
                        return;
                    }

                    const originalHTML = btn.innerHTML;
                    btn.disabled = true;
                    btn.innerHTML = '<span class="material-symbols-outlined" style="font-size:20px;animation:spin 1s linear infinite">autorenew</span> Verifying...';

                    try {
                        const details = await API.verifyPaymentCode(code);
                        pcVerifiedData = details;

                        document.getElementById('pc-merchant-name').textContent = details.merchantName || 'Merchant';
                        document.getElementById('pc-description').textContent = details.description || 'Payment';
                        document.getElementById('pc-amount-display').textContent = 'RM ' + Number(details.amount).toLocaleString('en-US', { minimumFractionDigits: 2, maximumFractionDigits: 2 });

                        document.getElementById('pc-pw-input').value = '';
                        document.getElementById('pc-pw-input').type = 'password';
                        document.getElementById('pc-pw-toggle-icon').textContent = 'visibility';
                        document.getElementById('pc-pw-error').textContent = '';
                        const confirmBtn = document.getElementById('pc-confirm-btn');
                        confirmBtn.disabled = false;
                        confirmBtn.innerHTML = '<span class="material-symbols-outlined" style="font-size:20px">verified_user</span> Confirm & Pay';

                        document.getElementById('pc-step-code').classList.add('hidden');
                        document.getElementById('pc-step-confirm').classList.remove('hidden');
                        setTimeout(() => document.getElementById('pc-pw-input').focus(), 150);

                    } catch (e) {
                        API.showNotification(e.message || 'Invalid or expired payment code.', 'error');
                        btn.disabled = false;
                        btn.innerHTML = originalHTML;
                    }
                }

                async function confirmPaymentCode() {
                    const pw = document.getElementById('pc-pw-input').value;
                    const errEl = document.getElementById('pc-pw-error');
                    const pwInput = document.getElementById('pc-pw-input');
                    const confirmBtn = document.getElementById('pc-confirm-btn');

                    if (!pw) {
                        errEl.textContent = 'Please enter your password';
                        pwInput.classList.add('error');
                        setTimeout(() => pwInput.classList.remove('error'), 600);
                        return;
                    }

                    if (!pcVerifiedData) {
                        API.showNotification('Payment code data not found. Please try again.', 'error');
                        backToCodeStep();
                        return;
                    }

                    const user = API.getUserInfo();
                    const originalHTML = confirmBtn.innerHTML;
                    confirmBtn.disabled = true;
                    confirmBtn.innerHTML = '<span class="material-symbols-outlined" style="font-size:20px;animation:spin 1s linear infinite">autorenew</span> Verifying...';

                    try {
                        await API.login(user.username || user.email, pw);
                    } catch (e) {
                        errEl.textContent = 'Incorrect password. Please try again.';
                        pwInput.classList.add('error');
                        setTimeout(() => pwInput.classList.remove('error'), 600);
                        confirmBtn.disabled = false;
                        confirmBtn.innerHTML = originalHTML;
                        return;
                    }

                    confirmBtn.innerHTML = '<span class="material-symbols-outlined" style="font-size:20px;animation:spin 1s linear infinite">autorenew</span> Processing...';

                    try {
                        const result = await API.processPaymentCode(pcVerifiedData.code, user.userID);

                        closePaymentCodeModal();

                        document.getElementById('success-title-text').textContent = 'Payment Successful!';
                        const currencySym = currentCurrency === 'MYR' ? 'RM ' : (new Intl.NumberFormat('en-US', { style: 'currency', currency: currentCurrency }).format(0).replace(/[0-9.,]/g, '') + ' ');
                        document.getElementById('success-amount').textContent = currencySym + (pcVerifiedData.amount * (exchangeRates[currentCurrency] || 1)).toFixed(2);
                        document.getElementById('success-subtitle-text').textContent = 'Paid to ' + (pcVerifiedData.merchantName || 'Merchant');

                        if (typeof generateConfetti === 'function') generateConfetti();
                        document.getElementById('topup-success-overlay').classList.add('active');

                        setTimeout(() => {
                            document.getElementById('topup-success-overlay').classList.remove('active');
                            location.reload();
                        }, 3000);

                    } catch (e) {
                        const msg = e.message || 'Payment failed';
                        if (msg.toLowerCase().includes('insufficient balance')) {
                            API.showNotification("You don't have enough balance (RM " + Number(pcVerifiedData.amount).toFixed(2) + " required). Please top up your wallet.", 'error');
                        } else {
                            API.showNotification('Payment failed: ' + msg, 'error');
                        }
                        confirmBtn.disabled = false;
                        confirmBtn.innerHTML = originalHTML;
                    }
                }

                async function processBillPay() {
                    const provider = document.getElementById('bill-provider').value;
                    const account = document.getElementById('bill-account').value.trim();
                    const amount = parseFloat(document.getElementById('bill-amount').value);
                    const btn = document.getElementById('billpay-confirm-btn');

                    if (!provider) { API.showNotification('Please select a provider.', 'warning'); return; }
                    if (!account) { API.showNotification('Please enter your account number.', 'warning'); return; }
                    if (isNaN(amount) || amount < 1) { API.showNotification('Please enter a valid amount (min RM 1).', 'warning'); return; }

                    const originalHTML = btn.innerHTML;
                    btn.disabled = true;
                    btn.innerHTML = '<span class="material-symbols-outlined" style="font-size:20px;animation:spin 1s linear infinite">autorenew</span> Processing...';

                    try {
                        await API.sendMoney(provider, amount, 'Bill Payment - ' + provider + ' - ' + account);
                        closeBillPayModal();
                        document.getElementById('success-title-text').textContent = 'Bill Paid!';
                        const currencySym = currentCurrency === 'MYR' ? 'RM ' : (new Intl.NumberFormat('en-US', { style: 'currency', currency: currentCurrency }).format(0).replace(/[0-9.,]/g, '') + ' ');
                        document.getElementById('success-amount').textContent = currencySym + (amount * (exchangeRates[currentCurrency] || 1)).toFixed(2);
                        document.getElementById('success-subtitle-text').textContent = provider + ' - Account ' + account;
                        if (typeof generateConfetti === 'function') generateConfetti();
                        document.getElementById('topup-success-overlay').classList.add('active');
                        setTimeout(() => {
                            document.getElementById('topup-success-overlay').classList.remove('active');
                            location.reload();
                        }, 2500);
                    } catch (e) {
                        API.showNotification('Bill payment failed: ' + e.message, 'error');
                        btn.disabled = false;
                        btn.innerHTML = originalHTML;
                    }
                }

                // ===== Recent Transactions =====
                async function loadRecentTransactions() {
                    const container = document.getElementById('recent-transactions');
                    if (!container) return;
                    try {
                        const transactions = await API.getTransactions();
                        if (!transactions || transactions.length === 0) {
                            container.innerHTML = '<div style="padding:4rem 2rem;text-align:center;color:var(--slate-400);background:var(--slate-50);border-radius:16px;border:1px dashed var(--slate-200);"><span class="material-symbols-outlined" style="font-size:48px;display:block;margin-bottom:1rem;color:var(--slate-300);">receipt_long</span><span style="font-size:0.9375rem;font-weight:500;">No transactions yet</span><p style="font-size:0.8125rem;margin-top:0.5rem;color:var(--slate-400);">Your recent activity will appear here.</p></div>';
                            return;
                        }
                        const recent = transactions.slice(0, 5);
                        container.innerHTML = '<div style="display:flex;flex-direction:column;gap:12px;">' + recent.map(tx => {
                            const icon = getTxIcon(tx.type);
                            const isPositive = tx.type === 'TopUp' || tx.type === 'Received';
                            const prefix = isPositive ? '+' : '-';
                            const amtColor = isPositive ? '#16a34a' : '#dc2626';
                            const amtBg = isPositive ? '#f0fdf4' : '#fef2f2';

                            return '<div class="tx-row" style="display:flex;align-items:center;justify-content:space-between;padding:16px 20px;background:white;border-radius:16px;border:1px solid rgba(226, 232, 240, 0.8);box-shadow:0 2px 4px rgba(0,0,0,0.02);transition:all 0.3s cubic-bezier(0.16, 1, 0.3, 1);cursor:pointer;" onmouseover="this.style.transform=\'translateY(-2px)\';this.style.boxShadow=\'0 12px 24px -8px rgba(0,0,0,0.08), 0 4px 8px -4px rgba(0,0,0,0.04)\';this.style.borderColor=\'rgba(203, 213, 225, 0.8)\'" onmouseout="this.style.transform=\'none\';this.style.boxShadow=\'0 2px 4px rgba(0,0,0,0.02)\';this.style.borderColor=\'rgba(226, 232, 240, 0.8)\'">' +
                                '<div style="display:flex;align-items:center;gap:16px;">' +
                                '<div style="width:48px;height:48px;border-radius:14px;display:flex;align-items:center;justify-content:center;background:' + icon.bg + ';color:' + icon.color + ';box-shadow:inset 0 0 0 1px rgba(255,255,255,0.5), 0 2px 4px rgba(0,0,0,0.05);">' +
                                '<span class="material-symbols-outlined" style="font-size:24px">' + icon.icon + '</span>' +
                                '</div>' +
                                '<div>' +
                                '<div style="font-weight:700;color:var(--slate-900);font-size:1rem;margin-bottom:2px;">' + (tx.otherParty || tx.type) + '</div>' +
                                '<div style="font-size:0.8125rem;color:var(--slate-500);display:flex;align-items:center;gap:6px;">' +
                                '<span class="material-symbols-outlined" style="font-size:14px;">schedule</span>' +
                                formatDate(tx.timestamp) +
                                '</div>' +
                                '</div>' +
                                '</div>' +
                                '<div style="text-align:right;">' +
                                '<div style="font-weight:700;color:' + amtColor + ';font-size:1.0625rem;margin-bottom:4px;display:inline-block;background:' + amtBg + ';padding:4px 10px;border-radius:8px;">' + prefix + ' ' + formatCurrency(tx.amount) + '</div>' +
                                '<div style="font-size:0.75rem;color:var(--slate-400);text-transform:uppercase;letter-spacing:0.5px;font-weight:600;display:flex;align-items:center;justify-content:flex-end;gap:4px;">' +
                                '<div style="width:6px;height:6px;border-radius:50%;background:' + (tx.status.toLowerCase() === 'completed' ? '#22c55e' : '#f59e0b') + '"></div>' +
                                tx.status +
                                '</div>' +
                                '</div>' +
                                '</div>';
                        }).join('') + '</div>';
                    } catch (e) {
                        container.innerHTML = '<div style="padding:4rem 2rem;text-align:center;color:var(--slate-400);background:var(--slate-50);border-radius:16px;border:1px dashed var(--slate-200);"><span class="material-symbols-outlined" style="font-size:48px;display:block;margin-bottom:1rem;color:var(--slate-300);">error_outline</span><span style="font-size:0.9375rem;font-weight:500;">Failed to load transactions</span><p style="font-size:0.8125rem;margin-top:0.5rem;color:var(--slate-400);">Please try refreshing the page.</p></div>';
                    }
                }

                // ===== HISTORY MODAL =====
                function openHistoryModal() {
                    document.getElementById('history-overlay').classList.add('active');
                    loadHistoryModal();
                }
                function closeHistoryModal() {
                    document.getElementById('history-overlay').classList.remove('active');
                }

                async function loadHistoryModal() {
                    const container = document.getElementById('history-list');
                    container.innerHTML = '<div class="history-empty"><span class="material-symbols-outlined" style="font-size:48px;opacity:0.3;display:block;margin-bottom:0.5rem;animation:spin 1s linear infinite">autorenew</span>Loading...</div>';
                    try {
                        const transactions = await API.getTransactions();
                        if (!transactions || transactions.length === 0) {
                            container.innerHTML = '<div class="history-empty"><span class="material-symbols-outlined" style="font-size:48px;opacity:0.3;display:block;margin-bottom:0.5rem">receipt_long</span>No transactions yet</div>';
                            return;
                        }
                        const recent = transactions.slice(0, 15);
                        container.innerHTML = recent.map(tx => {
                            const icon = getTxIcon(tx.type);
                            const isPositive = tx.type === 'TopUp' || tx.type === 'Received';
                            const prefix = isPositive ? '+' : '-';
                            const amtColor = isPositive ? '#16a34a' : 'var(--slate-900)';
                            return '<div class="history-item">' +
                                '<div class="history-left">' +
                                '<div class="history-icon" style="background:' + icon.bg + ';color:' + icon.color + '"><span class="material-symbols-outlined" style="font-size:20px">' + icon.icon + '</span></div>' +
                                '<div><div class="history-name">' + (tx.otherParty || tx.type) + '</div><div class="history-desc">' + (tx.description || tx.type) + '</div></div>' +
                                '</div>' +
                                '<div><div class="history-amount" style="color:' + amtColor + '">' + prefix + formatCurrency(tx.amount) + '</div><div class="history-date">' + formatDate(tx.timestamp) + '</div></div>' +
                                '</div>';
                        }).join('');
                    } catch (e) {
                        container.innerHTML = '<div class="history-empty">Failed to load transactions.</div>';
                    }
                }

                function getCurrencyPrefix() {
                    return currentCurrency === 'MYR' ? 'RM ' : (new Intl.NumberFormat('en-US', { style: 'currency', currency: currentCurrency }).format(0).replace(/[0-9.,]/g, '') + ' ');
                }

                function getConvertedAmount(amt) {
                    return amt * (exchangeRates[currentCurrency] || 1);
                }

                async function openTopUpModal() {
                    let savedCards = [];
                    try {
                        savedCards = await API.getCards();
                    } catch (e) {
                        console.error('Failed to load virtual cards:', e);
                    }
                    const hasActiveCard = savedCards.some(c => c.status === 'Active' && !c.isFrozen);
                    if (!hasActiveCard) {
                        API.showNotification('You need an active (unfrozen) virtual card to top up your wallet.', 'error');
                        if (savedCards.length === 0) {
                            setTimeout(() => { window.location.href = contextPath + '/customer/cards.jsp'; }, 1500);
                        }
                        return;
                    }
                    topUpAmount = 50;
                    topUpCustomMode = false;

                    const minAmt = getConvertedAmount(20).toFixed(0);
                    const defaultAmt = getConvertedAmount(50).toFixed(0);
                    const prefix = getCurrencyPrefix();

                    // Update UI elements in modal to show currency prefix dynamically
                    const amountDisplayRow = document.querySelector('#topup-step-amount .topup-amount-value');
                    if (amountDisplayRow) amountDisplayRow.innerHTML = "<span>" + prefix.trim() + "</span> <span id=\"topup-display\">" + defaultAmt + "</span>";

                    const presets = [50, 100, 200, 300, 500];
                    document.querySelectorAll('.topup-preset-btn').forEach((btn, idx) => {
                        if (idx < 5) {
                            btn.textContent = prefix.trim() + " " + getConvertedAmount(presets[idx]).toFixed(0);
                        }
                    });

                    document.querySelector('#topup-custom-wrap label').textContent = "Custom Amount (" + currentCurrency + ")";

                    document.getElementById('topup-custom-wrap').style.display = 'none';
                    document.getElementById('topup-min-note').textContent = "Min reload amount is " + prefix + minAmt;
                    document.getElementById('topup-min-note').classList.remove('error');
                    document.getElementById('topup-confirm-btn').disabled = false;
                    // Reset preset selection
                    document.querySelectorAll('.topup-preset-btn').forEach((b, i) => {
                        b.classList.toggle('selected', i === 0);
                    });
                    document.getElementById('topup-overlay').classList.add('active');
                }

                function closeTopUpModal() {
                    document.getElementById('topup-overlay').classList.remove('active');
                    // Reset to step 1 after close animation
                    setTimeout(() => {
                        document.getElementById('topup-step-password').classList.add('hidden');
                        document.getElementById('topup-step-amount').classList.remove('hidden');
                    }, 300);
                }

                function selectTopUpPreset(btn, amount) {
                    topUpAmount = amount;
                    topUpCustomMode = false;
                    const convertedAmt = getConvertedAmount(amount).toFixed(0);
                    const minAmt = getConvertedAmount(20).toFixed(0);
                    const prefix = getCurrencyPrefix();

                    document.getElementById('topup-display').textContent = convertedAmt;
                    document.getElementById('topup-custom-wrap').style.display = 'none';
                    document.getElementById('topup-min-note').textContent = "Min reload amount is " + prefix + minAmt;
                    document.getElementById('topup-min-note').classList.remove('error');
                    document.getElementById('topup-confirm-btn').disabled = false;
                    document.querySelectorAll('.topup-preset-btn').forEach(b => b.classList.remove('selected'));
                    btn.classList.add('selected');
                }

                function showCustomTopUp() {
                    topUpCustomMode = true;
                    topUpAmount = 0;
                    document.getElementById('topup-display').textContent = '0';
                    document.getElementById('topup-custom-wrap').style.display = 'block';
                    document.getElementById('topup-custom-input').value = '';
                    document.getElementById('topup-custom-input').focus();
                    document.getElementById('topup-confirm-btn').disabled = true;
                    document.querySelectorAll('.topup-preset-btn').forEach(b => b.classList.remove('selected'));
                    // Select the 'Other' button
                    const btns = document.querySelectorAll('.topup-preset-btn');
                    btns[btns.length - 1].classList.add('selected');
                }

                function handleCustomTopUpInput(input) {
                    const val = parseFloat(input.value);
                    const note = document.getElementById('topup-min-note');
                    const confirmBtn = document.getElementById('topup-confirm-btn');

                    const minAmt = 20; // 20 MYR base
                    const convertedMinAmt = getConvertedAmount(minAmt);
                    const prefix = getCurrencyPrefix();

                    if (isNaN(val) || val <= 0) {
                        topUpAmount = 0;
                        document.getElementById('topup-display').textContent = '0';
                        confirmBtn.disabled = true;
                        note.textContent = "Min reload amount is " + prefix + convertedMinAmt.toFixed(0);
                        note.classList.remove('error');
                        return;
                    }

                    document.getElementById('topup-display').textContent = val.toLocaleString();

                    if (val < 20) {
                        note.textContent = 'Minimum top up is RM 20';
                        note.classList.add('error');
                        confirmBtn.disabled = true;
                        topUpAmount = 0;
                    } else {
                        note.textContent = 'Min reload amount is RM 20';
                        note.classList.remove('error');
                        confirmBtn.disabled = false;
                        topUpAmount = val;
                    }
                }

                // ===== Password Step =====
                function showPasswordStep() {
                    const convertedMin = getConvertedAmount(20).toFixed(0);
                    if (topUpAmount < 20) { API.showNotification("Minimum top up amount is " + getCurrencyPrefix() + convertedMin + ".", "warning"); return; }
                    document.getElementById('topup-pw-amount').textContent = getConvertedAmount(topUpAmount).toLocaleString();
                    document.getElementById('topup-pw-input').value = '';
                    document.getElementById('topup-pw-error').textContent = '';
                    document.getElementById('topup-pw-input').classList.remove('error');
                    document.getElementById('topup-step-amount').classList.add('hidden');
                    document.getElementById('topup-step-password').classList.remove('hidden');
                    setTimeout(() => document.getElementById('topup-pw-input').focus(), 100);
                }

                function backToAmountStep() {
                    document.getElementById('topup-step-password').classList.add('hidden');
                    document.getElementById('topup-step-amount').classList.remove('hidden');
                }

                function togglePwVisibility() {
                    const input = document.getElementById('topup-pw-input');
                    const icon = document.getElementById('pw-toggle-icon');
                    if (input.type === 'password') {
                        input.type = 'text'; icon.textContent = 'visibility_off';
                    } else {
                        input.type = 'password'; icon.textContent = 'visibility';
                    }
                }

                async function processTopUp() {
                    const pw = document.getElementById('topup-pw-input').value;
                    const errEl = document.getElementById('topup-pw-error');
                    const pwInput = document.getElementById('topup-pw-input');
                    const confirmBtn = document.getElementById('topup-pw-confirm');

                    if (!pw) {
                        errEl.textContent = 'Please enter your password';
                        pwInput.classList.add('error');
                        setTimeout(() => pwInput.classList.remove('error'), 600);
                        return;
                    }

                    // Verify password via login API
                    const user = API.getUserInfo();
                    const originalHTML = confirmBtn.innerHTML;
                    confirmBtn.disabled = true;
                    confirmBtn.innerHTML = '<span class="material-symbols-outlined" style="font-size:20px;animation:spin 1s linear infinite">autorenew</span> Verifying...';

                    try {
                        // Verify credentials by attempting login
                        await API.login(user.username || user.email, pw);
                    } catch (e) {
                        errEl.textContent = 'Incorrect password. Please try again.';
                        pwInput.classList.add('error');
                        setTimeout(() => pwInput.classList.remove('error'), 600);
                        confirmBtn.disabled = false;
                        confirmBtn.innerHTML = originalHTML;
                        return;
                    }

                    // Password verified â€” process top up
                    confirmBtn.innerHTML = '<span class="material-symbols-outlined" style="font-size:20px;animation:spin 1s linear infinite">autorenew</span> Processing...';

                    try {
                        const result = await API.topUp(topUpAmount);
                        closeTopUpModal();
                        showSuccessAnimation(topUpAmount, result.balance);
                    } catch (e) {
                        errEl.textContent = 'Top up failed: ' + e.message;
                        confirmBtn.disabled = false;
                        confirmBtn.innerHTML = originalHTML;
                    }
                }

                // ===== Success Animation =====
                function showSuccessAnimation(amount, newBalance) {
                    const currencySym = currentCurrency === 'MYR' ? 'RM ' : (new Intl.NumberFormat('en-US', { style: 'currency', currency: currentCurrency }).format(0).replace(/[0-9.,]/g, '') + ' ');
                    document.getElementById('success-title-text').textContent = 'Top Up Successful!';
                    document.getElementById('success-amount').textContent = currencySym + getConvertedAmount(parseFloat(amount)).toFixed(2);
                    document.getElementById('success-subtitle-text').textContent = 'Your wallet has been topped up successfully';
                    generateConfetti();
                    document.getElementById('topup-success-overlay').classList.add('active');
                    // Auto-redirect after 2.5 seconds
                    setTimeout(() => {
                        document.getElementById('topup-success-overlay').classList.remove('active');
                        location.reload();
                    }, 2500);
                }

                function generateConfetti() {
                    const container = document.getElementById('confetti-container');
                    container.innerHTML = '';
                    const colors = ['#2563eb', '#7c3aed', '#22c55e', '#f59e0b', '#ec4899', '#06b6d4'];
                    for (let i = 0; i < 50; i++) {
                        const piece = document.createElement('div');
                        piece.className = 'confetti-piece';
                        piece.style.left = Math.random() * 100 + '%';
                        piece.style.top = '-10px';
                        piece.style.background = colors[Math.floor(Math.random() * colors.length)];
                        piece.style.width = (6 + Math.random() * 8) + 'px';
                        piece.style.height = (6 + Math.random() * 8) + 'px';
                        piece.style.animationDelay = (Math.random() * 0.8) + 's';
                        piece.style.animationDuration = (1.5 + Math.random() * 1.5) + 's';
                        if (Math.random() > 0.5) piece.style.borderRadius = '50%';
                        container.appendChild(piece);
                    }
                }

                if (!requireAuth('${pageContext.request.contextPath}')) { /* redirected */ }
                else {
                    initSidebar();
                    const user = API.getUserInfo();
                    if (user) document.getElementById('dash-username').textContent = user.username;

                    // Time-based greeting
                    const hour = new Date().getHours();
                    let greeting = 'Good Evening';
                    if (hour < 12) greeting = 'Good Morning';
                    else if (hour < 18) greeting = 'Good Afternoon';
                    const greetEl = document.getElementById('dash-greeting');
                    if (greetEl) greetEl.textContent = greeting + '! Here\'s your financial overview.';

                    // Date badge
                    const dateEl = document.getElementById('dash-date-text');
                    if (dateEl) {
                        const now = new Date();
                        dateEl.textContent = now.toLocaleDateString('en-US', {
                            weekday: 'short', month: 'short', day: 'numeric', year: 'numeric'
                        });
                    }

                    initDashboard();
                    loadRecentTransactions();

                    // Compute stats from transactions
                    (async function loadStats() {
                        try {
                            const txs = await API.getTransactions();
                            let income = 0, expenses = 0;
                            (txs || []).forEach(tx => {
                                if (tx.type === 'TopUp' || tx.type === 'Received') income += tx.amount;
                                else expenses += tx.amount;
                            });
                            const savings = income - expenses;
                            const fmt = (v) => formatCurrency(Math.abs(v));
                            document.getElementById('stat-income').textContent = fmt(income);
                            document.getElementById('stat-expenses').textContent = fmt(expenses);
                            document.getElementById('stat-savings').textContent = fmt(savings);
                        } catch (e) { console.error('Stats error:', e); }
                    })();
                }
            </script>
        </body>

        </html>