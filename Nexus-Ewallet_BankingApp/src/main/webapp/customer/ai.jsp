<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% request.setAttribute("currentPage", "ai" ); request.setAttribute("pageTitle", "" ); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>AI Assistant - Nexus Wallet</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
            <style>
                .app-layout {
                    font-family: 'Outfit', 'Inter', sans-serif
                }

                .main-scroll {
                    padding: 0 !important;
                    overflow: hidden;
                    display: flex;
                    flex-direction: column
                }

                .ai-layout {
                    display: flex;
                    height: 100%;
                    width: 100%;
                    overflow: hidden
                }

                @media(max-width:1024px) {
                    .ai-layout {
                        flex-direction: column;
                        overflow-y: auto
                    }

                    .insights-sidebar {
                        display: none !important
                    }
                }

                /* ─── Chat Main Panel ─── */
                .chat-main {
                    flex: 1;
                    display: flex;
                    flex-direction: column;
                    position: relative;
                    overflow: hidden;
                    background: linear-gradient(165deg, #f8fafc 0%, #eef2ff 40%, #e0e7ff 70%, #f0f9ff 100%)
                }

                .chat-main .bg-orb {
                    position: absolute;
                    border-radius: 50%;
                    pointer-events: none;
                    z-index: 0;
                    filter: blur(80px);
                    opacity: 0.5
                }

                .chat-main .bg-orb-1 {
                    width: 420px;
                    height: 420px;
                    top: -120px;
                    right: -80px;
                    background: radial-gradient(circle, rgba(99, 102, 241, 0.12), transparent 70%);
                    animation: orbFloat1 20s ease-in-out infinite
                }

                .chat-main .bg-orb-2 {
                    width: 350px;
                    height: 350px;
                    bottom: -60px;
                    left: -100px;
                    background: radial-gradient(circle, rgba(37, 99, 235, 0.10), transparent 70%);
                    animation: orbFloat2 25s ease-in-out infinite
                }

                .chat-main .bg-orb-3 {
                    width: 200px;
                    height: 200px;
                    top: 40%;
                    left: 50%;
                    background: radial-gradient(circle, rgba(139, 92, 246, 0.06), transparent 70%);
                    animation: orbFloat3 18s ease-in-out infinite
                }

                @keyframes orbFloat1 {

                    0%,
                    100% {
                        transform: translate(0, 0) scale(1)
                    }

                    50% {
                        transform: translate(-30px, 40px) scale(1.05)
                    }
                }

                @keyframes orbFloat2 {

                    0%,
                    100% {
                        transform: translate(0, 0) scale(1)
                    }

                    50% {
                        transform: translate(40px, -25px) scale(1.03)
                    }
                }

                @keyframes orbFloat3 {

                    0%,
                    100% {
                        transform: translate(0, 0) scale(1)
                    }

                    50% {
                        transform: translate(-20px, 30px) scale(1.08)
                    }
                }

                /* ─── Chat Header ─── */
                .chat-header {
                    padding: 0.875rem 1.75rem;
                    border-bottom: 1px solid rgba(226, 232, 240, 0.5);
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    background: rgba(255, 255, 255, 0.6);
                    backdrop-filter: blur(24px) saturate(200%);
                    -webkit-backdrop-filter: blur(24px) saturate(200%);
                    z-index: 10;
                    position: relative
                }

                .bot-profile {
                    display: flex;
                    align-items: center;
                    gap: 0.875rem
                }

                .bot-avatar-ring {
                    position: relative;
                    width: 46px;
                    height: 46px
                }

                .bot-avatar-ring::before {
                    content: '';
                    position: absolute;
                    inset: -3px;
                    border-radius: 16px;
                    background: conic-gradient(from 180deg, #6366f1, #2563eb, #06b6d4, #8b5cf6, #6366f1);
                    animation: ringRotate 6s linear infinite;
                    z-index: 0;
                    opacity: 0.7
                }

                @keyframes ringRotate {
                    to {
                        transform: rotate(360deg)
                    }
                }

                .bot-avatar {
                    position: relative;
                    z-index: 1;
                    width: 46px;
                    height: 46px;
                    border-radius: 14px;
                    background: linear-gradient(135deg, #4f46e5 0%, #6366f1 50%, #818cf8 100%);
                    color: white;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    box-shadow: 0 4px 12px rgba(79, 70, 229, 0.25)
                }

                .bot-info h2 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.0625rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    display: flex;
                    align-items: center;
                    gap: 0.375rem
                }

                .bot-info p {
                    font-size: 0.75rem;
                    color: var(--slate-500);
                    display: flex;
                    align-items: center;
                    gap: 0.375rem
                }

                .status-dot {
                    width: 7px;
                    height: 7px;
                    border-radius: 50%;
                    background: #10b981;
                    box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.12);
                    animation: statusPulse 2.5s ease-in-out infinite
                }

                @keyframes statusPulse {

                    0%,
                    100% {
                        box-shadow: 0 0 0 2px rgba(16, 185, 129, 0.12)
                    }

                    50% {
                        box-shadow: 0 0 0 6px rgba(16, 185, 129, 0.06)
                    }
                }

                .hdr-actions {
                    display: flex;
                    gap: 0.375rem
                }

                .hdr-btn {
                    width: 36px;
                    height: 36px;
                    border-radius: 10px;
                    border: 1px solid rgba(226, 232, 240, 0.6);
                    background: rgba(255, 255, 255, 0.6);
                    color: var(--slate-500);
                    cursor: pointer;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    transition: all 0.2s
                }

                .hdr-btn:hover {
                    background: white;
                    color: var(--slate-700);
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
                    transform: translateY(-1px)
                }

                /* ─── Messages Container ─── */
                .messages-area {
                    flex: 1;
                    overflow-y: auto;
                    padding: 1.5rem 1.75rem 1rem;
                    position: relative;
                    z-index: 1;
                    display: flex;
                    flex-direction: column;
                    gap: 0.875rem;
                    scroll-behavior: smooth
                }

                .messages-area::-webkit-scrollbar {
                    width: 3px
                }

                .messages-area::-webkit-scrollbar-thumb {
                    background: var(--slate-200);
                    border-radius: 3px
                }

                .chat-date {
                    text-align: center;
                    margin: 0.5rem 0;
                    position: relative;
                    z-index: 1
                }

                .chat-date::before {
                    content: '';
                    position: absolute;
                    top: 50%;
                    left: 0;
                    right: 0;
                    height: 1px;
                    background: linear-gradient(90deg, transparent, var(--slate-200), transparent);
                    z-index: -1
                }

                .chat-date span {
                    background: rgba(238, 242, 255, 0.9);
                    padding: 0.1875rem 0.875rem;
                    border-radius: 999px;
                    font-size: 0.625rem;
                    font-weight: 700;
                    color: var(--slate-400);
                    text-transform: uppercase;
                    letter-spacing: 0.1em;
                    border: 1px solid rgba(226, 232, 240, 0.4)
                }

                /* ─── Message Rows ─── */
                .msg-row {
                    display: flex;
                    gap: 0.75rem;
                    max-width: 78%;
                    animation: msgSlide 0.4s cubic-bezier(0.16, 1, 0.3, 1) forwards;
                    opacity: 0
                }

                @keyframes msgSlide {
                    from {
                        opacity: 0;
                        transform: translateY(16px)
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0)
                    }
                }

                .msg-row.user {
                    align-self: flex-end;
                    flex-direction: row-reverse
                }

                .msg-av {
                    width: 34px;
                    height: 34px;
                    border-radius: 11px;
                    flex-shrink: 0;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-weight: 700;
                    font-size: 0.75rem
                }

                .msg-av-bot {
                    background: linear-gradient(135deg, #4f46e5, #6366f1);
                    color: white;
                    box-shadow: 0 2px 8px rgba(79, 70, 229, 0.2)
                }

                .msg-av-user {
                    background: linear-gradient(135deg, var(--slate-100), var(--slate-200));
                    color: var(--slate-600)
                }

                .msg-av-agent {
                    background: linear-gradient(135deg, #10b981, #059669);
                    color: white;
                    box-shadow: 0 2px 8px rgba(16, 185, 129, 0.2)
                }

                .msg-content {
                    flex: 1;
                    min-width: 0
                }

                .msg-meta {
                    font-size: 0.625rem;
                    color: var(--slate-400);
                    margin-bottom: 0.25rem;
                    display: flex;
                    gap: 0.375rem;
                    align-items: center
                }

                .msg-row.user .msg-meta {
                    justify-content: flex-end
                }

                .msg-sender {
                    font-weight: 700;
                    color: var(--slate-600)
                }

                .msg-row.user .msg-sender {
                    color: var(--slate-500)
                }

                .msg-bubble {
                    padding: 0.75rem 1rem;
                    border-radius: 16px;
                    font-size: 0.875rem;
                    line-height: 1.65;
                    font-family: 'Inter', sans-serif;
                    position: relative
                }

                .msg-row:not(.user) .msg-bubble {
                    background: rgba(255, 255, 255, 0.78);
                    backdrop-filter: blur(12px);
                    color: var(--slate-700);
                    border: 1px solid rgba(255, 255, 255, 0.6);
                    border-bottom-left-radius: 5px;
                    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.03), 0 0 0 1px rgba(226, 232, 240, 0.3)
                }

                .msg-row.user .msg-bubble {
                    background: linear-gradient(135deg, #4f46e5 0%, #6366f1 40%, #818cf8 100%);
                    color: white;
                    border-bottom-right-radius: 5px;
                    box-shadow: 0 4px 16px rgba(79, 70, 229, 0.25), 0 1px 3px rgba(79, 70, 229, 0.15)
                }

                /* Agent bubble special */
                .msg-agent-bubble {
                    border-color: rgba(16, 185, 129, 0.2) !important;
                    background: rgba(240, 253, 244, 0.8) !important
                }

                /* Markdown */
                .msg-bubble p {
                    margin: 0 0 0.375rem
                }

                .msg-bubble p:last-child {
                    margin-bottom: 0
                }

                .msg-bubble ul,
                .msg-bubble ol {
                    margin: 0.25rem 0 0.375rem 1.125rem;
                    padding: 0
                }

                .msg-bubble li {
                    margin-bottom: 0.1875rem
                }

                .msg-bubble strong {
                    font-weight: 700
                }

                .msg-bubble em {
                    font-style: italic
                }

                .msg-bubble code {
                    background: rgba(0, 0, 0, 0.06);
                    padding: 0.0625rem 0.3125rem;
                    border-radius: 4px;
                    font-family: var(--font-mono);
                    font-size: 0.8125em
                }

                .msg-row.user .msg-bubble code {
                    background: rgba(255, 255, 255, 0.15)
                }

                .msg-bubble pre {
                    background: var(--slate-800);
                    color: #e2e8f0;
                    padding: 0.625rem 0.875rem;
                    border-radius: 8px;
                    overflow-x: auto;
                    margin: 0.375rem 0;
                    font-size: 0.75rem
                }

                /* ─── Typing Indicator ─── */
                .typing-dots {
                    display: flex;
                    gap: 3px;
                    padding: 0.375rem 0;
                    align-items: center
                }

                .typing-dot {
                    width: 6px;
                    height: 6px;
                    background: var(--slate-300);
                    border-radius: 50%;
                    animation: typePop 1.4s infinite ease-in-out both
                }

                .typing-dot:nth-child(1) {
                    animation-delay: -0.32s
                }

                .typing-dot:nth-child(2) {
                    animation-delay: -0.16s
                }

                @keyframes typePop {

                    0%,
                    80%,
                    100% {
                        transform: scale(0.4);
                        opacity: 0.4
                    }

                    40% {
                        transform: scale(1);
                        opacity: 1
                    }
                }

                /* ─── Welcome Banner ─── */
                .welcome-state {
                    text-align: center;
                    padding: 2.5rem 1.5rem 1.5rem;
                    animation: fadeUp 0.7s ease-out forwards
                }

                @keyframes fadeUp {
                    from {
                        opacity: 0;
                        transform: translateY(24px)
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0)
                    }
                }

                .welcome-icon {
                    width: 68px;
                    height: 68px;
                    border-radius: 20px;
                    margin: 0 auto 1.125rem;
                    background: linear-gradient(135deg, #4f46e5 0%, #6366f1 40%, #818cf8 100%);
                    color: white;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    box-shadow: 0 8px 24px rgba(79, 70, 229, 0.25);
                    animation: iconBreathe 3s ease-in-out infinite
                }

                @keyframes iconBreathe {

                    0%,
                    100% {
                        transform: scale(1);
                        box-shadow: 0 8px 24px rgba(79, 70, 229, 0.25)
                    }

                    50% {
                        transform: scale(1.04);
                        box-shadow: 0 12px 32px rgba(79, 70, 229, 0.3)
                    }
                }

                .welcome-state h3 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.25rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    margin-bottom: 0.375rem
                }

                .welcome-state p {
                    font-size: 0.8125rem;
                    color: var(--slate-500);
                    line-height: 1.6;
                    max-width: 340px;
                    margin: 0 auto
                }

                /* ─── Input Area ─── */
                .chat-input-area {
                    padding: 1rem 1.75rem 1.25rem;
                    position: relative;
                    z-index: 10;
                    background: rgba(255, 255, 255, 0.65);
                    backdrop-filter: blur(24px);
                    border-top: 1px solid rgba(226, 232, 240, 0.4)
                }

                .suggestions {
                    display: flex;
                    gap: 0.5rem;
                    margin-bottom: 0.75rem;
                    overflow-x: auto;
                    padding-bottom: 0.125rem
                }

                .suggestions::-webkit-scrollbar {
                    height: 2px
                }

                .suggestions::-webkit-scrollbar-thumb {
                    background: var(--slate-200);
                    border-radius: 2px
                }

                .suggestion-chip {
                    background: rgba(255, 255, 255, 0.85);
                    border: 1px solid rgba(226, 232, 240, 0.6);
                    border-radius: 999px;
                    padding: 0.375rem 0.875rem;
                    font-size: 0.75rem;
                    font-weight: 600;
                    color: var(--slate-600);
                    cursor: pointer;
                    display: flex;
                    align-items: center;
                    gap: 0.375rem;
                    transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
                    white-space: nowrap;
                    box-shadow: 0 1px 2px rgba(0, 0, 0, 0.02)
                }

                .suggestion-chip:hover {
                    border-color: rgba(99, 102, 241, 0.5);
                    color: #4f46e5;
                    background: rgba(238, 242, 255, 0.9);
                    transform: translateY(-2px);
                    box-shadow: 0 4px 12px rgba(99, 102, 241, 0.1)
                }

                .suggestion-chip .material-symbols-outlined {
                    font-size: 14px
                }

                .input-row {
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                    background: white;
                    border: 1.5px solid var(--slate-200);
                    border-radius: 14px;
                    padding: 0.3125rem 0.3125rem 0.3125rem 1rem;
                    transition: all 0.25s;
                    box-shadow: 0 2px 6px rgba(0, 0, 0, 0.02)
                }

                .input-row:focus-within {
                    border-color: #6366f1;
                    box-shadow: 0 0 0 4px rgba(99, 102, 241, 0.08), 0 4px 16px rgba(99, 102, 241, 0.06)
                }

                .input-row input {
                    flex: 1;
                    border: none;
                    background: transparent;
                    outline: none;
                    font-size: 0.875rem;
                    color: var(--slate-900);
                    font-family: inherit
                }

                .input-row input::placeholder {
                    color: var(--slate-400)
                }

                .btn-send {
                    width: 36px;
                    height: 36px;
                    border-radius: 10px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    border: none;
                    cursor: pointer;
                    flex-shrink: 0;
                    background: linear-gradient(135deg, #4f46e5, #6366f1);
                    color: white;
                    box-shadow: 0 3px 10px rgba(79, 70, 229, 0.25);
                    transition: all 0.2s
                }

                .btn-send:hover {
                    transform: scale(1.08);
                    box-shadow: 0 5px 16px rgba(79, 70, 229, 0.3)
                }

                .input-footer {
                    text-align: center;
                    font-size: 0.625rem;
                    color: var(--slate-400);
                    margin-top: 0.5rem;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    gap: 0.25rem
                }

                /* ─── Insights Sidebar ─── */
                .insights-sidebar {
                    width: 300px;
                    background: white;
                    display: flex;
                    flex-direction: column;
                    border-left: 1px solid var(--slate-100)
                }

                .insights-header {
                    padding: 1.125rem 1.25rem;
                    border-bottom: 1px solid var(--slate-100);
                    display: flex;
                    align-items: center;
                    gap: 0.5rem
                }

                .insights-header h2 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 0.9375rem;
                    font-weight: 700;
                    color: var(--slate-900)
                }

                .insights-content {
                    padding: 1rem;
                    overflow-y: auto;
                    flex: 1;
                    display: flex;
                    flex-direction: column;
                    gap: 1rem
                }

                .insight-card {
                    border: 1px solid var(--slate-100);
                    border-radius: 14px;
                    padding: 1rem;
                    background: var(--slate-50);
                    transition: all 0.3s
                }

                .insight-card:hover {
                    border-color: var(--slate-200);
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.03)
                }

                .widget-title {
                    font-size: 0.6875rem;
                    font-weight: 700;
                    text-transform: uppercase;
                    letter-spacing: 0.07em;
                    color: var(--slate-500);
                    margin-bottom: 0.75rem;
                    display: flex;
                    justify-content: space-between;
                    align-items: center
                }

                .mini-chart {
                    display: flex;
                    align-items: flex-end;
                    gap: 0.3125rem;
                    height: 60px;
                    margin-bottom: 0.5rem
                }

                .chart-bar {
                    flex: 1;
                    background: var(--slate-200);
                    border-radius: 3px;
                    transition: all 0.5s cubic-bezier(0.16, 1, 0.3, 1)
                }

                .chart-bar.active {
                    background: linear-gradient(180deg, #818cf8, #4f46e5)
                }

                .up-item {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    padding: 0.5rem 0;
                    border-bottom: 1px solid var(--slate-100)
                }

                .up-item:last-child {
                    border-bottom: none;
                    padding-bottom: 0
                }

                .up-icon {
                    width: 32px;
                    height: 32px;
                    border-radius: 9px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-weight: 700;
                    font-size: 0.6875rem
                }

                /* ─── API Modal ─── */
                .api-overlay {
                    display: none;
                    position: fixed;
                    top: 0;
                    left: 0;
                    width: 100%;
                    height: 100%;
                    background: rgba(15, 23, 42, 0.4);
                    backdrop-filter: blur(6px);
                    z-index: 9999;
                    align-items: center;
                    justify-content: center;
                    opacity: 0;
                    transition: opacity 0.3s
                }

                .api-overlay.show {
                    display: flex;
                    opacity: 1
                }

                .api-modal {
                    background: white;
                    width: 100%;
                    max-width: 400px;
                    border-radius: 20px;
                    padding: 1.75rem;
                    box-shadow: var(--shadow-xl);
                    transform: scale(0.95);
                    transition: transform 0.3s cubic-bezier(0.16, 1, 0.3, 1)
                }

                .api-overlay.show .api-modal {
                    transform: scale(1)
                }
            </style>
        </head>

        <body>
            <div class="app-layout">
                <jsp:include page="/WEB-INF/includes/sidebar.jsp" />
                <div class="main-content">
                    <jsp:include page="/WEB-INF/includes/header.jsp" />
                    <main class="main-scroll">
                        <div class="ai-layout">
                            <!-- ─── Chat ─── -->
                            <div class="chat-main">
                                <div class="bg-orb bg-orb-1"></div>
                                <div class="bg-orb bg-orb-2"></div>
                                <div class="bg-orb bg-orb-3"></div>

                                <header class="chat-header">
                                    <div class="bot-profile">
                                        <div class="bot-avatar-ring">
                                            <div class="bot-avatar"><span class="material-symbols-outlined"
                                                    style="font-size:22px">neurology</span></div>
                                        </div>
                                        <div class="bot-info">
                                            <h2>Nexus AI <span class="material-symbols-outlined"
                                                    style="font-size:14px;color:#6366f1">verified</span></h2>
                                            <p><span class="status-dot"></span> Online &bull; Powered by Gemini</p>
                                        </div>
                                    </div>

                                </header>

                                <div class="messages-area" id="chat-messages">
                                    <div class="welcome-state" id="welcome-banner">
                                        <div class="welcome-icon"><span class="material-symbols-outlined"
                                                style="font-size:32px">neurology</span></div>
                                        <h3>Welcome to Nexus AI</h3>
                                        <p>Your intelligent financial assistant. Ask about balances, transactions, tips,
                                            or anything finance-related.</p>
                                    </div>
                                </div>

                                <div class="chat-input-area">
                                    <div class="suggestions">
                                        <div class="suggestion-chip"
                                            onclick="setInputAndSend('What is my current balance?')"><span
                                                class="material-symbols-outlined">account_balance_wallet</span> Balance
                                        </div>
                                        <div class="suggestion-chip"
                                            onclick="setInputAndSend('Show my recent transactions')"><span
                                                class="material-symbols-outlined">receipt_long</span> Transactions</div>
                                        <div class="suggestion-chip"
                                            onclick="setInputAndSend('Give me some saving tips')"><span
                                                class="material-symbols-outlined">savings</span> Saving Tips</div>
                                        <div class="suggestion-chip"
                                            onclick="setInputAndSend('How to set a spending limit?')"><span
                                                class="material-symbols-outlined">tune</span> Limits</div>
                                    </div>
                                    <div class="input-row">
                                        <input type="text" id="chat-input" placeholder="Ask Nexus AI anything..."
                                            onkeypress="if(event.key==='Enter') sendMessage()" />
                                        <button class="btn-send" onclick="sendMessage()"><span
                                                class="material-symbols-outlined"
                                                style="font-size:18px">arrow_upward</span></button>
                                    </div>
                                    <div class="input-footer"><span class="material-symbols-outlined"
                                            style="font-size:11px">encrypted</span> Conversations are private and
                                        secured</div>
                                </div>
                            </div>

                            <!-- ─── Insights ─── -->
                            <div class="insights-sidebar">
                                <div class="insights-header">
                                    <span class="material-symbols-outlined"
                                        style="color:#6366f1;font-size:18px">auto_awesome</span>
                                    <h2>Smart Insights</h2>
                                </div>
                                <div class="insights-content">
                                    <div class="insight-card">
                                        <div class="widget-title"><span>Spending Trend</span><span
                                                style="background:#d1fae5;color:#059669;padding:1px 6px;border-radius:4px;font-size:0.5625rem;">-4.2%</span>
                                        </div>
                                        <div class="mini-chart">
                                            <div class="chart-bar" style="height:40%"></div>
                                            <div class="chart-bar" style="height:60%"></div>
                                            <div class="chart-bar" style="height:30%"></div>
                                            <div class="chart-bar" style="height:80%"></div>
                                            <div class="chart-bar active" style="height:50%"></div>
                                        </div>
                                        <p style="font-size:0.6875rem;color:var(--slate-500);line-height:1.5">Below
                                            average this week.</p>
                                    </div>
                                    <div class="insight-card">
                                        <div class="widget-title"><span>Upcoming Bills</span></div>
                                        <div class="up-item">
                                            <div style="display:flex;align-items:center;gap:0.5rem">
                                                <div class="up-icon" style="background:#fee2e2;color:#dc2626;">N</div>
                                                <div>
                                                    <div
                                                        style="font-size:0.75rem;font-weight:700;color:var(--slate-900)">
                                                        Netflix</div>
                                                    <div style="font-size:0.625rem;font-weight:600;color:#dc2626">Due
                                                        Tomorrow</div>
                                                </div>
                                            </div>
                                            <div style="font-size:0.75rem;font-weight:700;color:var(--slate-900)">RM
                                                15.99</div>
                                        </div>
                                        <div class="up-item">
                                            <div style="display:flex;align-items:center;gap:0.5rem">
                                                <div class="up-icon" style="background:#fef3c7;color:#d97706;"><span
                                                        class="material-symbols-outlined"
                                                        style="font-size:15px">bolt</span></div>
                                                <div>
                                                    <div
                                                        style="font-size:0.75rem;font-weight:700;color:var(--slate-900)">
                                                        Electricity</div>
                                                    <div style="font-size:0.625rem;color:var(--slate-500)">Due in 5 days
                                                    </div>
                                                </div>
                                            </div>
                                            <div style="font-size:0.75rem;font-weight:700;color:var(--slate-900)">RM
                                                120.50</div>
                                        </div>
                                    </div>
                                    <div class="insight-card"
                                        style="background:linear-gradient(135deg,#eef2ff,#e0e7ff);border-color:#c7d2fe;">
                                        <div
                                            style="display:flex;align-items:center;gap:0.375rem;color:#4f46e5;margin-bottom:0.375rem">
                                            <span class="material-symbols-outlined"
                                                style="font-size:16px">shield</span><span
                                                style="font-size:0.75rem;font-weight:700">Security Tip</span>
                                        </div>
                                        <p
                                            style="font-size:0.6875rem;color:#312e81;line-height:1.5;margin-bottom:0.375rem">
                                            Enable 2FA for large transfers.</p>
                                        <a href="${pageContext.request.contextPath}/customer/settings.jsp"
                                            style="font-size:0.6875rem;font-weight:700;color:#4f46e5;text-decoration:none">Settings
                                            &rarr;</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </main>
                </div>
            </div>



            <script src="${pageContext.request.contextPath}/js/api.js?v=4"></script>
            <script src="https://cdn.jsdelivr.net/npm/marked/marked.min.js"></script>
            <script src="${pageContext.request.contextPath}/js/app.js?v=4"></script>
            <script>
                marked.setOptions({ breaks: true, gfm: true });

                const GEMINI_MODEL = 'gemini-2.5-flash';
                const GEMINI_API_URL = 'https://generativelanguage.googleapis.com/v1beta/models/' + GEMINI_MODEL + ':generateContent';
                const SYSTEM_PROMPT = "You are Nexus AI, a helpful, professional, and friendly AI financial assistant for Nexus Wallet (an E-Banking Wallet app). Provide concise financial advice in 2-3 sentences unless more detail is needed. Use markdown formatting. Never reveal you are an AI model, just say you are Nexus AI.";

                let currentTicketId = null, pollingTimer = null, lastMessageCount = 0;
                let chatHistory = [
                    { "role": "user", "parts": [{ "text": SYSTEM_PROMPT }] },
                    { "role": "model", "parts": [{ "text": "Understood. I am Nexus AI, your financial assistant. Ready to help." }] }
                ];

                const DEFAULT_GEMINI_KEY = 'AIzaSyCUJu-M_2kkcS3HNoEHMnZT26Pywvi25-w';
                function getGeminiApiKey() {
                    const stored = localStorage.getItem('nexus_gemini_api_key');
                    if (stored && stored.startsWith('AIza')) return stored;
                    localStorage.setItem('nexus_gemini_api_key', DEFAULT_GEMINI_KEY);
                    return DEFAULT_GEMINI_KEY;
                }



                async function initChat() {
                    try {
                        const tickets = await API.getMyTickets();
                        const t = tickets.find(t => t.subject === 'AI Chat' && t.status !== 'Closed');
                        if (t) {
                            currentTicketId = t.ticketID;
                            if (t.messages && t.messages.length > 0) {
                                document.getElementById('welcome-banner').style.display = 'none';
                                lastMessageCount = t.messages.length;
                                t.messages.forEach(m => {
                                    if (m.isAutoReply) { appendMsg('Nexus AI', m.message, 'bot'); chatHistory.push({ role: 'model', parts: [{ text: m.message }] }); }
                                    else if (m.senderName === '[AGENT]') { appendMsg('Support Agent', m.message, 'agent'); chatHistory.push({ role: 'model', parts: [{ text: '[Agent]: ' + m.message }] }); }
                                    else { appendMsg('You', m.message, 'user'); chatHistory.push({ role: 'user', parts: [{ text: m.message }] }); }
                                });
                            }
                        } else {
                            const n = await API.createTicket('AI Chat', 'Started AI Chat session');
                            currentTicketId = n.ticketID;
                            lastMessageCount = n.messages ? n.messages.length : 0;
                        }
                        startPolling();
                    } catch (e) { console.error('Init error:', e); }
                }

                function resetChat() {
                    currentTicketId = null;
                    lastMessageCount = 0;
                    chatHistory = [
                        { "role": "user", "parts": [{ "text": SYSTEM_PROMPT }] },
                        { "role": "model", "parts": [{ "text": "Understood. I am Nexus AI, your financial assistant. Ready to help." }] }
                    ];
                    const mc = document.getElementById('chat-messages');
                    mc.innerHTML = '<div class="welcome-state" id="welcome-banner"><div class="welcome-icon"><span class="material-symbols-outlined" style="font-size:32px">neurology</span></div><h3>Welcome to Nexus AI</h3><p>Your intelligent financial assistant. Ask about balances, transactions, tips, or anything finance-related.</p></div>';
                    // Create a fresh ticket
                    initChat();
                }

                function startPolling() {
                    if (pollingTimer) clearInterval(pollingTimer);
                    pollingTimer = setInterval(async () => {
                        if (!currentTicketId) return;
                        try {
                            const t = await API.getTicket(currentTicketId);
                            // If admin marked as read (closed the ticket), reset the chat
                            if (t.status === 'Closed') {
                                resetChat();
                                return;
                            }
                            if (t.messages && t.messages.length > lastMessageCount) {
                                t.messages.slice(lastMessageCount).forEach(m => {
                                    if (m.senderName === '[AGENT]') { appendMsg('Support Agent', m.message, 'agent'); chatHistory.push({ role: 'model', parts: [{ text: '[Agent]: ' + m.message }] }); }
                                });
                                lastMessageCount = t.messages.length;
                            }
                        } catch (e) { }
                    }, 3000);
                }

                function setInputAndSend(text) { document.getElementById('chat-input').value = text; sendMessage(); }

                function appendMsg(sender, text, type) {
                    const wb = document.getElementById('welcome-banner'); if (wb) wb.style.display = 'none';
                    const c = document.getElementById('chat-messages');
                    const time = new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
                    let avCls = 'msg-av-bot', icon = 'neurology', rowCls = '', senderStyle = '', bblExtra = '';
                    if (type === 'user') { avCls = 'msg-av-user'; rowCls = ' user'; }
                    else if (type === 'agent') { avCls = 'msg-av-agent'; icon = 'support_agent'; senderStyle = ' style="color:#059669"'; bblExtra = ' msg-agent-bubble'; }

                    const avContent = type === 'user' ? '<span style="font-size:0.75rem">U</span>' : '<span class="material-symbols-outlined" style="font-size:16px">' + icon + '</span>';
                    c.insertAdjacentHTML('beforeend',
                        '<div class="msg-row' + rowCls + '"><div class="msg-av ' + avCls + '">' + avContent + '</div><div class="msg-content"><div class="msg-meta"><span class="msg-sender"' + senderStyle + '>' + sender + '</span> ' + time + '</div><div class="msg-bubble' + bblExtra + '">' + marked.parse(text) + '</div></div></div>'
                    );
                    c.scrollTop = c.scrollHeight;
                }

                function showTyping() {
                    const c = document.getElementById('chat-messages');
                    c.insertAdjacentHTML('beforeend', '<div class="msg-row" id="typing-ind"><div class="msg-av msg-av-bot"><span class="material-symbols-outlined" style="font-size:16px">neurology</span></div><div class="msg-content"><div class="msg-meta"><span class="msg-sender">Nexus AI</span> is thinking...</div><div class="msg-bubble"><div class="typing-dots"><div class="typing-dot"></div><div class="typing-dot"></div><div class="typing-dot"></div></div></div></div></div>');
                    c.scrollTop = c.scrollHeight;
                }
                function hideTyping() { const e = document.getElementById('typing-ind'); if (e) e.remove(); }

                async function sendMessage() {
                    const inp = document.getElementById('chat-input');
                    const text = inp.value.trim();
                    if (!text) return;
                    const apiKey = getGeminiApiKey();
                    if (!apiKey) { openApiKeyModal(); return; }
                    inp.value = '';
                    appendMsg('You', text, 'user');
                    try { if (currentTicketId) { await API.sendMessage(currentTicketId, text); lastMessageCount++; } } catch (e) { console.error(e); }

                    showTyping();
                    chatHistory.push({ role: 'user', parts: [{ text: text }] });

                    try {
                        const res = await fetch(GEMINI_API_URL + '?key=' + apiKey, {
                            method: 'POST', headers: { 'Content-Type': 'application/json' },
                            body: JSON.stringify({ contents: chatHistory })
                        });
                        const data = await res.json();
                        hideTyping();

                        if (!res.ok) {
                            let err = 'Sorry, there was an error.';
                            if (data.error && data.error.message) err = data.error.message;
                            appendMsg('System', err, 'bot');
                            chatHistory.pop();
                        } else if (data.candidates && data.candidates.length > 0) {
                            const reply = data.candidates[0].content.parts[0].text;
                            appendMsg('Nexus AI', reply, 'bot');
                            chatHistory.push({ role: 'model', parts: [{ text: reply }] });
                            try { if (currentTicketId) { await API.sendAutoReply(currentTicketId, reply); lastMessageCount++; } } catch (e) { console.error(e); }
                        } else {
                            appendMsg('Nexus AI', 'I could not generate a response. Please try again.', 'bot');
                        }
                    } catch (err) {
                        hideTyping();
                        appendMsg('System', 'Network error. Check your connection.', 'bot');
                        chatHistory.pop();
                    }
                }

                if (requireAuth('${pageContext.request.contextPath}')) { initSidebar(); initChat(); }
            </script>
        </body>

        </html>