<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% request.setAttribute("currentPage", "cards" ); request.setAttribute("pageTitle", "" ); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Cards - Nexus Wallet</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
            <link href="https://fonts.googleapis.com/css2?family=JetBrains+Mono:wght@400;600;700&display=swap"
                rel="stylesheet">
            <style>
                .app-layout {
                    font-family: 'Outfit', 'Inter', sans-serif;
                }

                .main-scroll {
                    background: linear-gradient(180deg, #f8fafc 0%, #f1f5f9 100%);
                }

                .page-title-section {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    flex-wrap: wrap;
                    gap: 1rem;
                    margin-bottom: 2rem;
                }

                .page-title-section h1 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.75rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    letter-spacing: -0.02em;
                }

                .page-title-section p {
                    color: var(--slate-500);
                    font-size: 0.9375rem;
                    margin-top: 0.25rem;
                }

                .btn-gradient {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.5rem;
                    background: linear-gradient(135deg, #2563eb, #4f46e5);
                    color: white;
                    font-weight: 700;
                    font-size: 0.875rem;
                    padding: 0.75rem 1.25rem;
                    border-radius: 12px;
                    border: none;
                    cursor: pointer;
                    box-shadow: 0 4px 14px rgba(37, 99, 235, 0.3);
                    transition: transform 0.2s, box-shadow 0.2s;
                    font-family: inherit;
                }

                .btn-gradient:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4);
                }

                /* ============================================== */
                /* 3D CARD SYSTEM */
                /* ============================================== */
                .cards-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fill, minmax(380px, 1fr));
                    gap: 2rem;
                    margin-bottom: 2rem;
                }

                /* 3D Perspective Container */
                .card-3d-scene {
                    perspective: 1500px;
                    width: 100%;
                    min-height: 230px;
                    cursor: pointer;
                    transform-style: preserve-3d;
                }

                .card-3d-inner {
                    position: relative;
                    width: 100%;
                    height: 230px;
                    transition: transform 0.6s cubic-bezier(0.23, 1, 0.32, 1), box-shadow 0.6s cubic-bezier(0.23, 1, 0.32, 1);
                    transform-style: preserve-3d;
                    border-radius: 20px;
                    box-shadow: 0 10px 30px -10px rgba(0, 0, 0, 0.3);
                }

                .card-3d-scene.flipped .card-3d-inner {
                    transform: rotateY(180deg);
                }

                /* Mouse tilt hover effect */
                .card-3d-inner.tilting {
                    transition: transform 0.1s ease-out, box-shadow 0.1s ease-out;
                    box-shadow: -20px 30px 50px -15px rgba(0, 0, 0, 0.4), 0 0 20px rgba(255, 255, 255, 0.1) inset;
                }

                /* Front & Back shared */
                .card-front,
                .card-back {
                    position: absolute;
                    width: 100%;
                    height: 100%;
                    border-radius: 20px;
                    backface-visibility: hidden;
                    -webkit-backface-visibility: hidden;
                    overflow: hidden;
                    border: 1px solid rgba(255, 255, 255, 0.1);
                }

                /* ============ CARD FRONT ============ */
                .card-front {
                    display: flex;
                    flex-direction: column;
                    justify-content: space-between;
                    padding: 1.75rem 2rem;
                    color: white;
                    z-index: 2;
                }

                /* Holographic shimmer / Glare overlay */
                .card-front::before {
                    content: '';
                    position: absolute;
                    inset: -50%;
                    /* Allow glare to move far */
                    background: radial-gradient(circle at var(--glare-x, 50%) var(--glare-y, 50%),
                            rgba(255, 255, 255, 0.4) 0%,
                            rgba(255, 255, 255, 0.05) 30%,
                            transparent 70%);
                    z-index: 3;
                    pointer-events: none;
                    opacity: 0;
                    transition: opacity 0.4s ease;
                    mix-blend-mode: overlay;
                    transform: translate3d(0, 0, 0);
                    /* will be updated via JS */
                }

                .card-3d-scene:hover .card-front::before {
                    opacity: 1;
                }

                /* Glow orbs */
                .card-front::after {
                    content: '';
                    position: absolute;
                    top: -30%;
                    right: -20%;
                    width: 60%;
                    height: 150%;
                    background: radial-gradient(circle, rgba(255, 255, 255, 0.12) 0%, transparent 60%);
                    border-radius: 50%;
                    pointer-events: none;
                }

                .card-glow-bottom {
                    position: absolute;
                    bottom: -40%;
                    left: -20%;
                    width: 50%;
                    height: 100%;
                    background: radial-gradient(circle, rgba(255, 255, 255, 0.05) 0%, transparent 60%);
                    border-radius: 50%;
                    pointer-events: none;
                }

                /* Card content layers */
                .card-top {
                    display: flex;
                    justify-content: space-between;
                    align-items: flex-start;
                    position: relative;
                    z-index: 4;
                }

                /* Realistic EMV Chip */
                .card-chip-3d {
                    width: 50px;
                    height: 38px;
                    border-radius: 8px;
                    background: linear-gradient(145deg, #e8d5a3, #c9a84c, #e8d5a3, #b8963a);
                    box-shadow: inset 0 1px 2px rgba(255, 255, 255, 0.4), inset 0 -1px 2px rgba(0, 0, 0, 0.15),
                        0 2px 4px rgba(0, 0, 0, 0.2);
                    position: relative;
                    overflow: hidden;
                }

                .card-chip-3d::before {
                    content: '';
                    position: absolute;
                    inset: 4px;
                    border: 1px solid rgba(0, 0, 0, 0.12);
                    border-radius: 4px;
                }

                .card-chip-3d::after {
                    content: '';
                    position: absolute;
                    top: 50%;
                    left: 4px;
                    right: 4px;
                    height: 1px;
                    background: rgba(0, 0, 0, 0.12);
                }

                .chip-line-v {
                    position: absolute;
                    left: 50%;
                    top: 4px;
                    bottom: 4px;
                    width: 1px;
                    background: rgba(0, 0, 0, 0.12);
                }

                /* NFC / Contactless icon */
                .card-contactless {
                    width: 28px;
                    height: 28px;
                    opacity: 0.6;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                }

                .card-contactless svg {
                    width: 100%;
                    height: 100%;
                }

                .card-type-logo {
                    font-size: 1.5rem;
                    font-weight: 800;
                    letter-spacing: 0.05em;
                    text-transform: uppercase;
                    opacity: 0.9;
                    text-shadow: 0 2px 4px rgba(0, 0, 0, 0.15);
                }

                .card-number {
                    font-family: 'JetBrains Mono', monospace;
                    font-size: 1.3rem;
                    font-weight: 600;
                    letter-spacing: 0.18em;
                    position: relative;
                    z-index: 4;
                    text-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
                }

                .card-bottom {
                    display: flex;
                    justify-content: space-between;
                    align-items: flex-end;
                    position: relative;
                    z-index: 4;
                }

                .card-holder-label {
                    font-size: 0.6rem;
                    text-transform: uppercase;
                    letter-spacing: 0.12em;
                    opacity: 0.6;
                    margin-bottom: 0.25rem;
                }

                .card-holder-name {
                    font-size: 0.875rem;
                    font-weight: 700;
                    letter-spacing: 0.06em;
                    text-shadow: 0 1px 2px rgba(0, 0, 0, 0.15);
                }

                .card-expiry {
                    text-align: right;
                }

                .card-expiry-value {
                    font-size: 0.875rem;
                    font-weight: 700;
                    text-shadow: 0 1px 2px rgba(0, 0, 0, 0.15);
                }

                /* Status badge */
                .card-status-badge {
                    position: absolute;
                    top: 0.75rem;
                    right: 0.75rem;
                    z-index: 5;
                    padding: 0.2rem 0.6rem;
                    border-radius: 999px;
                    font-size: 0.625rem;
                    font-weight: 700;
                    text-transform: uppercase;
                    letter-spacing: 0.06em;
                }

                .card-status-active {
                    background: rgba(34, 197, 94, 0.2);
                    color: #86efac;
                    border: 1px solid rgba(34, 197, 94, 0.3);
                }

                .card-status-frozen {
                    background: rgba(239, 68, 68, 0.2);
                    color: #fca5a5;
                    border: 1px solid rgba(239, 68, 68, 0.3);
                }

                /* Color themes */
                .card-primary {
                    background: linear-gradient(135deg, #2563eb 0%, #4f46e5 50%, #7c3aed 100%);
                    box-shadow: 0 15px 35px -8px rgba(37, 99, 235, 0.45);
                }

                .card-dark {
                    background: linear-gradient(135deg, #0f172a 0%, #1e293b 50%, #334155 100%);
                    box-shadow: 0 15px 35px -8px rgba(15, 23, 42, 0.45);
                }

                .card-emerald {
                    background: linear-gradient(135deg, #059669 0%, #047857 50%, #065f46 100%);
                    box-shadow: 0 15px 35px -8px rgba(5, 150, 105, 0.45);
                }

                .card-rose {
                    background: linear-gradient(135deg, #e11d48 0%, #be123c 50%, #9f1239 100%);
                    box-shadow: 0 15px 35px -8px rgba(225, 29, 72, 0.45);
                }

                /* ============ CARD BACK ============ */
                .card-back {
                    transform: rotateY(180deg);
                    display: flex;
                    flex-direction: column;
                    background: linear-gradient(135deg, #1e293b, #0f172a);
                    color: white;
                }

                .magnetic-strip {
                    width: 100%;
                    height: 50px;
                    margin-top: 28px;
                    background: linear-gradient(180deg, #111 0%, #222 30%, #1a1a1a 70%, #111 100%);
                    box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.05), inset 0 -1px 0 rgba(0, 0, 0, 0.5);
                }

                .card-back-content {
                    padding: 1.25rem 2rem;
                    flex: 1;
                    display: flex;
                    flex-direction: column;
                    gap: 1rem;
                }

                .signature-strip {
                    display: flex;
                    align-items: center;
                    gap: 0.75rem;
                }

                .signature-strip-label {
                    font-size: 0.6rem;
                    text-transform: uppercase;
                    letter-spacing: 0.1em;
                    color: rgba(255, 255, 255, 0.5);
                    min-width: 60px;
                }

                .signature-box {
                    flex: 1;
                    height: 36px;
                    border-radius: 4px;
                    background: repeating-linear-gradient(90deg, #f1f5f9, #f1f5f9 2px, #e2e8f0 2px, #e2e8f0 4px);
                    display: flex;
                    align-items: center;
                    justify-content: flex-end;
                    padding-right: 0.75rem;
                }

                .cvv-display {
                    font-family: 'JetBrains Mono', monospace;
                    font-size: 0.875rem;
                    font-weight: 700;
                    color: #0f172a;
                    font-style: italic;
                }

                .card-back-info {
                    margin-top: auto;
                    padding-top: 0.75rem;
                    border-top: 1px solid rgba(255, 255, 255, 0.08);
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                }

                .card-back-bank {
                    font-size: 0.6875rem;
                    color: rgba(255, 255, 255, 0.4);
                    letter-spacing: 0.05em;
                }

                .card-back-logo {
                    font-size: 1rem;
                    font-weight: 800;
                    opacity: 0.3;
                    letter-spacing: 0.05em;
                }

                .card-back-barcode {
                    display: flex;
                    align-items: flex-end;
                    gap: 1px;
                    height: 28px;
                    margin-top: 0.5rem;
                    opacity: 0.15;
                }

                .card-back-barcode span {
                    display: inline-block;
                    width: 2px;
                    background: white;
                    border-radius: 1px;
                }

                /* Flip instruction */
                .flip-hint {
                    text-align: center;
                    font-size: 0.7rem;
                    font-weight: 600;
                    color: var(--slate-400);
                    margin-top: -0.5rem;
                    letter-spacing: 0.04em;
                    opacity: 0;
                    transition: opacity 0.3s;
                }

                .card-3d-scene:hover+.flip-hint,
                .flip-hint.visible {
                    opacity: 1;
                }

                /* Add Card Placeholder */
                .add-card-placeholder {
                    border: 2px dashed var(--slate-300);
                    border-radius: 20px;
                    min-height: 230px;
                    display: flex;
                    flex-direction: column;
                    align-items: center;
                    justify-content: center;
                    gap: 0.75rem;
                    cursor: pointer;
                    transition: all 0.25s;
                    background: rgba(255, 255, 255, 0.5);
                }

                .add-card-placeholder:hover {
                    border-color: var(--primary);
                    background: rgba(37, 99, 235, 0.03);
                }

                .add-card-placeholder .add-icon {
                    width: 56px;
                    height: 56px;
                    border-radius: 50%;
                    background: var(--slate-100);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    color: var(--slate-500);
                    transition: all 0.25s;
                }

                .add-card-placeholder:hover .add-icon {
                    background: #eff6ff;
                    color: var(--primary);
                }

                .add-card-placeholder span:last-child {
                    font-size: 0.9375rem;
                    font-weight: 600;
                    color: var(--slate-500);
                }

                /* Card Details Section */
                .card-details-grid {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 1.5rem;
                }

                .detail-card {
                    background: white;
                    border-radius: 16px;
                    border: 1px solid var(--slate-200);
                    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
                    overflow: hidden;
                }

                .detail-card-header {
                    padding: 1.25rem 1.5rem;
                    border-bottom: 1px solid var(--slate-100);
                }

                .detail-card-header h3 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1rem;
                    font-weight: 700;
                    color: var(--slate-900);
                }

                .detail-card-body {
                    padding: 1.5rem;
                }

                .detail-row {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    padding: 0.75rem 0;
                }

                .detail-row+.detail-row {
                    border-top: 1px solid var(--slate-100);
                }

                .detail-label {
                    font-size: 0.875rem;
                    color: var(--slate-500);
                    font-weight: 500;
                }

                .detail-value {
                    font-size: 0.875rem;
                    font-weight: 700;
                    color: var(--slate-900);
                }

                /* Card Actions */
                .card-actions-grid {
                    display: grid;
                    grid-template-columns: repeat(4, 1fr);
                    gap: 0.75rem;
                    margin-top: 1rem;
                }

                .card-action-btn {
                    display: flex;
                    flex-direction: column;
                    align-items: center;
                    gap: 0.5rem;
                    padding: 1rem;
                    border-radius: 12px;
                    border: 1px solid var(--slate-200);
                    background: white;
                    cursor: pointer;
                    font-family: inherit;
                    transition: all 0.2s;
                }

                .card-action-btn:hover {
                    border-color: var(--primary);
                    background: #f8fafc;
                    transform: translateY(-2px);
                }

                .card-action-btn .material-symbols-outlined {
                    font-size: 22px;
                    color: var(--primary);
                }

                .card-action-btn span:last-child {
                    font-size: 0.75rem;
                    font-weight: 600;
                    color: var(--slate-700);
                }

                /* Recent Card Transactions */
                .card-tx-row {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    padding: 0.875rem 0;
                }

                .card-tx-row+.card-tx-row {
                    border-top: 1px solid var(--slate-100);
                }

                .card-tx-left {
                    display: flex;
                    align-items: center;
                    gap: 0.75rem;
                }

                .card-tx-icon {
                    width: 36px;
                    height: 36px;
                    border-radius: 8px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                }

                .card-tx-name {
                    font-size: 0.875rem;
                    font-weight: 600;
                    color: var(--slate-900);
                }

                .card-tx-date {
                    font-size: 0.75rem;
                    color: var(--slate-500);
                    margin-top: 0.125rem;
                }

                .card-tx-amount {
                    font-size: 0.875rem;
                    font-weight: 700;
                }

                /* Modal */
                .modal-overlay {
                    position: fixed;
                    inset: 0;
                    background: rgba(0, 0, 0, 0.5);
                    backdrop-filter: blur(4px);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    z-index: 1000;
                    animation: fadeIn 0.2s ease;
                }

                .modal-content {
                    background: white;
                    border-radius: 20px;
                    padding: 2rem;
                    width: 100%;
                    max-width: 480px;
                    box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);
                    animation: slideUpFade 0.3s cubic-bezier(0.16, 1, 0.3, 1);
                }

                @keyframes fadeIn {
                    from {
                        opacity: 0;
                    }

                    to {
                        opacity: 1;
                    }
                }

                @keyframes slideUpFade {
                    from {
                        opacity: 0;
                        transform: translateY(20px);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                .modal-title {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1.25rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    margin-bottom: 1.5rem;
                }

                .modal-form-group {
                    margin-bottom: 1.25rem;
                }

                .modal-form-group label {
                    display: block;
                    font-size: 0.8125rem;
                    font-weight: 600;
                    color: var(--slate-700);
                    margin-bottom: 0.5rem;
                }

                .modal-form-group input,
                .modal-form-group select {
                    width: 100%;
                    height: 44px;
                    border-radius: 10px;
                    border: 1px solid var(--slate-200);
                    padding: 0 1rem;
                    font-size: 0.875rem;
                    font-family: inherit;
                    color: var(--slate-900);
                    outline: none;
                    transition: all 0.2s;
                    background: var(--slate-50);
                }

                .modal-form-group input:focus,
                .modal-form-group select:focus {
                    border-color: var(--primary);
                    box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
                }

                .modal-btns {
                    display: flex;
                    gap: 0.75rem;
                    margin-top: 1.5rem;
                }

                .modal-btns button {
                    flex: 1;
                    height: 44px;
                    border-radius: 10px;
                    font-weight: 700;
                    font-size: 0.875rem;
                    font-family: inherit;
                    cursor: pointer;
                    transition: all 0.2s;
                }

                .btn-cancel {
                    background: var(--slate-100);
                    color: var(--slate-700);
                    border: 1px solid var(--slate-200);
                }

                .btn-cancel:hover {
                    background: var(--slate-200);
                }

                .btn-create {
                    background: linear-gradient(135deg, #2563eb, #4f46e5);
                    color: white;
                    border: none;
                    box-shadow: 0 4px 14px rgba(37, 99, 235, 0.3);
                }

                .btn-create:hover {
                    transform: translateY(-1px);
                    box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4);
                }

                .color-picker {
                    display: flex;
                    gap: 0.75rem;
                }

                .color-option {
                    width: 36px;
                    height: 36px;
                    border-radius: 50%;
                    cursor: pointer;
                    border: 3px solid transparent;
                    transition: all 0.2s;
                }

                .color-option:hover {
                    transform: scale(1.15);
                }

                .color-option.selected {
                    border-color: var(--slate-900);
                    box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.2);
                }

                /* Selected card ring */
                .card-3d-scene.selected .card-3d-inner {
                    outline: 3px solid #2563eb;
                    outline-offset: 6px;
                    border-radius: 20px;
                }

                @media (max-width: 900px) {
                    .card-details-grid {
                        grid-template-columns: 1fr;
                    }

                    .card-actions-grid {
                        grid-template-columns: repeat(2, 1fr);
                    }

                    .cards-grid {
                        grid-template-columns: 1fr;
                    }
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
                            <!-- Page Header -->
                            <div class="page-title-section">
                                <div>
                                    <h1>Card Management</h1>
                                    <p>Manage your virtual cards and payment methods.</p>
                                </div>
                                <button class="btn-gradient" onclick="openNewCardModal()">
                                    <span class="material-symbols-outlined" style="font-size:18px">add_card</span>
                                    New Virtual Card
                                </button>
                            </div>

                            <!-- Cards Display -->
                            <div class="cards-grid" id="cards-container">
                                <!-- Cards are populated by JavaScript -->
                            </div>

                            <!-- Selected Card Details -->
                            <div id="card-details-section" style="display:none;">
                                <div class="card-details-grid">
                                    <!-- Card Info -->
                                    <div class="detail-card">
                                        <div class="detail-card-header">
                                            <h3>Card Information</h3>
                                        </div>
                                        <div class="detail-card-body">
                                            <div class="detail-row">
                                                <span class="detail-label">Card Number</span>
                                                <span class="detail-value" id="detail-number">•••• •••• •••• ••••</span>
                                            </div>
                                            <div class="detail-row">
                                                <span class="detail-label">Card Holder</span>
                                                <span class="detail-value" id="detail-holder">—</span>
                                            </div>
                                            <div class="detail-row">
                                                <span class="detail-label">Expiry Date</span>
                                                <span class="detail-value" id="detail-expiry">—</span>
                                            </div>
                                            <div class="detail-row">
                                                <span class="detail-label">CVV</span>
                                                <span class="detail-value" id="detail-cvv">•••</span>
                                            </div>
                                            <div class="detail-row">
                                                <span class="detail-label">Status</span>
                                                <span class="detail-value" id="detail-status"
                                                    style="color:#16a34a">Active</span>
                                            </div>
                                            <div class="detail-row">
                                                <span class="detail-label">Daily Limit</span>
                                                <span class="detail-value" id="detail-limit">RM 5,000.00</span>
                                            </div>
                                            <div class="card-actions-grid">
                                                <button class="card-action-btn" onclick="toggleCardFreeze()">
                                                    <span class="material-symbols-outlined"
                                                        id="freeze-icon">ac_unit</span>
                                                    <span id="freeze-label">Freeze</span>
                                                </button>
                                                <button class="card-action-btn" onclick="setCardLimit()">
                                                    <span class="material-symbols-outlined">tune</span>
                                                    <span>Set Limit</span>
                                                </button>
                                                <button class="card-action-btn" onclick="toggleCVV()">
                                                    <span class="material-symbols-outlined">visibility</span>
                                                    <span>Show CVV</span>
                                                </button>
                                                <button class="card-action-btn" onclick="openEditCardModal()">
                                                    <span class="material-symbols-outlined">edit</span>
                                                    <span>Edit</span>
                                                </button>
                                                <button class="card-action-btn" onclick="openDeleteModal()"
                                                    style="border-color:#fecaca; grid-column: 1 / -1;">
                                                    <span class="material-symbols-outlined"
                                                        style="color:#dc2626">delete</span>
                                                    <span style="color:#dc2626">Delete</span>
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- Recent Card Activity -->
                                    <div class="detail-card">
                                        <div class="detail-card-header">
                                            <h3>Recent Activity</h3>
                                        </div>
                                        <div class="detail-card-body" id="card-activity">
                                            <div style="text-align:center;padding:2rem;color:var(--slate-400);">
                                                <span class="material-symbols-outlined"
                                                    style="font-size:40px;opacity:0.4;display:block;margin-bottom:0.5rem;">receipt_long</span>
                                                <span style="font-size:0.875rem;">No recent activity for this
                                                    card.</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </main>
                </div>
            </div>

            <!-- New Card Modal -->
            <div id="new-card-modal" class="modal-overlay" style="display:none"
                onclick="if(event.target===this) closeNewCardModal()">
                <div class="modal-content" style="max-width: 440px; border-radius: 20px; padding: 2.5rem;">
                    <h2 class="modal-title" style="margin-bottom: 2rem; font-size: 1.35rem;">Create Virtual Card</h2>

                    <div class="modal-form-group">
                        <label style="color: #475569; font-weight: 600;">Card Number</label>
                        <input type="text" id="new-card-number" placeholder="0000 0000 0000 0000" maxlength="19"
                            oninput="this.value = this.value.replace(/\D/g, '').replace(/(\d{4})(?=\d)/g, '$1 ');" />
                    </div>

                    <div class="modal-form-group">
                        <label style="color: #475569; font-weight: 600;">Card Holder</label>
                        <input type="text" id="new-card-name" placeholder="e.g. Shopping Card" />
                    </div>

                    <div class="modal-form-group">
                        <label style="color: #475569; font-weight: 600;">Card Type</label>
                        <select id="new-card-type">
                            <option value="VISA">Visa</option>
                            <option value="MASTERCARD">Mastercard</option>
                        </select>
                    </div>

                    <div style="display: flex; gap: 1rem;">
                        <div class="modal-form-group" style="flex: 1;">
                            <label style="color: #475569; font-weight: 600;">Valid Thru</label>
                            <input type="text" id="new-card-expiry" placeholder="MM/YY" maxlength="5"
                                oninput="this.value = this.value.replace(/[^0-9\/]/g, '').replace(/^(\d{2})(\d{1,2})/, '$1/$2');" />
                        </div>
                        <div class="modal-form-group" style="flex: 1; position: relative;">
                            <label style="color: #475569; font-weight: 600;">CVV</label>
                            <div style="position: relative;">
                                <input type="password" id="new-card-cvv" placeholder="•••" maxlength="3"
                                    oninput="this.value = this.value.replace(/\D/g, '');"
                                    style="padding-right: 2.5rem; width: 100%;" />
                                <span class="material-symbols-outlined"
                                    style="position: absolute; right: 0.75rem; top: 50%; transform: translateY(-50%); cursor: pointer; color: #94a3b8; font-size: 20px; user-select: none;"
                                    onclick="var input = document.getElementById('new-card-cvv'); var type = input.getAttribute('type') === 'password' ? 'text' : 'password'; input.setAttribute('type', type); this.textContent = type === 'password' ? 'visibility_off' : 'visibility';">
                                    visibility_off
                                </span>
                            </div>
                        </div>
                    </div>

                    <div class="modal-form-group" style="margin-bottom: 2rem;">
                        <label style="color: #475569; font-weight: 600;">Card Color</label>
                        <div class="color-picker" style="margin-top: 0.75rem;">
                            <div class="color-option selected" style="background:#4f46e5" data-color="card-primary"
                                onclick="selectColor(this)"></div>
                            <div class="color-option" style="background:#1e293b" data-color="card-dark"
                                onclick="selectColor(this)"></div>
                            <div class="color-option" style="background:#059669" data-color="card-emerald"
                                onclick="selectColor(this)"></div>
                            <div class="color-option" style="background:#e11d48" data-color="card-rose"
                                onclick="selectColor(this)"></div>
                        </div>
                    </div>

                    <div class="modal-btns" style="margin-top: 2rem;">
                        <button class="btn-cancel" onclick="closeNewCardModal()"
                            style="background: #f8fafc; border: 1px solid #e2e8f0; color: #334155; height: 48px; border-radius: 12px; font-weight: 600;">Cancel</button>
                        <button class="btn-create" onclick="createNewCard()"
                            style="background: #3b82f6; box-shadow: none; height: 48px; border-radius: 12px; font-weight: 700;">Create
                            Card</button>
                    </div>
                </div>
            </div>

            <!-- Edit Card Modal -->
            <div id="edit-card-modal" class="modal-overlay" style="display:none"
                onclick="if(event.target===this) closeEditCardModal()">
                <div class="modal-content" style="max-width: 440px; border-radius: 20px; padding: 2.5rem;">
                    <h2 class="modal-title" style="margin-bottom: 2rem; font-size: 1.35rem;">Edit Virtual Card</h2>

                    <div class="modal-form-group">
                        <label style="color: #475569; font-weight: 600;">Card Number</label>
                        <input type="text" id="edit-card-number" placeholder="0000 0000 0000 0000" maxlength="19"
                            oninput="this.value = this.value.replace(/\D/g, '').replace(/(\d{4})(?=\d)/g, '$1 ');" />
                    </div>

                    <div class="modal-form-group">
                        <label style="color: #475569; font-weight: 600;">Card Holder</label>
                        <input type="text" id="edit-card-name" placeholder="e.g. Shopping Card" />
                    </div>

                    <div class="modal-form-group">
                        <label style="color: #475569; font-weight: 600;">Card Type</label>
                        <select id="edit-card-type">
                            <option value="VISA">Visa</option>
                            <option value="MASTERCARD">Mastercard</option>
                        </select>
                    </div>

                    <div style="display: flex; gap: 1rem;">
                        <div class="modal-form-group" style="flex: 1;">
                            <label style="color: #475569; font-weight: 600;">Valid Thru</label>
                            <input type="text" id="edit-card-expiry" placeholder="MM/YY" maxlength="5"
                                oninput="this.value = this.value.replace(/[^0-9\/]/g, '').replace(/^(\d{2})(\d{1,2})/, '$1/$2');" />
                        </div>
                        <div class="modal-form-group" style="flex: 1; position: relative;">
                            <label style="color: #475569; font-weight: 600;">CVV</label>
                            <div style="position: relative;">
                                <input type="password" id="edit-card-cvv" placeholder="•••" maxlength="3"
                                    oninput="this.value = this.value.replace(/\D/g, '');"
                                    style="padding-right: 2.5rem; width: 100%;" />
                                <span class="material-symbols-outlined"
                                    style="position: absolute; right: 0.75rem; top: 50%; transform: translateY(-50%); cursor: pointer; color: #94a3b8; font-size: 20px; user-select: none;"
                                    onclick="var input = document.getElementById('edit-card-cvv'); var type = input.getAttribute('type') === 'password' ? 'text' : 'password'; input.setAttribute('type', type); this.textContent = type === 'password' ? 'visibility_off' : 'visibility';">
                                    visibility_off
                                </span>
                            </div>
                        </div>
                    </div>

                    <div class="modal-form-group" style="margin-bottom: 2rem;">
                        <label style="color: #475569; font-weight: 600;">Card Color</label>
                        <div class="color-picker" style="margin-top: 0.75rem;" id="edit-color-picker">
                            <div class="color-option" style="background:#4f46e5" data-color="card-primary"
                                onclick="selectEditColor(this)"></div>
                            <div class="color-option" style="background:#1e293b" data-color="card-dark"
                                onclick="selectEditColor(this)"></div>
                            <div class="color-option" style="background:#059669" data-color="card-emerald"
                                onclick="selectEditColor(this)"></div>
                            <div class="color-option" style="background:#e11d48" data-color="card-rose"
                                onclick="selectEditColor(this)"></div>
                        </div>
                    </div>

                    <div class="modal-btns" style="margin-top: 2rem;">
                        <button class="btn-cancel" onclick="closeEditCardModal()"
                            style="background: #f8fafc; border: 1px solid #e2e8f0; color: #334155; height: 48px; border-radius: 12px; font-weight: 600;">Cancel</button>
                        <button class="btn-create" onclick="saveEditedCard()"
                            style="background: #3b82f6; box-shadow: none; height: 48px; border-radius: 12px; font-weight: 700;">Save
                            Changes</button>
                    </div>
                </div>
            </div>

            <!-- Delete Confirmation Modal -->
            <div id="delete-confirm-modal" class="modal-overlay" style="display:none"
                onclick="if(event.target===this) closeDeleteModal()">
                <div class="modal-content"
                    style="max-width: 400px; border-radius: 20px; padding: 2.5rem; text-align: center;">
                    <div
                        style="width: 64px; height: 64px; border-radius: 50%; background: #fee2e2; display: flex; align-items: center; justify-content: center; margin: 0 auto 1.5rem;">
                        <span class="material-symbols-outlined" style="font-size: 32px; color: #ef4444;">warning</span>
                    </div>
                    <h2 class="modal-title" style="margin-bottom: 1rem; font-size: 1.35rem;">Delete Virtual Card</h2>
                    <p style="color: var(--slate-500); margin-bottom: 2rem; line-height: 1.5;">Are you sure you want to
                        delete this virtual card? This action cannot be undone.</p>
                    <div class="modal-btns" style="margin-top: 0;">
                        <button class="btn-cancel" onclick="closeDeleteModal()"
                            style="background: #f8fafc; border: 1px solid #e2e8f0; color: #334155; height: 48px; border-radius: 12px; font-weight: 600;">Cancel</button>
                        <button class="btn-create" onclick="confirmDeleteCard()"
                            style="background: #ef4444; box-shadow: none; height: 48px; border-radius: 12px; font-weight: 700;">Delete
                            Card</button>
                    </div>
                </div>
            </div>

            <!-- Set Limit Modal -->
            <div class="qa-modal-overlay limit-overlay" id="set-limit-modal"
                onclick="if(event.target===this) closeLimitModal()">
                <div class="limit-modal" style="margin: auto; margin-top: 10vh;">
                    <!-- Header -->
                    <div class="limit-header">
                        <button class="limit-close-btn" onclick="closeLimitModal()">
                            <span class="material-symbols-outlined">close</span>
                        </button>
                        <div class="limit-icon-wrap">
                            <div class="limit-icon">
                                <span class="material-symbols-outlined">tune</span>
                            </div>
                        </div>
                        <h2 class="limit-title">Set Daily Limit</h2>
                        <p class="limit-subtitle">Control your daily card spending<br>with a personalized limit</p>
                    </div>

                    <!-- Budget Display -->
                    <div class="limit-budget-display">
                        <div class="limit-budget-label">DAILY LIMIT</div>
                        <div class="limit-budget-amount" id="card-limit-display">RM 5,000.00</div>
                        <div class="limit-budget-range">
                            <span class="limit-range-min">RM 100</span>
                            <div class="limit-range-track">
                                <div class="limit-range-fill" id="card-limit-fill" style="width: 50%;"></div>
                                <div class="limit-range-marks">
                                    <span></span><span></span><span></span><span></span><span></span>
                                </div>
                            </div>
                            <span class="limit-range-max">RM 10,000+</span>
                        </div>
                    </div>

                    <!-- Custom Slider -->
                    <div class="limit-slider-container">
                        <input type="range" id="card-limit-slider" class="limit-slider" min="100" max="10000" step="100"
                            value="5000" oninput="onCardLimitSliderChange(this.value)" />
                    </div>

                    <!-- Quick Presets -->
                    <div class="limit-presets">
                        <button class="limit-preset" onclick="setCardLimitPreset(500)">RM 500</button>
                        <button class="limit-preset" onclick="setCardLimitPreset(1000)">RM 1,000</button>
                        <button class="limit-preset" onclick="setCardLimitPreset(2500)">RM 2,500</button>
                        <button class="limit-preset" onclick="setCardLimitPreset(5000)">RM 5,000</button>
                    </div>

                    <!-- Save Button -->
                    <button class="limit-save-btn" id="save-card-limit-btn" onclick="saveCardLimit()">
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
                    display: none;
                    position: fixed;
                    inset: 0;
                    z-index: 9999;
                    align-items: center;
                    justify-content: center;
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
                    overflow: hidden;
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
                    width: 50%;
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

                .limit-preset:hover,
                .limit-preset.active {
                    border-color: #3b82f6;
                    color: #3b82f6;
                    background: #eff6ff;
                    transform: translateY(-2px);
                }

                .limit-preset.active {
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

                .limit-save-btn:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 8px 24px rgba(59, 130, 246, 0.45);
                    background-position: 100% 0;
                }

                .limit-btn-icon {
                    display: flex;
                    align-items: center;
                }
            </style>

            <script src="${pageContext.request.contextPath}/js/api.js?v=2"></script>
            <script src="${pageContext.request.contextPath}/js/app.js"></script>
            <script>
                const contextPath = '${pageContext.request.contextPath}';
                let cards = [];
                let selectedCardIndex = 0;
                let selectedColor = 'card-primary';
                let selectedEditColor = 'card-primary';
                let showingCVV = false;

                if (requireAuth(contextPath)) {
                    initSidebar();
                    initCards();
                }

                async function initCards() {
                    try {
                        const apiCards = await API.getCards();
                        cards = apiCards.map(c => ({
                            id: c.virtualCardID,
                            name: c.cardHolder,
                            type: c.cardType,
                            number: c.cardNumber,
                            cvv: c.cvv,
                            expiry: c.expiryDate,
                            colorClass: c.colorClass,
                            dailyLimit: c.dailyLimit,
                            isFrozen: c.isFrozen,
                            createdAt: c.createdAt
                        }));
                        renderCards();
                    } catch (e) {
                        console.error('Failed to load cards via API', e);
                    }
                }

                function saveCards() { /* API implementation does not need synchronous local storage passing */ }
                function formatCardNumber(num) { return num.replace(/(.{4})/g, '$1 ').trim(); }
                function maskCardNumber(num) {
                    const cleanNum = num.replace(/\D/g, '');
                    if (cleanNum.length < 16) return cleanNum;
                    return cleanNum.slice(0, 4) + ' •••• •••• ' + cleanNum.slice(-4);
                }

                // Generate random barcode bars
                function generateBarcode() {
                    let bars = '';
                    for (let i = 0; i < 40; i++) {
                        const h = 14 + Math.floor(Math.random() * 14);
                        const w = Math.random() > 0.4 ? 2 : 1;
                        bars += '<span style="height:' + h + 'px;width:' + w + 'px"></span>';
                    }
                    return bars;
                }

                function renderCards() {
                    const container = document.getElementById('cards-container');
                    let html = '';

                    if (cards.length === 0) {
                        html = `
                            <div class="add-card-placeholder" onclick="openNewCardModal()" style="grid-column: 1 / -1; min-height: 250px; display: flex; flex-direction: column; justify-content: center; align-items: center; background: rgba(255, 255, 255, 0.5); border: 2px dashed rgba(15, 23, 42, 0.2);">
                                <div class="add-icon" style="margin-bottom: 1rem; width: 64px; height: 64px; background: white; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1);"><span class="material-symbols-outlined" style="font-size:36px; color: var(--primary-600);">add</span></div>
                                <h3 style="font-size: 1.25rem; font-weight: 700; color: var(--slate-900); margin-bottom: 0.5rem;">No Virtual Cards Found</h3>
                                <p style="color: var(--slate-500); font-size: 0.875rem; text-align: center; max-width: 300px;">Create a new virtual card to start making online payments and managing your funds securely.</p>
                            </div>
                        `;
                    } else {
                        cards.forEach((card, i) => {
                            const isSelected = i === selectedCardIndex;
                            const contactlessSVG = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M8.5 16.5a5 5 0 017-7"/><path d="M5 19.5a10 10 0 0114-14"/><path d="M12 19.5a1.5 1.5 0 100-3 1.5 1.5 0 000 3z" fill="currentColor"/></svg>';

                            html += '<div>';
                            html += '<div class="card-3d-scene' + (isSelected ? ' selected' : '') + '" data-index="' + i + '" onclick="handleCardClick(event, ' + i + ')">';
                            html += '<div class="card-3d-inner">';

                            // ===== FRONT =====
                            html += '<div class="card-front ' + card.colorClass + '">';
                            html += '<div class="card-glow-bottom"></div>';
                            html += '<span class="card-status-badge ' + (card.isFrozen ? 'card-status-frozen' : 'card-status-active') + '">' + (card.isFrozen ? 'Frozen' : 'Active') + '</span>';
                            html += '<div class="card-top">';
                            html += '<div style="display:flex;align-items:center;gap:0.75rem">';
                            html += '<div class="card-chip-3d"><div class="chip-line-v"></div></div>';
                            html += '<div class="card-contactless">' + contactlessSVG + '</div>';
                            html += '</div>';
                            html += '<div class="card-type-logo">' + card.type + '</div>';
                            html += '</div>';
                            html += '<div class="card-number">' + maskCardNumber(card.number) + '</div>';
                            html += '<div class="card-bottom">';
                            html += '<div><div class="card-holder-label">Card Holder</div><div class="card-holder-name">' + card.name.toUpperCase() + '</div></div>';
                            html += '<div class="card-expiry"><div class="card-holder-label">Valid Thru</div><div class="card-expiry-value">' + card.expiry + '</div></div>';
                            html += '</div>';
                            html += '</div>';

                            // ===== BACK =====
                            html += '<div class="card-back">';
                            html += '<div class="magnetic-strip"></div>';
                            html += '<div class="card-back-content">';
                            html += '<div class="signature-strip">';
                            html += '<div class="signature-strip-label">Authorized<br>Signature</div>';
                            html += '<div class="signature-box"><span class="cvv-display">' + card.cvv + '</span></div>';
                            html += '</div>';
                            html += '<div class="card-back-barcode">' + generateBarcode() + '</div>';
                            html += '<div class="card-back-info">';
                            html += '<span class="card-back-bank">NEXUS DIGITAL BANK • Virtual Card</span>';
                            html += '<span class="card-back-logo">' + card.type + '</span>';
                            html += '</div>';
                            html += '</div>';
                            html += '</div>';

                            html += '</div>'; // inner
                            html += '</div>'; // scene
                            html += '<div class="flip-hint">Click to flip • Hover to tilt</div>';
                            html += '</div>'; // wrapper
                        });

                        if (cards.length < 3) {
                            html += '<div class="add-card-placeholder" onclick="openNewCardModal()"><div class="add-icon"><span class="material-symbols-outlined" style="font-size:28px">add</span></div><span>Add New Card</span></div>';
                        }
                    }

                    container.innerHTML = html;

                    // Attach 3D tilt listeners ONLY if there are cards
                    if (cards.length > 0) {
                        document.querySelectorAll('.card-3d-scene').forEach(scene => {
                            const inner = scene.querySelector('.card-3d-inner');

                            scene.addEventListener('mousemove', (e) => {
                                if (scene.classList.contains('flipped')) return;
                                const rect = scene.getBoundingClientRect();
                                const x = e.clientX - rect.left;
                                const y = e.clientY - rect.top;
                                const centerX = rect.width / 2;
                                const centerY = rect.height / 2;

                                // High-intensity 4D tilt effect
                                const rotateX = ((y - centerY) / centerY) * -16;
                                const rotateY = ((x - centerX) / centerX) * 16;
                                inner.classList.add('tilting');
                                inner.style.transform = 'rotateX(' + rotateX + 'deg) rotateY(' + rotateY + 'deg) scale3d(1.04, 1.04, 1.04)';

                                // Dynamic glare positioning
                                const glareX = (x / rect.width) * 100;
                                const glareY = (y / rect.height) * 100;
                                scene.style.setProperty('--glare-x', glareX + '%');
                                scene.style.setProperty('--glare-y', glareY + '%');
                            });

                            scene.addEventListener('mouseleave', () => {
                                inner.classList.remove('tilting');
                                inner.style.transform = '';
                                scene.style.setProperty('--glare-x', '50%');
                                scene.style.setProperty('--glare-y', '50%');

                                // Show flip hint briefly
                                const hint = scene.parentElement.querySelector('.flip-hint');
                                if (hint) { hint.classList.remove('visible'); }
                            });

                            scene.addEventListener('mouseenter', () => {
                                const hint = scene.parentElement.querySelector('.flip-hint');
                                if (hint) { hint.classList.add('visible'); }
                            });
                        });
                    }

                    updateCardDetails();
                }

                function handleCardClick(event, index) {
                    const scene = event.currentTarget;
                    // If clicking the already-selected card, flip it
                    if (index === selectedCardIndex) {
                        scene.classList.toggle('flipped');
                        // Reset tilt when flipping
                        const inner = scene.querySelector('.card-3d-inner');
                        inner.classList.remove('tilting');
                        inner.style.transform = '';
                    } else {
                        // Select a different card (un-flip all first)
                        document.querySelectorAll('.card-3d-scene').forEach(s => s.classList.remove('flipped'));
                        selectedCardIndex = index;
                        showingCVV = false;
                        renderCards();
                    }
                }

                function selectCard(index) {
                    selectedCardIndex = index;
                    showingCVV = false;
                    renderCards();
                }

                function updateCardDetails() {
                    const section = document.getElementById('card-details-section');
                    const activitySection = document.getElementById('card-activity');

                    if (cards.length === 0) {
                        section.style.display = 'none';
                        activitySection.innerHTML = '<div style="text-align:center;padding:3rem 1rem;color:var(--slate-400);"><span class="material-symbols-outlined" style="font-size:48px;opacity:0.3;display:block;margin-bottom:1rem;">credit_card_off</span><h4 style="font-size:1rem;font-weight:600;color:var(--slate-700);margin-bottom:0.5rem;">No Card Selected</h4><p style="font-size:0.875rem;">Create a virtual card to view its details and recent activity.</p></div>';
                        return;
                    }

                    section.style.display = 'block';
                    const card = cards[selectedCardIndex];
                    document.getElementById('detail-number').textContent = formatCardNumber(card.number);
                    document.getElementById('detail-holder').textContent = card.name.toUpperCase();
                    document.getElementById('detail-expiry').textContent = card.expiry;
                    document.getElementById('detail-cvv').textContent = showingCVV ? card.cvv : '•••';
                    document.getElementById('detail-status').textContent = card.isFrozen ? 'Frozen' : 'Active';
                    document.getElementById('detail-status').style.color = card.isFrozen ? '#dc2626' : '#16a34a';
                    document.getElementById('detail-limit').textContent = formatCurrency(card.dailyLimit);
                    document.getElementById('freeze-icon').textContent = card.isFrozen ? 'play_arrow' : 'ac_unit';
                    document.getElementById('freeze-label').textContent = card.isFrozen ? 'Unfreeze' : 'Freeze';
                    loadCardActivity();
                }

                async function loadCardActivity() {
                    const container = document.getElementById('card-activity');
                    try {
                        const transactions = await API.getTransactions();
                        const recent = transactions.slice(0, 5);
                        if (recent.length === 0) {
                            container.innerHTML = '<div style="text-align:center;padding:2rem;color:var(--slate-400);"><span class="material-symbols-outlined" style="font-size:40px;opacity:0.4;display:block;margin-bottom:0.5rem;">receipt_long</span><span style="font-size:0.875rem;">No recent activity.</span></div>';
                            return;
                        }
                        container.innerHTML = recent.map(tx => {
                            const icon = getTxIcon(tx.type);
                            const isPositive = tx.type === 'TopUp' || tx.type === 'Received';
                            return '<div class="card-tx-row"><div class="card-tx-left"><div class="card-tx-icon" style="background:' + icon.bg + ';color:' + icon.color + '"><span class="material-symbols-outlined" style="font-size:18px">' + icon.icon + '</span></div><div><div class="card-tx-name">' + (tx.otherParty || tx.type) + '</div><div class="card-tx-date">' + formatDate(tx.timestamp) + '</div></div></div><div class="card-tx-amount" style="color:' + (isPositive ? '#16a34a' : 'var(--slate-900)') + '">' + (isPositive ? '+' : '-') + formatCurrency(tx.amount) + '</div></div>';
                        }).join('');
                    } catch (e) {
                        container.innerHTML = '<div style="text-align:center;padding:2rem;color:var(--slate-400);font-size:0.875rem;">Could not load activity.</div>';
                    }
                }

                // Modal
                function openNewCardModal() {
                    try {
                        if (cards.length >= 3) {
                            API.showNotification('Maximum limit of 3 virtual cards reached.', 'warning');
                            return;
                        }
                        const modal = document.getElementById('new-card-modal');
                        if (!modal) {
                            API.showNotification('Error: new-card-modal element not found', 'error');
                            return;
                        }
                        modal.style.display = 'flex';
                        modal.style.zIndex = '999999';
                        modal.style.opacity = '1';
                    } catch (e) {
                        API.showNotification('Error opening modal: ' + e.message, 'error');
                    }
                }
                function closeNewCardModal() { document.getElementById('new-card-modal').style.display = 'none'; }
                function selectColor(el) {
                    document.querySelectorAll('#new-card-modal .color-option').forEach(c => c.classList.remove('selected'));
                    el.classList.add('selected');
                    selectedColor = el.dataset.color;
                }

                function openEditCardModal() {
                    try {
                        if (cards.length === 0) return;
                        const card = cards[selectedCardIndex];
                        document.getElementById('edit-card-number').value = formatCardNumber(card.number);
                        document.getElementById('edit-card-name').value = card.name;
                        document.getElementById('edit-card-type').value = card.type;
                        document.getElementById('edit-card-expiry').value = card.expiry;
                        document.getElementById('edit-card-cvv').value = card.cvv;

                        const modal = document.getElementById('edit-card-modal');
                        if (!modal) {
                            API.showNotification('Error: edit-card-modal element not found', 'error');
                            return;
                        }
                        modal.style.display = 'flex';
                        modal.style.zIndex = '999999';
                        modal.style.opacity = '1';

                        document.querySelectorAll('#edit-color-picker .color-option').forEach(c => {
                            c.classList.remove('selected');
                            if (c.dataset.color === card.colorClass) {
                                c.classList.add('selected');
                                selectedEditColor = card.colorClass;
                            }
                        });
                    } catch (e) {
                        API.showNotification('Error opening edit modal: ' + e.message, 'error');
                    }
                }
                function closeEditCardModal() { document.getElementById('edit-card-modal').style.display = 'none'; }
                function selectEditColor(el) {
                    document.querySelectorAll('#edit-color-picker .color-option').forEach(c => c.classList.remove('selected'));
                    el.classList.add('selected');
                    selectedEditColor = el.dataset.color;
                }
                async function saveEditedCard() {
                    const numberRaw = document.getElementById('edit-card-number').value.replace(/\D/g, '');
                    const name = document.getElementById('edit-card-name').value.trim();
                    const type = document.getElementById('edit-card-type').value;
                    const expiry = document.getElementById('edit-card-expiry').value.trim();
                    const cvv = document.getElementById('edit-card-cvv').value.trim();

                    if (numberRaw.length !== 16) { API.showNotification('Please enter a valid 16-digit card number.', 'warning'); return; }
                    if (!name) { API.showNotification('Please enter the card holder name.', 'warning'); return; }
                    if (!expiry.match(/^(0[1-9]|1[0-2])\/?([0-9]{2})$/)) { API.showNotification('Please enter a valid expiry date (MM/YY).', 'warning'); return; }
                    if (cvv.length < 3) { API.showNotification('Please enter a valid CVV.', 'warning'); return; }

                    const card = cards[selectedCardIndex];
                    API.setLoading(document.querySelector('#edit-card-modal .btn-create'), true);
                    try {
                        await API.editCard(card.id, {
                            cardNumber: numberRaw,
                            cardHolder: name,
                            cardType: type,
                            expiryDate: expiry,
                            cvv: cvv,
                            colorClass: selectedEditColor
                        });
                        await initCards();
                        closeEditCardModal();
                        API.showNotification('Virtual card updated successfully!', 'success');
                    } catch (e) {
                        API.showNotification(e.message || 'Failed to edit card', 'error');
                    } finally {
                        API.setLoading(document.querySelector('#edit-card-modal .btn-create'), false, 'Save Changes');
                    }
                }

                async function createNewCard() {
                    const numberRaw = document.getElementById('new-card-number').value.replace(/\D/g, '');
                    const name = document.getElementById('new-card-name').value.trim();
                    const type = document.getElementById('new-card-type').value;
                    const expiry = document.getElementById('new-card-expiry').value.trim();
                    const cvv = document.getElementById('new-card-cvv').value.trim();

                    if (numberRaw.length !== 16) { API.showNotification('Please enter a valid 16-digit card number.', 'warning'); return; }
                    if (!name) { API.showNotification('Please enter the card holder name.', 'warning'); return; }
                    if (!expiry.match(/^(0[1-9]|1[0-2])\/?([0-9]{2})$/)) { API.showNotification('Please enter a valid expiry date (MM/YY).', 'warning'); return; }
                    if (cvv.length < 3) { API.showNotification('Please enter a valid CVV.', 'warning'); return; }

                    if (cards.length >= 3) { API.showNotification('Maximum limit of 3 virtual cards reached.', 'warning'); return; }

                    API.setLoading(document.querySelector('#new-card-modal .btn-create'), true);
                    try {
                        await API.createCard({
                            cardNumber: numberRaw,
                            cardHolder: name,
                            cardType: type,
                            expiryDate: expiry,
                            cvv: cvv,
                            colorClass: selectedColor
                        });
                        await initCards();
                        selectedCardIndex = cards.length - 1;
                        closeNewCardModal();

                        document.getElementById('new-card-number').value = '';
                        document.getElementById('new-card-name').value = '';
                        document.getElementById('new-card-expiry').value = '';
                        document.getElementById('new-card-cvv').value = '';
                        API.showNotification('Virtual card created successfully!', 'success');
                    } catch (e) {
                        API.showNotification(e.message || 'Failed to create card', 'error');
                    } finally {
                        API.setLoading(document.querySelector('#new-card-modal .btn-create'), false, 'Create Card');
                    }
                }

                // Card Actions
                async function toggleCardFreeze() {
                    const card = cards[selectedCardIndex];
                    try {
                        const newStatus = !card.isFrozen;
                        await API.toggleCardFreeze(card.id);
                        await initCards();

                        const msg = newStatus ? 'Card frozen successfully.' : 'Card unfrozen successfully.';
                        API.showNotification(msg, 'success');
                    } catch (e) {
                        API.showNotification(e.message || 'Failed to freeze/unfreeze card', 'error');
                    }
                }
                function closeLimitModal() {
                    document.getElementById('set-limit-modal').style.display = 'none';
                }

                function setCardLimit() {
                    const card = cards[selectedCardIndex];
                    const currentLimit = card.dailyLimit || 5000;

                    document.getElementById('card-limit-slider').value = currentLimit;
                    onCardLimitSliderChange(currentLimit);

                    document.getElementById('set-limit-modal').style.display = 'flex';
                }

                function onCardLimitSliderChange(value) {
                    const amountDisplay = document.getElementById('card-limit-display');
                    const fillBar = document.getElementById('card-limit-fill');

                    amountDisplay.textContent = API.formatCurrency(value);

                    const min = 100;
                    const max = 10000;
                    const percentage = ((value - min) / (max - min)) * 100;
                    fillBar.style.width = percentage + '%';

                    // Update preset styles
                    document.querySelectorAll('.limit-preset').forEach(btn => {
                        const btnVal = parseInt(btn.textContent.replace(/\D/g, ''));
                        if (btnVal == value) {
                            btn.classList.add('active');
                        } else {
                            btn.classList.remove('active');
                        }
                    });
                }

                function setCardLimitPreset(value) {
                    document.getElementById('card-limit-slider').value = value;
                    onCardLimitSliderChange(value);
                }

                async function saveCardLimit() {
                    const card = cards[selectedCardIndex];
                    const limit = document.getElementById('card-limit-slider').value;

                    API.setLoading(document.querySelector('#set-limit-modal .limit-save-btn'), true);
                    try {
                        await API.updateCardLimit(card.id, parseFloat(limit));
                        await initCards();
                        closeLimitModal();
                        API.showNotification('Card limit updated successfully.', 'success');
                    } catch (e) {
                        API.showNotification(e.message || 'Failed to update limit', 'error');
                    } finally {
                        API.setLoading(document.querySelector('#set-limit-modal .limit-save-btn'), false, '<span class="limit-btn-icon"><span class="material-symbols-outlined">check_circle</span></span><span class="limit-btn-text">Save Limit</span>');
                    }
                }
                function toggleCVV() { showingCVV = !showingCVV; updateCardDetails(); }
                function openDeleteModal() {
                    try {
                        if (cards.length <= 1) {
                            API.showNotification('You must have at least one card.', 'warning');
                            return;
                        }
                        const modal = document.getElementById('delete-confirm-modal');
                        if (!modal) {
                            API.showNotification('Error: delete-confirm-modal element not found', 'error');
                            return;
                        }
                        modal.style.display = 'flex';
                        modal.style.zIndex = '999999';
                        modal.style.opacity = '1';
                    } catch (e) {
                        API.showNotification('Error opening delete modal: ' + e.message, 'error');
                    }
                }
                function closeDeleteModal() { document.getElementById('delete-confirm-modal').style.display = 'none'; }

                async function confirmDeleteCard() {
                    const btn = document.querySelector('#delete-confirm-modal .btn-create');
                    API.setLoading(btn, true);
                    try {
                        await API.deleteCard(cards[selectedCardIndex].id);
                        selectedCardIndex = 0;
                        await initCards();
                        closeDeleteModal();
                        API.showNotification('Card deleted successfully.', 'success');
                    } catch (e) {
                        API.showNotification(e.message || 'Failed to delete card', 'error');
                    } finally {
                        API.setLoading(btn, false, 'Delete Card');
                    }
                }
            </script>
        </body>

        </html>