<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% request.setAttribute("currentPage", "support" ); request.setAttribute("pageTitle", "Support Chat" ); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Support Chat - Nexus Admin</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
            <style>
                .main-scroll {
                    padding: 0 !important;
                    overflow: hidden;
                    display: flex;
                    flex-direction: column
                }

                .support-layout {
                    display: flex;
                    height: 100%;
                    width: 100%;
                    overflow: hidden
                }

                /* ─── Left: Conversations Panel ─── */
                .conv-panel {
                    width: 360px;
                    border-right: 1px solid var(--slate-100);
                    display: flex;
                    flex-direction: column;
                    background: white
                }

                .conv-header {
                    padding: 1.125rem 1.25rem;
                    border-bottom: 1px solid var(--slate-100)
                }

                .conv-header h2 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1rem;
                    font-weight: 700;
                    color: var(--slate-900);
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                    margin-bottom: 0.125rem
                }

                .conv-header p {
                    font-size: 0.75rem;
                    color: var(--slate-500)
                }

                .conv-count {
                    background: linear-gradient(135deg, #4f46e5, #6366f1);
                    color: white;
                    font-size: 0.625rem;
                    font-weight: 700;
                    padding: 2px 7px;
                    border-radius: 999px;
                    min-width: 20px;
                    text-align: center
                }

                .conv-search {
                    padding: 0.625rem 1.25rem;
                    border-bottom: 1px solid var(--slate-100)
                }

                .conv-search-box {
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                    background: var(--slate-50);
                    border: 1px solid var(--slate-200);
                    border-radius: 10px;
                    padding: 0.4375rem 0.75rem;
                    transition: all 0.2s
                }

                .conv-search-box:focus-within {
                    border-color: #6366f1;
                    background: white
                }

                .conv-search-box input {
                    flex: 1;
                    border: none;
                    background: transparent;
                    outline: none;
                    font-size: 0.8125rem;
                    color: var(--slate-900);
                    font-family: inherit
                }

                .conv-search-box .material-symbols-outlined {
                    font-size: 16px;
                    color: var(--slate-400)
                }

                .conv-list {
                    flex: 1;
                    overflow-y: auto
                }

                .conv-list::-webkit-scrollbar {
                    width: 3px
                }

                .conv-list::-webkit-scrollbar-thumb {
                    background: var(--slate-200);
                    border-radius: 3px
                }

                .conv-item {
                    display: flex;
                    align-items: center;
                    gap: 0.75rem;
                    padding: 0.75rem 1.25rem;
                    cursor: pointer;
                    transition: all 0.2s;
                    border-left: 3px solid transparent
                }

                .conv-item:hover {
                    background: var(--slate-50)
                }

                .conv-item.active {
                    background: #eef2ff;
                    border-left-color: #4f46e5
                }

                .conv-item+.conv-item {
                    border-top: 1px solid var(--slate-50)
                }

                .conv-av {
                    width: 40px;
                    height: 40px;
                    border-radius: 12px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-weight: 700;
                    font-size: 0.8125rem;
                    color: white;
                    flex-shrink: 0;
                    position: relative
                }

                .conv-av-online::after {
                    content: '';
                    position: absolute;
                    bottom: -1px;
                    right: -1px;
                    width: 11px;
                    height: 11px;
                    border-radius: 50%;
                    background: #10b981;
                    border: 2px solid white
                }

                .conv-info {
                    flex: 1;
                    min-width: 0
                }

                .conv-name {
                    font-weight: 700;
                    font-size: 0.8125rem;
                    color: var(--slate-900);
                    margin-bottom: 0.0625rem
                }

                .conv-preview {
                    font-size: 0.6875rem;
                    color: var(--slate-500);
                    overflow: hidden;
                    text-overflow: ellipsis;
                    white-space: nowrap
                }

                .conv-meta {
                    text-align: right;
                    flex-shrink: 0
                }

                .conv-time {
                    font-size: 0.625rem;
                    color: var(--slate-400);
                    margin-bottom: 0.1875rem
                }

                .conv-badge {
                    background: linear-gradient(135deg, #4f46e5, #6366f1);
                    color: white;
                    font-size: 0.5625rem;
                    font-weight: 700;
                    padding: 1px 5px;
                    border-radius: 999px;
                    display: inline-block
                }

                /* ─── Right: Chat Area ─── */
                .chat-area {
                    flex: 1;
                    display: flex;
                    flex-direction: column;
                    position: relative;
                    overflow: hidden;
                    background: linear-gradient(165deg, #f8fafc 0%, #eef2ff 40%, #e0e7ff 70%, #f0f9ff 100%)
                }

                .chat-area .bg-orb {
                    position: absolute;
                    border-radius: 50%;
                    pointer-events: none;
                    z-index: 0;
                    filter: blur(80px);
                    opacity: 0.4
                }

                .chat-area .bg-orb-1 {
                    width: 380px;
                    height: 380px;
                    top: -100px;
                    right: -60px;
                    background: radial-gradient(circle, rgba(99, 102, 241, 0.1), transparent 70%);
                    animation: oFloat1 20s ease-in-out infinite
                }

                .chat-area .bg-orb-2 {
                    width: 300px;
                    height: 300px;
                    bottom: -50px;
                    left: -80px;
                    background: radial-gradient(circle, rgba(37, 99, 235, 0.08), transparent 70%);
                    animation: oFloat2 25s ease-in-out infinite
                }

                @keyframes oFloat1 {

                    0%,
                    100% {
                        transform: translate(0, 0)
                    }

                    50% {
                        transform: translate(-25px, 35px)
                    }
                }

                @keyframes oFloat2 {

                    0%,
                    100% {
                        transform: translate(0, 0)
                    }

                    50% {
                        transform: translate(35px, -20px)
                    }
                }

                .chat-empty {
                    flex: 1;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    flex-direction: column;
                    gap: 0.625rem;
                    color: var(--slate-400);
                    z-index: 1
                }

                .chat-empty-icon {
                    width: 64px;
                    height: 64px;
                    border-radius: 18px;
                    background: var(--slate-100);
                    display: flex;
                    align-items: center;
                    justify-content: center
                }

                .chat-empty-icon span {
                    font-size: 32px;
                    color: var(--slate-300)
                }

                .chat-empty h3 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 1rem;
                    font-weight: 700;
                    color: var(--slate-500)
                }

                .chat-empty p {
                    font-size: 0.75rem;
                    color: var(--slate-400)
                }

                /* ─── Chat Header ─── */
                .chat-hdr {
                    padding: 0.875rem 1.5rem;
                    border-bottom: 1px solid rgba(226, 232, 240, 0.5);
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    background: rgba(255, 255, 255, 0.6);
                    backdrop-filter: blur(24px) saturate(200%);
                    z-index: 10;
                    position: relative
                }

                .chat-hdr-left {
                    display: flex;
                    align-items: center;
                    gap: 0.75rem
                }

                .chat-hdr-name {
                    font-family: 'Outfit', sans-serif;
                    font-weight: 700;
                    font-size: 0.9375rem;
                    color: var(--slate-900);
                    display: flex;
                    align-items: center;
                    gap: 0.375rem
                }

                .chat-hdr-sub {
                    font-size: 0.6875rem;
                    color: var(--slate-500)
                }

                .badge-active {
                    background: #dcfce7;
                    color: #15803d;
                    padding: 1.5px 7px;
                    border-radius: 5px;
                    font-size: 0.625rem;
                    font-weight: 700
                }

                .badge-closed {
                    background: var(--slate-100);
                    color: var(--slate-500);
                    padding: 1.5px 7px;
                    border-radius: 5px;
                    font-size: 0.625rem;
                    font-weight: 700
                }

                .btn-mark-read {
                    display: flex;
                    align-items: center;
                    gap: 0.3125rem;
                    background: white;
                    border: 1.5px solid var(--slate-200);
                    border-radius: 10px;
                    padding: 0.4375rem 0.875rem;
                    font-size: 0.75rem;
                    font-weight: 600;
                    color: var(--slate-600);
                    cursor: pointer;
                    transition: all 0.2s;
                    font-family: inherit
                }

                .btn-mark-read:hover {
                    border-color: #10b981;
                    color: #059669;
                    background: #ecfdf5
                }

                .btn-mark-read .material-symbols-outlined {
                    font-size: 15px
                }

                /* ─── Chat Messages ─── */
                .chat-msgs {
                    flex: 1;
                    overflow-y: auto;
                    padding: 1.25rem 1.75rem;
                    display: flex;
                    flex-direction: column;
                    gap: 0.875rem;
                    position: relative;
                    z-index: 1
                }

                .chat-msgs::-webkit-scrollbar {
                    width: 3px
                }

                .chat-msgs::-webkit-scrollbar-thumb {
                    background: var(--slate-200);
                    border-radius: 3px
                }

                .msg-row {
                    display: flex;
                    gap: 0.75rem;
                    max-width: 78%;
                    animation: mIn 0.35s cubic-bezier(0.16, 1, 0.3, 1) forwards;
                    opacity: 0
                }

                @keyframes mIn {
                    from {
                        opacity: 0;
                        transform: translateY(12px)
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

                .msg-body {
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

                .msg-bbl {
                    padding: 0.75rem 1rem;
                    border-radius: 16px;
                    font-size: 0.875rem;
                    line-height: 1.65;
                    font-family: 'Inter', sans-serif
                }

                .msg-row:not(.user) .msg-bbl {
                    background: rgba(255, 255, 255, 0.78);
                    backdrop-filter: blur(12px);
                    color: var(--slate-700);
                    border: 1px solid rgba(255, 255, 255, 0.6);
                    border-bottom-left-radius: 5px;
                    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.03), 0 0 0 1px rgba(226, 232, 240, 0.3)
                }

                .msg-row.user .msg-bbl {
                    background: linear-gradient(135deg, #4f46e5 0%, #6366f1 40%, #818cf8 100%);
                    color: white;
                    border-bottom-right-radius: 5px;
                    box-shadow: 0 4px 16px rgba(79, 70, 229, 0.25)
                }

                .msg-agent-bbl {
                    border-color: rgba(16, 185, 129, 0.2) !important;
                    background: rgba(240, 253, 244, 0.8) !important
                }

                .msg-bbl p {
                    margin: 0 0 0.375rem
                }

                .msg-bbl p:last-child {
                    margin-bottom: 0
                }

                .msg-bbl ul,
                .msg-bbl ol {
                    margin: 0.25rem 0 0.375rem 1.125rem;
                    padding: 0
                }

                .msg-bbl li {
                    margin-bottom: 0.1875rem
                }

                .msg-bbl strong {
                    font-weight: 700
                }

                .msg-bbl code {
                    background: rgba(0, 0, 0, 0.06);
                    padding: 0.0625rem 0.3125rem;
                    border-radius: 4px;
                    font-family: var(--font-mono);
                    font-size: 0.8125em
                }

                /* ─── Chat Input ─── */
                .chat-input-area {
                    padding: 1rem 1.75rem 1.25rem;
                    background: rgba(255, 255, 255, 0.65);
                    backdrop-filter: blur(24px);
                    border-top: 1px solid rgba(226, 232, 240, 0.4);
                    z-index: 10;
                    position: relative
                }

                .agent-label {
                    display: flex;
                    align-items: center;
                    gap: 0.3125rem;
                    margin-bottom: 0.5rem;
                    font-size: 0.6875rem;
                    font-weight: 600;
                    color: #059669
                }

                .chat-input-row {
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

                .chat-input-row:focus-within {
                    border-color: #6366f1;
                    box-shadow: 0 0 0 4px rgba(99, 102, 241, 0.08), 0 4px 16px rgba(99, 102, 241, 0.06)
                }

                .chat-input-row input {
                    flex: 1;
                    border: none;
                    background: transparent;
                    outline: none;
                    font-size: 0.875rem;
                    color: var(--slate-900);
                    font-family: inherit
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
                    transform: scale(1.08)
                }

                @media(max-width:768px) {
                    .conv-panel {
                        width: 100%
                    }

                    .chat-area.is-empty {
                        display: none
                    }
                }
            </style>
        </head>

        <body>
            <div class="app-layout">
                <jsp:include page="/WEB-INF/includes/admin-sidebar.jsp" />
                <div class="main-content">
                    <jsp:include page="/WEB-INF/includes/header.jsp" />
                    <main class="main-scroll">
                        <div class="support-layout">
                            <!-- ─── Left ─── -->
                            <div class="conv-panel">
                                <div class="conv-header">
                                    <h2><span class="material-symbols-outlined"
                                            style="font-size:18px;color:#4f46e5">forum</span> Conversations <span
                                            class="conv-count" id="chat-count">0</span></h2>
                                    <p>Customer Nexus AI sessions</p>
                                </div>
                                <div class="conv-search">
                                    <div class="conv-search-box"><span
                                            class="material-symbols-outlined">search</span><input
                                            placeholder="Search customers..." oninput="filterList(this.value)" /></div>
                                </div>
                                <div class="conv-list" id="conv-list">
                                    <div style="padding:2.5rem;text-align:center;color:var(--slate-400)"><span
                                            class="material-symbols-outlined"
                                            style="font-size:32px;display:block;margin-bottom:0.375rem;color:var(--slate-300)">hourglass_empty</span><span
                                            style="font-size:0.8125rem">Loading...</span></div>
                                </div>
                            </div>
                            <!-- ─── Right ─── -->
                            <div class="chat-area is-empty" id="chat-area">
                                <div class="bg-orb bg-orb-1"></div>
                                <div class="bg-orb bg-orb-2"></div>
                                <div class="chat-empty">
                                    <div class="chat-empty-icon"><span class="material-symbols-outlined">forum</span>
                                    </div>
                                    <h3>Select a conversation</h3>
                                    <p>Choose a customer to view their chat</p>
                                </div>
                            </div>
                        </div>
                    </main>
                </div>
            </div>
            <script src="${pageContext.request.contextPath}/js/api.js?v=4"></script>
            <script src="https://cdn.jsdelivr.net/npm/marked/marked.min.js"></script>
            <script src="${pageContext.request.contextPath}/js/app.js?v=5"></script>
            <script>
                marked.setOptions({ breaks: true, gfm: true });
                let allChats = [], activeId = null, pollTimer = null, lastCnt = 0;
                const colors = ['#4f46e5', '#7c3aed', '#db2777', '#ea580c', '#0891b2', '#059669', '#d97706', '#6366f1'];
                function colFor(n) { let h = 0; for (let i = 0; i < (n || '').length; i++)h = n.charCodeAt(i) + ((h << 5) - h); return colors[Math.abs(h) % colors.length] }
                function nameOf(t) { return t.userName || 'Unknown' }

                async function initAdminChat() {
                    try {
                        const t = await API.getAllTickets();
                        allChats = t.filter(function (x) { return x.subject && x.subject.includes('AI Chat') && x.status !== 'Closed' });
                        document.getElementById('chat-count').textContent = allChats.length;
                        renderList(allChats);
                    } catch (e) { console.error(e); document.getElementById('conv-list').innerHTML = '<div style="padding:2rem;text-align:center;color:var(--slate-400)">Failed to load.</div>' }
                }

                function filterList(q) { q = q.toLowerCase(); renderList(allChats.filter(function (t) { return nameOf(t).toLowerCase().includes(q) })) }

                function renderList(list) {
                    const el = document.getElementById('conv-list');
                    if (!list.length) { el.innerHTML = '<div style="padding:2.5rem;text-align:center;color:var(--slate-400)"><span class="material-symbols-outlined" style="font-size:32px;display:block;margin-bottom:0.375rem;color:var(--slate-300)">chat_bubble_outline</span><span style="font-size:0.8125rem">No conversations</span></div>'; return }
                    el.innerHTML = list.map(function (t) {
                        const n = nameOf(t), ini = n.substring(0, 2).toUpperCase(), c = colFor(n);
                        const last = t.messages && t.messages.length ? t.messages[t.messages.length - 1] : null;
                        const prev = last ? (last.message.length > 32 ? last.message.substring(0, 32) + '...' : last.message) : 'No messages';
                        const time = last ? new Date(last.timestamp).toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' }) : '';
                        const cnt = t.messages ? t.messages.length : 0;
                        const online = t.status !== 'Closed' ? ' conv-av-online' : '';
                        return '<div class="conv-item' + (activeId === t.ticketID ? ' active' : '') + '" onclick="openChat(' + t.ticketID + ')">' +
                            '<div class="conv-av' + online + '" style="background:' + c + '">' + ini + '</div>' +
                            '<div class="conv-info"><div class="conv-name">' + n + '</div><div class="conv-preview">' + prev + '</div></div>' +
                            '<div class="conv-meta"><div class="conv-time">' + time + '</div>' + (cnt ? '<div class="conv-badge">' + cnt + '</div>' : '') + '</div></div>';
                    }).join('');
                }

                async function openChat(id) {
                    activeId = id;
                    try { const t = await API.getAdminTicket(id); const i = allChats.findIndex(function (x) { return x.ticketID === id }); if (i >= 0) allChats[i] = t; buildChat(t) }
                    catch (e) { const t = allChats.find(function (x) { return x.ticketID === id }); if (t) buildChat(t) }
                    renderList(allChats); startPoll();
                }

                function buildChat(t) {
                    const n = nameOf(t), ini = n.substring(0, 2).toUpperCase(), c = colFor(n);
                    const badge = t.status === 'Closed' ? '<span class="badge-closed">Closed</span>' : '<span class="badge-active">Active</span>';
                    lastCnt = t.messages ? t.messages.length : 0;
                    const a = document.getElementById('chat-area'); a.classList.remove('is-empty');
                    a.innerHTML =
                        '<div class="bg-orb bg-orb-1"></div><div class="bg-orb bg-orb-2"></div>' +
                        '<div class="chat-hdr"><div class="chat-hdr-left">' +
                        '<div class="conv-av" style="background:' + c + ';width:38px;height:38px;border-radius:12px;font-size:0.8125rem;color:white">' + ini + '</div>' +
                        '<div><div class="chat-hdr-name">' + n + ' ' + badge + '</div><div class="chat-hdr-sub">Ticket #' + t.ticketID + ' &bull; Nexus AI</div></div>' +
                        '</div><button class="btn-mark-read" onclick="markRead(' + t.ticketID + ')"><span class="material-symbols-outlined">done_all</span> Mark as Read</button></div>' +
                        '<div class="chat-msgs" id="mc"></div>' +
                        '<div class="chat-input-area"><div class="agent-label"><span class="material-symbols-outlined" style="font-size:15px">support_agent</span> Replying as Admin &mdash; AI paused</div>' +
                        '<div class="chat-input-row"><input type="text" id="admin-input" placeholder="Reply to ' + n + '..." onkeypress="if(event.key===\'Enter\')sendReply()" />' +
                        '<button class="btn-send" onclick="sendReply()"><span class="material-symbols-outlined" style="font-size:18px">send</span></button></div></div>';
                    const mc = document.getElementById('mc');
                    if (t.messages && t.messages.length) { t.messages.forEach(function (m) { addMsg(mc, m) }) }
                    mc.scrollTop = mc.scrollHeight;
                }

                function addMsg(mc, m) {
                    const time = new Date(m.timestamp).toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
                    let avCls = 'msg-av-bot', icon = 'neurology', rowCls = '', sStyle = '', bblCls = 'msg-bbl';
                    if (m.isAutoReply) { sStyle = ' style="color:#4f46e5"' }
                    else if (m.senderName === '[AGENT]') { avCls = 'msg-av-agent'; icon = 'support_agent'; sStyle = ' style="color:#059669"'; bblCls = 'msg-bbl msg-agent-bbl' }
                    else { avCls = 'msg-av-user'; rowCls = ' user'; icon = '' }
                    const avCont = rowCls ? ' <span style="font-size:0.7rem">' + (m.senderName || 'C').charAt(0).toUpperCase() + '</span>' : '<span class="material-symbols-outlined" style="font-size:15px">' + icon + '</span>';
                    const label = m.isAutoReply ? 'Nexus AI' : m.senderName === '[AGENT]' ? 'Admin Agent' : (m.senderName || 'Customer');
                    mc.insertAdjacentHTML('beforeend', '<div class="msg-row' + rowCls + '"><div class="msg-av ' + avCls + '">' + avCont + '</div><div class="msg-body"><div class="msg-meta"><span class="msg-sender"' + sStyle + '>' + label + '</span> ' + time + '</div><div class="' + bblCls + '">' + marked.parse(m.message) + '</div></div></div>');
                }

                function startPoll() {
                    if (pollTimer) clearInterval(pollTimer);
                    pollTimer = setInterval(async function () {
                        if (!activeId) return;
                        try {
                            const t = await API.getAdminTicket(activeId);
                            if (t.messages && t.messages.length > lastCnt) {
                                const mc = document.getElementById('mc'); if (mc) { t.messages.slice(lastCnt).forEach(function (m) { addMsg(mc, m) }); mc.scrollTop = mc.scrollHeight } lastCnt = t.messages.length;
                                const i = allChats.findIndex(function (x) { return x.ticketID === activeId }); if (i >= 0) allChats[i] = t; renderList(allChats)
                            }
                        } catch (e) { }
                    }, 3000);
                }

                async function sendReply() {
                    const inp = document.getElementById('admin-input'), text = inp.value.trim();
                    if (!text || !activeId) return; inp.value = '';
                    const u = API.getUserInfo(), uid = u ? u.userID : 0;
                    const mc = document.getElementById('mc'), time = new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
                    mc.insertAdjacentHTML('beforeend', '<div class="msg-row"><div class="msg-av msg-av-agent"><span class="material-symbols-outlined" style="font-size:15px">support_agent</span></div><div class="msg-body"><div class="msg-meta"><span class="msg-sender" style="color:#059669">Admin Agent</span> ' + time + '</div><div class="msg-bbl msg-agent-bbl">' + marked.parse(text) + '</div></div></div>');
                    mc.scrollTop = mc.scrollHeight; lastCnt++;
                    try { await API.adminSendMessage(activeId, uid, text); const ts = await API.getAllTickets(); allChats = ts.filter(function (t) { return t.subject && t.subject.includes('AI Chat') && t.status !== 'Closed' }); document.getElementById('chat-count').textContent = allChats.length; renderList(allChats) }
                    catch (e) { console.error(e); API.showNotification('Send failed: ' + e.message, 'error') }
                }

                async function markRead(id) {
                    try {
                        await API.closeTicket(id); API.showNotification('Marked as read.', 'success'); activeId = null; if (pollTimer) clearInterval(pollTimer);
                        const ts = await API.getAllTickets(); allChats = ts.filter(function (t) { return t.subject && t.subject.includes('AI Chat') && t.status !== 'Closed' }); document.getElementById('chat-count').textContent = allChats.length; renderList(allChats);
                        const a = document.getElementById('chat-area'); a.classList.add('is-empty'); a.innerHTML = '<div class="bg-orb bg-orb-1"></div><div class="bg-orb bg-orb-2"></div><div class="chat-empty"><div class="chat-empty-icon"><span class="material-symbols-outlined">forum</span></div><h3>Select a conversation</h3><p>Choose a customer to view their chat</p></div>';
                    } catch (e) { API.showNotification('Error: ' + e.message, 'error') }
                }

                setInterval(async function () { try { const ts = await API.getAllTickets(); allChats = ts.filter(function (t) { return t.subject && t.subject.includes('AI Chat') && t.status !== 'Closed' }); document.getElementById('chat-count').textContent = allChats.length; renderList(allChats) } catch (e) { } }, 5000);

                if (!requireAdminAuth('${pageContext.request.contextPath}')) {/*redirected*/ }
                else { initAdminSidebar(); initAdminChat() }
            </script>
        </body>

        </html>