/**
 * Nexus Wallet — Page Initialization Scripts
 * Each function initializes a specific page with dynamic API data
 */

// === Auth Guard — enforce strict portal separation and authentication ===
function requireAuth(contextPath) {
    const path = window.location.pathname.toLowerCase();
    const isMerchantPage = path.includes('/merchant/');
    const allowedRole = isMerchantPage ? 'Merchant' : 'Customer';

    if (!API.isLoggedIn()) {
        const loginPage = isMerchantPage ? '/merchant-login.jsp' : '/login.jsp';
        window.location.href = (contextPath || '') + loginPage;
        return false;
    }

    const user = API.getUserInfo();
    if (!user || user.role !== allowedRole) {
        // Enforce strict separation: kick the user to their designated correct portal dashboard
        // Note: Customer portal relies on CustomerPortalServlet which expects extensionless paths.
        const correctPortal = (user && user.role === 'Merchant') ? '/merchant/dashboard.jsp' : '/customer/dashboard';
        window.location.href = (contextPath || '') + correctPortal;
        return false;
    }
    return true;
}

// === Populate sidebar user info ===
function initSidebar() {
    const user = API.getUserInfo();
    if (!user) return;
    const nameEl = document.getElementById('sidebar-user-name');
    const emailEl = document.getElementById('sidebar-user-sub');
    const avatarEl = document.getElementById('sidebar-avatar-initials');
    if (nameEl) nameEl.textContent = user.username || 'User';
    if (emailEl) emailEl.textContent = user.role === 'Admin' ? 'Administrator' : 'Premium Member';

    // Check for profile picture first
    const savedPic = localStorage.getItem('userProfilePic');
    if (avatarEl && savedPic) {
        avatarEl.style.backgroundImage = 'url(' + savedPic + ')';
        avatarEl.textContent = '';
    } else if (avatarEl) {
        avatarEl.textContent = (user.username || 'U').charAt(0).toUpperCase();
    }

    // Handle Sidebar toggle
    const toggleBtn = document.getElementById('sidebar-toggle-btn');
    if (toggleBtn) {
        // Use clone to remove potential existing listeners in case initSidebar runs twice
        const newBtn = toggleBtn.cloneNode(true);
        toggleBtn.parentNode.replaceChild(newBtn, toggleBtn);

        newBtn.addEventListener('click', function () {
            const sidebar = document.querySelector('.sidebar');
            if (sidebar) {
                sidebar.classList.toggle('collapsed');
                if (sidebar.classList.contains('collapsed')) {
                    localStorage.setItem('nexus_sidebar_collapsed', 'true');
                } else {
                    localStorage.removeItem('nexus_sidebar_collapsed');
                }
            }
        });

        // Restore previous state
        if (localStorage.getItem('nexus_sidebar_collapsed') === 'true') {
            const sidebar = document.querySelector('.sidebar');
            if (sidebar) sidebar.classList.add('collapsed');
        }
    }
}

// === Global State for Currency Conversion ===
let currentCurrency = localStorage.getItem('userCurrency') || 'MYR';
let exchangeRates = {
    'MYR': 1.0,
    'USD': 0.22,
    'EUR': 0.20,
    'SGD': 0.30,
    'GBP': 0.17,
    'AUD': 0.34,
    'JPY': 33.50
};

// === Utility: format currency ===
function formatCurrency(amount, currency = currentCurrency) {
    let rate = exchangeRates[currency] || 1.0;
    let convertedAmount = amount * rate;

    // Formatting with specific logic per currency
    if (currency === 'MYR') {
        return 'RM ' + Number(convertedAmount).toLocaleString('en-US', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
    }
    return new Intl.NumberFormat('en-US', {
        style: 'currency',
        currency: currency,
        minimumFractionDigits: 2
    }).format(convertedAmount);
}

// === Currency Converter ===
function toggleCurrencyPopup() {
    const popup = document.getElementById('currency-select-popup');
    if (popup) {
        popup.classList.toggle('active');
    }
}

function selectCurrency(currencyCode, currencySymbol, flagEmoji) {
    if (exchangeRates[currencyCode]) {
        currentCurrency = currencyCode;
        localStorage.setItem('userCurrency', currentCurrency);

        // Update the button UI
        const flagEl = document.getElementById('current-currency-flag');
        const textEl = document.getElementById('current-currency-text');
        if (flagEl) flagEl.textContent = flagEmoji;
        if (textEl) textEl.textContent = `${currencyCode} (${currencySymbol})`;

        // Close modal and refresh dashboard
        toggleCurrencyPopup();
        if (typeof initDashboard === 'function') {
            initDashboard();
        }
    }
}

// Load saved currency preference
document.addEventListener('DOMContentLoaded', () => {
    const savedCurrency = localStorage.getItem('userCurrency');
    if (savedCurrency && exchangeRates[savedCurrency]) {
        currentCurrency = savedCurrency;
        // Optionally update the button text if it exists dynamically
        const textMap = {
            'MYR': { text: 'MYR (RM)', flag: '🇲🇾' },
            'USD': { text: 'USD ($)', flag: '🇺🇸' },
            'EUR': { text: 'EUR (€)', flag: '🇪🇺' },
            'SGD': { text: 'SGD (S$)', flag: '🇸🇬' },
            'GBP': { text: 'GBP (£)', flag: '🇬🇧' },
            'AUD': { text: 'AUD (A$)', flag: '🇦🇺' },
            'JPY': { text: 'JPY (¥)', flag: '🇯🇵' }
        };
        const mapping = textMap[currentCurrency];
        if (mapping) {
            const flagEl = document.getElementById('current-currency-flag');
            const textEl = document.getElementById('current-currency-text');
            if (flagEl) flagEl.textContent = mapping.flag;
            if (textEl) textEl.textContent = mapping.text;
        }
    }
});

// === Utility: parse date safely ===
function parseDate(dateStr) {
    if (!dateStr) return new Date();
    let str = String(dateStr);
    // If it's an ISO string without timezone, assume UTC
    if (str.includes('T') && !str.endsWith('Z') && !str.match(/[+\-]\d{2}:?\d{2}$/)) {
        str += 'Z';
    }
    return new Date(str);
}

// === Utility: format date ===
function formatDate(dateStr) {
    const d = parseDate(dateStr);
    return d.toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' });
}
function formatTime(dateStr) {
    const d = parseDate(dateStr);
    return d.toLocaleTimeString('en-US', { hour: 'numeric', minute: '2-digit', hour12: true });
}

function formatDateTimeCSV(dateStr) {
    const d = parseDate(dateStr);
    const yyyy = d.getFullYear();
    const mm = String(d.getMonth() + 1).padStart(2, '0');
    const dd = String(d.getDate()).padStart(2, '0');
    const hh = String(d.getHours()).padStart(2, '0');
    const min = String(d.getMinutes()).padStart(2, '0');
    const ss = String(d.getSeconds()).padStart(2, '0');
    return `${yyyy}-${mm}-${dd} ${hh}:${min}:${ss}`;
}

// === Utility: get transaction icon based on type ===
function getTxIcon(type) {
    const map = {
        'TopUp': { icon: 'add_circle', bg: 'var(--emerald-50)', color: 'var(--emerald-600)' },
        'SendMoney': { icon: 'send', bg: 'var(--blue-50)', color: 'var(--primary)' },
        'Received': { icon: 'download', bg: 'var(--green-50)', color: 'var(--green-600)' },
        'Payment': { icon: 'shopping_bag', bg: 'var(--orange-50)', color: 'var(--orange-600)' },
        'Withdrawal': { icon: 'account_balance', bg: 'var(--purple-50)', color: 'var(--purple-600)' },
        'Conversion': { icon: 'currency_exchange', bg: 'var(--blue-50)', color: 'var(--primary)' }
    };
    return map[type] || { icon: 'receipt_long', bg: 'var(--slate-100)', color: 'var(--slate-600)' };
}

function getStatusClass(status) {
    if (!status) return 'completed';
    const s = status.toLowerCase();
    if (s === 'completed' || s === 'success') return 'completed';
    if (s === 'pending') return 'pending';
    if (s === 'failed') return 'failed';
    return 'completed';
}

// === Build a transaction row HTML ===
function buildTxRow(tx) {
    const icon = getTxIcon(tx.type);
    const isPositive = tx.type === 'TopUp' || tx.type === 'Received';
    const amountClass = isPositive ? 'positive' : '';
    const prefix = isPositive ? '+' : '-';
    const statusCls = getStatusClass(tx.status);

    return `<div class="tx-row">
        <div class="tx-left">
            <div class="tx-icon" style="background:${icon.bg};color:${icon.color}">
                <span class="material-symbols-outlined" style="font-size:20px">${icon.icon}</span>
            </div>
            <div>
                <span class="tx-name">${tx.otherParty || tx.type || 'Transaction'}</span><br>
                <span class="tx-desc">${tx.description || tx.type} &bull; ${formatDate(tx.timestamp)}</span>
            </div>
        </div>
        <div>
            <span class="tx-amount ${amountClass}">${prefix}${formatCurrency(tx.amount)}</span><br>
            <span class="tx-status ${statusCls}">${tx.status || 'Completed'}</span>
        </div>
    </div>`;
}

// === DASHBOARD PAGE ===
let dashboardBalance = 0;
let dashboardSpendingLimit = 0;

async function initDashboard() {
    try {
        // Load balance
        const balance = await API.getBalance();
        dashboardBalance = balance.balance;
        dashboardSpendingLimit = balance.spendingLimit || 0;

        updateDashboardView();

    } catch (e) {
        console.error('Dashboard balance error:', e);
    }
}

function updateDashboardView() {
    // Top-level elements
    const balanceEl = document.getElementById('balance-amount');
    if (balanceEl) balanceEl.textContent = formatCurrency(dashboardBalance);

    const currencyEl = document.getElementById('balance-currency');
    const bgCurrencyEl = document.getElementById('wallet-currency'); // right column display
    if (currencyEl) currencyEl.textContent = currentCurrency;
    if (bgCurrencyEl) bgCurrencyEl.textContent = currentCurrency;

    // Currency selector
    const selectorEl = document.getElementById('currency-selector');
    if (selectorEl && selectorEl.value !== currentCurrency) {
        selectorEl.value = currentCurrency;
    }

    // Update Spending limit UI
    const limitEl = document.getElementById('spending-limit-amount');
    const limitBar = document.getElementById('spending-limit-bar');
    const sliderEl = document.getElementById('spending-limit-slider');
    const limitDisplayEl = document.getElementById('spending-limit-display');
    const spentLabel = document.getElementById('spending-spent-label');
    const limitLabel = document.getElementById('spending-limit-label');

    // Dummy spending for demo vs limit
    const dummySpent = 0;

    if (limitEl) {
        limitEl.textContent = formatCurrency(dummySpent) + ' / ' + formatCurrency(dashboardSpendingLimit);
    }

    if (limitBar && dashboardSpendingLimit > 0) {
        let pct = (dummySpent / dashboardSpendingLimit) * 100;
        if (pct > 100) pct = 100;
        limitBar.style.width = pct + '%';
        if (pct > 80) limitBar.style.background = 'linear-gradient(90deg, #dc2626, #ef4444)';
        else limitBar.style.background = 'linear-gradient(90deg, #2563eb, #7c3aed)';
    } else if (limitBar) {
        limitBar.style.width = '0%';
    }

    if (spentLabel) spentLabel.textContent = formatCurrency(dummySpent) + ' spent';
    if (limitLabel) limitLabel.textContent = dashboardSpendingLimit > 0 ? formatCurrency(dashboardSpendingLimit) + ' limit' : 'No limit';

    // Set slider initial state
    if (sliderEl && !sliderEl.dataset.initialized) {
        sliderEl.value = dashboardSpendingLimit;
        sliderEl.dataset.initialized = 'true';
        if (limitDisplayEl) limitDisplayEl.textContent = formatCurrency(dashboardSpendingLimit);
    }
}

// === Spending Slider Handlers ===
function onLimitSliderChange(value) {
    const limitDisplayEl = document.getElementById('spending-limit-display');
    const rangeFill = document.getElementById('limit-range-fill');

    if (limitDisplayEl) {
        limitDisplayEl.textContent = formatCurrency(parseFloat(value) || 0);
    }

    // Update visual range fill
    if (rangeFill) {
        const percentage = Math.min((parseFloat(value) / 10000) * 100, 100);
        rangeFill.style.width = percentage + '%';
    }

    // Clear preset button active states when manually sliding
    document.querySelectorAll('.limit-preset').forEach(btn => btn.classList.remove('active'));
}

function setLimitPreset(amount) {
    const slider = document.getElementById('spending-limit-slider');
    const limitDisplayEl = document.getElementById('spending-limit-display');
    const rangeFill = document.getElementById('limit-range-fill');

    if (slider) slider.value = amount;

    if (limitDisplayEl) {
        limitDisplayEl.textContent = formatCurrency(amount);
    }

    // Update visual range fill
    if (rangeFill) {
        const percentage = Math.min((amount / 10000) * 100, 100);
        rangeFill.style.width = percentage + '%';
    }

    // Update active preset button
    document.querySelectorAll('.limit-preset').forEach(btn => {
        btn.classList.remove('active');
        if (btn.textContent.includes(formatCurrency(amount).replace('RM ', ''))) {
            btn.classList.add('active');
        }
    });
}

async function saveSpendingLimit() {
    const sliderEl = document.getElementById('spending-limit-slider');
    const btn = document.getElementById('save-limit-btn');
    if (!sliderEl) return;

    const limit = parseFloat(sliderEl.value) || 0;

    if (btn) btn.disabled = true;

    try {
        await API.setSpendingLimit(limit);
        dashboardSpendingLimit = limit;
        updateDashboardView();

        // Hide slider popup 
        const wrapper = document.getElementById('spending-limit-popup');
        if (wrapper) wrapper.classList.remove('active');

        // Show success
        document.getElementById('success-title-text').textContent = 'Limit Set!';
        document.getElementById('success-amount').textContent = formatCurrency(limit);
        document.getElementById('success-subtitle-text').textContent = 'Your monthly spending limit has been updated.';
        if (typeof generateConfetti === 'function') generateConfetti();
        const successOverlay = document.getElementById('topup-success-overlay');
        if (successOverlay) {
            successOverlay.classList.add('active');
            setTimeout(() => successOverlay.classList.remove('active'), 2500);
        } else {
            API.showNotification('Spending limit updated!', 'success');
        }
    } catch (e) {
        API.showNotification('Failed to set limit: ' + e.message, 'error');
    } finally {
        if (btn) btn.disabled = false;
    }
}

function toggleLimitPopup() {
    const popup = document.getElementById('spending-limit-popup');
    if (popup) popup.classList.toggle('active');
}

// === HEADER ACTIONS: Search & Notification ===
function initHeaderActions() {
    // Search input enter listener
    const searchInput = document.getElementById('header-search-input');
    if (searchInput) {
        searchInput.addEventListener('keydown', function (e) {
            if (e.key === 'Enter') {
                const query = this.value.trim();
                if (query) {
                    const user = API.getUserInfo();
                    const portal = (user && user.role === 'Admin') ? '/admin' : '/customer';
                    window.location.href = (window.contextPath || '') + portal + '/transactions.jsp?q=' + encodeURIComponent(query);
                }
            }
        });
    }

    // Notification button
    const notifBtn = document.getElementById('header-notif-btn');
    if (notifBtn) {
        notifBtn.addEventListener('click', function (e) {
            const dropdown = document.getElementById('notif-dropdown');
            if (dropdown) {
                dropdown.classList.toggle('active');
                if (dropdown.classList.contains('active')) {
                    loadHeaderNotifications();
                }
                e.stopPropagation(); // prevent document click from hiding it immediately
            }
        });
    }

    // Live Search Logic
    let searchTimeout = null;
    if (searchInput) {
        searchInput.addEventListener('input', function () {
            const query = this.value.trim();
            const resultsDropdown = document.getElementById('header-search-results');

            clearTimeout(searchTimeout);
            if (!query || query.length < 2) {
                if (resultsDropdown) resultsDropdown.style.display = 'none';
                return;
            }

            searchTimeout = setTimeout(() => {
                performLiveSearch(query);
            }, 300);
        });

        // Close search results on click outside
        document.addEventListener('click', function (e) {
            const resultsDropdown = document.getElementById('header-search-results');
            if (resultsDropdown && !e.target.closest('.header-search')) {
                resultsDropdown.style.display = 'none';
            }
        });
    }

    // Hide notification dropdown on document click
    document.addEventListener('click', function (e) {
        const dropdown = document.getElementById('notif-dropdown');
        if (dropdown && dropdown.classList.contains('active')) {
            // Check if clicking inside dropdown
            if (!e.target.closest('#notif-dropdown') && !e.target.closest('#header-notif-btn')) {
                dropdown.classList.remove('active');
            }
        }
    });

    // Mark all as read
    const markReadBtn = document.getElementById('mark-all-read-btn');
    if (markReadBtn) {
        markReadBtn.addEventListener('click', function (e) {
            e.stopPropagation(); // prevent closing if clicking inside dropdown
            const listContainer = document.getElementById('notif-list');
            if (listContainer) {
                listContainer.innerHTML = '<div style="padding:1.5rem;text-align:center;color:var(--slate-400);font-size:0.875rem;">No new notifications</div>';
            }
            const dot = document.querySelector('.notif-dot');
            if (dot) dot.style.display = 'none';
        });
    }

    // View All Activity
    const viewAllBtn = document.getElementById('view-all-activity-btn');
    if (viewAllBtn) {
        viewAllBtn.addEventListener('click', function (e) {
            e.preventDefault();
            e.stopPropagation();

            // hide dropdown
            const dropdown = document.getElementById('notif-dropdown');
            if (dropdown) dropdown.classList.remove('active');

            // show modal
            const modal = document.getElementById('all-activity-modal');
            if (modal) {
                modal.classList.add('active');
                loadAllActivityNotifications();
            }
        });
    }
}

function getNotificationTimeText(date) {
    const diffMs = Date.now() - date.getTime();
    const diffMins = Math.floor(diffMs / 60000);
    const diffHours = Math.floor(diffMins / 60);
    const diffDays = Math.floor(diffHours / 24);

    if (diffMins < 60) return diffMins <= 1 ? "Just now" : diffMins + " mins ago";
    if (diffHours < 24) return diffHours + (diffHours === 1 ? " hour ago" : " hours ago");
    if (diffDays === 1) return "Yesterday";
    return diffDays + " days ago";
}

async function loadHeaderNotifications() {
    const listContainer = document.getElementById('notif-list');
    if (!listContainer) return;

    try {
        // Detect user role to use the correct endpoint
        const user = API.getUserInfo();
        let transactions = [];

        if (user && user.role === 'Admin') {
            transactions = await API.getAllTransactions();
        } else if (user && user.role === 'Merchant') {
            transactions = await API.get('/Merchant/transactions');
        } else {
            transactions = await API.getTransactions();
        }

        let html = '';

        if (!transactions || transactions.length === 0) {
            html = '<div style="padding:1.5rem;text-align:center;color:var(--slate-400);font-size:0.875rem;">No new notifications</div>';
        } else {
            // Take the 3 most recent transactions to simulate notifications
            const recent = transactions.slice(0, 3);

            recent.forEach(tx => {
                let iconHtml = '';
                let title = '';
                let message = '';

                const txType = tx.type || tx.transactionType || '';
                if (txType === 'TopUp' || txType === 'Received' || txType === 'PAYMENT_RECEIVED' || txType === 'Payment') {
                    iconHtml = '<div style="width:36px; height:36px; border-radius:50%; background:#f0fdf4; color:#16a34a; display:flex; align-items:center; justify-content:center; flex-shrink:0;"><span class="material-symbols-outlined" style="font-size:18px">download</span></div>';
                    title = 'Received Money';
                    message = 'You received <b>' + formatCurrency(tx.amount) + '</b> from ' + (tx.otherParty || tx.senderName || 'External Source') + '.';
                } else if (txType === 'Transfer' || txType === 'Sent' || txType === 'WITHDRAWAL') {
                    iconHtml = '<div style="width:36px; height:36px; border-radius:50%; background:#fef2f2; color:#dc2626; display:flex; align-items:center; justify-content:center; flex-shrink:0;"><span class="material-symbols-outlined" style="font-size:18px">upload</span></div>';
                    title = txType === 'WITHDRAWAL' ? 'Withdrawal Processed' : 'Money Sent';
                    message = (txType === 'WITHDRAWAL' ? 'Withdrawal of ' : 'You sent ') + '<b>' + formatCurrency(tx.amount) + '</b>' + (tx.otherParty ? ' to ' + tx.otherParty : '') + '.';
                } else if (txType === 'BillPayment') {
                    iconHtml = '<div style="width:36px; height:36px; border-radius:50%; background:#fff7ed; color:#ea580c; display:flex; align-items:center; justify-content:center; flex-shrink:0;"><span class="material-symbols-outlined" style="font-size:18px">receipt_long</span></div>';
                    title = 'Bill Paid';
                    message = 'Successfully paid <b>' + formatCurrency(tx.amount) + '</b> for ' + (tx.description || txType) + '.';
                } else {
                    iconHtml = '<div style="width:36px; height:36px; border-radius:50%; background:#eff6ff; color:#2563eb; display:flex; align-items:center; justify-content:center; flex-shrink:0;"><span class="material-symbols-outlined" style="font-size:18px">account_balance_wallet</span></div>';
                    title = 'Transaction Alert';
                    message = 'A ' + (txType || 'transaction') + ' of ' + formatCurrency(tx.amount) + ' was processed.';
                }

                const txTimestamp = tx.timestamp || tx.transactionDate || new Date().toISOString();
                const timeText = getNotificationTimeText(parseDate(txTimestamp));
                const txJson = encodeURIComponent(JSON.stringify(tx));

                html += '<div style="padding:1rem; border-bottom:1px solid var(--slate-50); display:flex; gap:0.75rem; align-items:flex-start; cursor:pointer;" onmouseover="this.style.background=\'#f8fafc\'" onmouseout="this.style.background=\'white\'" onclick="openNotificationDetails(\'' + txJson + '\')">' +
                    iconHtml +
                    '<div>' +
                    '<div style="font-size:0.875rem; font-weight:600; color:var(--slate-900)">' + title + '</div>' +
                    '<div style="font-size:0.75rem; color:var(--slate-500); margin-top:2px;">' + message + '</div>' +
                    '<div style="font-size:0.6875rem; color:var(--slate-400); margin-top:4px;">' + timeText + '</div>' +
                    '</div>' +
                    '</div>';
            });
        }

        listContainer.innerHTML = html;

        // Update notification dot
        const dot = document.querySelector('.notif-dot');
        if (dot && transactions && transactions.length > 0) {
            dot.style.display = 'block';
        }

    } catch (e) {
        console.warn('Notification load skipped:', e.message);
        listContainer.innerHTML = '<div style="padding:1rem;text-align:center;color:var(--slate-400);font-size:0.875rem;">No notifications available</div>';
    }
}

function openNotificationDetails(txJson) {
    try {
        const tx = JSON.parse(decodeURIComponent(txJson));
        const modal = document.getElementById('notif-details-modal');
        const body = document.getElementById('notif-details-body');
        if (!modal || !body) return;

        let iconHtml = '';
        let title = '';
        const txType = tx.type || tx.transactionType || '';
        const isPositive = txType === 'TopUp' || txType === 'Received' || txType === 'PAYMENT_RECEIVED' || txType === 'Payment';
        const amtColor = isPositive ? '#16a34a' : '#dc2626';
        const prefix = isPositive ? '+' : '-';

        if (isPositive) {
            iconHtml = '<div style="width:48px; height:48px; border-radius:50%; background:#f0fdf4; color:#16a34a; display:flex; align-items:center; justify-content:center; margin: 0 auto 12px auto;"><span class="material-symbols-outlined" style="font-size:24px">download</span></div>';
            title = 'Received Money';
        } else if (txType === 'Transfer' || txType === 'Sent' || txType === 'WITHDRAWAL') {
            iconHtml = '<div style="width:48px; height:48px; border-radius:50%; background:#fef2f2; color:#dc2626; display:flex; align-items:center; justify-content:center; margin: 0 auto 12px auto;"><span class="material-symbols-outlined" style="font-size:24px">upload</span></div>';
            title = txType === 'WITHDRAWAL' ? 'Withdrawal Processed' : 'Money Sent';
        } else if (txType === 'BillPayment') {
            iconHtml = '<div style="width:48px; height:48px; border-radius:50%; background:#fff7ed; color:#ea580c; display:flex; align-items:center; justify-content:center; margin: 0 auto 12px auto;"><span class="material-symbols-outlined" style="font-size:24px">receipt_long</span></div>';
            title = 'Bill Paid';
        } else {
            iconHtml = '<div style="width:48px; height:48px; border-radius:50%; background:#eff6ff; color:#2563eb; display:flex; align-items:center; justify-content:center; margin: 0 auto 12px auto;"><span class="material-symbols-outlined" style="font-size:24px">account_balance_wallet</span></div>';
            title = 'Transaction Alert';
        }

        body.innerHTML =
            '<div style="text-align: center; margin-bottom: 24px;">' +
            iconHtml +
            '<div style="font-size: 1.125rem; font-weight: 700; color: var(--slate-900);">' + title + '</div>' +
            '<div style="font-size: 1.5rem; font-weight: 800; color: ' + amtColor + '; margin-top: 8px;">' + prefix + formatCurrency(tx.amount) + '</div>' +
            '</div>' +
            '<div style="background: var(--slate-50); border-radius: 12px; padding: 16px;">' +
            '<div style="display:flex; justify-content:space-between; margin-bottom:12px; border-bottom:1px solid var(--slate-200); padding-bottom:12px;">' +
            '<span style="color:var(--slate-500); font-size:0.875rem;">Status</span>' +
            '<span style="color:var(--slate-900); font-weight:600; font-size:0.875rem; text-transform:capitalize;">' + tx.status + '</span>' +
            '</div>' +
            '<div style="display:flex; justify-content:space-between; margin-bottom:12px; border-bottom:1px solid var(--slate-200); padding-bottom:12px;">' +
            '<span style="color:var(--slate-500); font-size:0.875rem;">Date</span>' +
            '<span style="color:var(--slate-900); font-weight:500; font-size:0.875rem;">' + parseDate(tx.timestamp).toLocaleString() + '</span>' +
            '</div>' +
            '<div style="display:flex; justify-content:space-between; margin-bottom:12px; border-bottom:1px solid var(--slate-200); padding-bottom:12px;">' +
            '<span style="color:var(--slate-500); font-size:0.875rem;">Reference</span>' +
            '<span style="color:var(--slate-900); font-family:monospace; font-size:0.8125rem;">' + (tx.id || 'N/A') + '</span>' +
            '</div>' +
            '<div style="display:flex; justify-content:space-between;">' +
            '<span style="color:var(--slate-500); font-size:0.875rem;">Party/Details</span>' +
            '<span style="color:var(--slate-900); font-weight:500; font-size:0.875rem; text-align:right;">' + (tx.otherParty || tx.description || tx.type) + '</span>' +
            '</div>' +
            '</div>';

        // close dropdown first if active
        const dropdown = document.getElementById('notif-dropdown');
        if (dropdown) dropdown.classList.remove('active');

        modal.classList.add('active');
    } catch (e) {
        console.error('Error parsing notification details:', e);
    }
}

async function loadAllActivityNotifications() {
    const listContainer = document.getElementById('all-activity-list');
    if (!listContainer) return;

    try {
        // Detect user role to use the correct endpoint
        const user = API.getUserInfo();
        let transactions = [];

        if (user && user.role === 'Admin') {
            transactions = await API.getAllTransactions();
        } else if (user && user.role === 'Merchant') {
            transactions = await API.get('/Merchant/transactions');
        } else {
            transactions = await API.getTransactions();
        }
        let html = '';

        if (!transactions || transactions.length === 0) {
            html = '<div style="padding:4rem 2rem;text-align:center;color:var(--slate-400);"><span class="material-symbols-outlined" style="font-size:48px;display:block;margin-bottom:1rem;color:var(--slate-300);">notifications_off</span><span style="font-size:0.9375rem;font-weight:500;">No activity yet</span></div>';
        } else {
            transactions.forEach(tx => {
                let iconHtml = '';
                let title = '';
                let message = '';

                const txType = tx.type || tx.transactionType || '';
                const txTimestamp = tx.timestamp || tx.transactionDate || new Date().toISOString();

                if (txType === 'TopUp' || txType === 'Received' || txType === 'PAYMENT_RECEIVED' || txType === 'Payment') {
                    iconHtml = '<div style="width:40px; height:40px; border-radius:50%; background:#f0fdf4; color:#16a34a; display:flex; align-items:center; justify-content:center; flex-shrink:0;"><span class="material-symbols-outlined" style="font-size:20px">download</span></div>';
                    title = 'Received Money';
                    message = 'You received <b>' + formatCurrency(tx.amount) + '</b> from ' + (tx.otherParty || tx.senderName || 'External Source') + '.';
                } else if (txType === 'Transfer' || txType === 'Sent' || txType === 'WITHDRAWAL') {
                    iconHtml = '<div style="width:40px; height:40px; border-radius:50%; background:#fef2f2; color:#dc2626; display:flex; align-items:center; justify-content:center; flex-shrink:0;"><span class="material-symbols-outlined" style="font-size:20px">upload</span></div>';
                    title = txType === 'WITHDRAWAL' ? 'Withdrawal Processed' : 'Money Sent';
                    message = (txType === 'WITHDRAWAL' ? 'Withdrawal of ' : 'You sent ') + '<b>' + formatCurrency(tx.amount) + '</b>' + (tx.otherParty ? ' to ' + tx.otherParty : '') + '.';
                } else if (txType === 'BillPayment') {
                    iconHtml = '<div style="width:40px; height:40px; border-radius:50%; background:#fff7ed; color:#ea580c; display:flex; align-items:center; justify-content:center; flex-shrink:0;"><span class="material-symbols-outlined" style="font-size:20px">receipt_long</span></div>';
                    title = 'Bill Paid';
                    message = 'Successfully paid <b>' + formatCurrency(tx.amount) + '</b> for ' + (tx.description || txType) + '.';
                } else {
                    iconHtml = '<div style="width:40px; height:40px; border-radius:50%; background:#eff6ff; color:#2563eb; display:flex; align-items:center; justify-content:center; flex-shrink:0;"><span class="material-symbols-outlined" style="font-size:20px">account_balance_wallet</span></div>';
                    title = 'Transaction Alert';
                    message = 'A ' + (txType || 'transaction') + ' of ' + formatCurrency(tx.amount) + ' was processed.';
                }

                const timeText = getNotificationTimeText(parseDate(txTimestamp));
                const txJson = encodeURIComponent(JSON.stringify(tx));

                html += '<div style="padding:16px 24px; border-bottom:1px solid var(--slate-100); display:flex; gap:16px; align-items:flex-start; cursor:pointer; background:white; transition:background 0.2s;" onmouseover="this.style.background=\'var(--slate-50)\'" onmouseout="this.style.background=\'white\'" onclick="openNotificationDetails(\'' + txJson + '\')">' +
                    iconHtml +
                    '<div style="flex:1;">' +
                    '<div style="display:flex; justify-content:space-between; align-items:flex-start; margin-bottom:4px;">' +
                    '<div style="font-size:0.9375rem; font-weight:600; color:var(--slate-900)">' + title + '</div>' +
                    '<div style="font-size:0.75rem; font-weight:500; color:var(--slate-400);">' + timeText + '</div>' +
                    '</div>' +
                    '<div style="font-size:0.8125rem; color:var(--slate-500); line-height:1.4;">' + message + '</div>' +
                    '</div>' +
                    '</div>';
            });
        }

        listContainer.innerHTML = html;
    } catch (e) {
        listContainer.innerHTML = '<div style="padding:4rem 2rem;text-align:center;color:var(--slate-400);"><span class="material-symbols-outlined" style="font-size:48px;display:block;margin-bottom:1rem;color:var(--slate-300);">error</span><span style="font-size:0.9375rem;font-weight:500;">Failed to load activity</span></div>';
    }
}

async function performLiveSearch(query) {
    const resultsDropdown = document.getElementById('header-search-results');
    if (!resultsDropdown) return;

    resultsDropdown.innerHTML = '<div style="padding:1rem; text-align:center;"><span class="material-symbols-outlined" style="animation: spin 1s linear infinite; color:var(--primary);">autorenew</span></div>';
    resultsDropdown.style.display = 'block';

    try {
        const user = API.getUserInfo();
        const isAdmin = user && user.role === 'Admin';

        let txResults = [];
        let userResults = [];

        if (isAdmin) {
            // Admin can search transactions and users
            const [allTx, allUsers] = await Promise.all([
                API.getAllTransactions(),
                API.getAllUsers()
            ]);

            txResults = allTx.filter(tx =>
                (tx.description || '').toLowerCase().includes(query.toLowerCase()) ||
                (tx.referenceNumber || tx.transactionID || '').toLowerCase().includes(query.toLowerCase())
            ).slice(0, 3);

            userResults = allUsers.filter(u =>
                (u.username || '').toLowerCase().includes(query.toLowerCase()) ||
                (u.email || '').toLowerCase().includes(query.toLowerCase())
            ).slice(0, 3);
        } else {
            // Customer/Merchant searches their own transactions
            const transactions = await API.getTransactions();
            txResults = transactions.filter(tx =>
                (tx.description || '').toLowerCase().includes(query.toLowerCase()) ||
                (tx.referenceNumber || tx.transactionID || '').toLowerCase().includes(query.toLowerCase())
            ).slice(0, 5);
        }

        let html = '';

        if (txResults.length === 0 && userResults.length === 0) {
            html = '<div style="padding:1.5rem; text-align:center; color:var(--slate-400); font-size:0.875rem;">No results found for "' + query + '"</div>';
        } else {
            if (userResults.length > 0) {
                html += '<div class="search-section-header">Customers</div>';
                userResults.forEach(u => {
                    const portalPath = isAdmin ? '/admin/users.jsp' : '/customer/profile.jsp';
                    html += `
                        <a href="${window.contextPath}${portalPath}" class="search-result-item">
                            <div class="search-result-icon" style="background:var(--slate-100); color:var(--slate-600);">
                                <span class="material-symbols-outlined">person</span>
                            </div>
                            <div class="search-result-info">
                                <div class="search-result-title">${u.username}</div>
                                <div class="search-result-sub">${u.email}</div>
                            </div>
                        </a>
                    `;
                });
            }

            if (txResults.length > 0) {
                html += '<div class="search-section-header">Transactions</div>';
                txResults.forEach(tx => {
                    const portalPath = isAdmin ? '/admin/transactions.jsp' : '/customer/transactions.jsp';
                    const isPositive = tx.type === 'TopUp' || tx.type === 'Received' || tx.type === 'PAYMENT_RECEIVED';

                    html += `
                        <a href="${window.contextPath}${portalPath}?q=${tx.referenceNumber || tx.transactionID}" class="search-result-item">
                            <div class="search-result-icon" style="background:${isPositive ? '#f0fdf4' : '#fef2f2'}; color:${isPositive ? '#16a34a' : '#dc2626'};">
                                <span class="material-symbols-outlined">${isPositive ? 'arrow_downward' : 'arrow_upward'}</span>
                            </div>
                            <div class="search-result-info">
                                <div class="search-result-title">${tx.description || tx.type}</div>
                                <div class="search-result-sub">#${tx.referenceNumber || tx.transactionID} • ${API.formatDate(tx.timestamp || tx.transactionDate)}</div>
                            </div>
                            <div class="search-result-meta" style="color:${isPositive ? '#16a34a' : 'inherit'}">
                                ${isPositive ? '+' : '-'}${API.formatCurrency(tx.amount)}
                            </div>
                        </a>
                    `;
                });
            }
        }

        resultsDropdown.innerHTML = html;
    } catch (e) {
        console.error('Search error:', e);
        resultsDropdown.innerHTML = '<div style="padding:1.5rem; text-align:center; color:var(--danger); font-size:0.875rem;">Error searching</div>';
    }
}

// Call on load
document.addEventListener('DOMContentLoaded', () => {
    initHeaderActions();
    loadHeaderNotifications(); // Preload notifications
});

// === GLOBAL UI HELPERS ===
function showConfirm(options) {
    const modal = document.getElementById('confirm-modal');
    const titleEl = document.getElementById('confirm-title');
    const msgEl = document.getElementById('confirm-message');
    const iconEl = document.getElementById('confirm-icon');
    const iconContainer = document.getElementById('confirm-icon-container');
    const proceedBtn = document.getElementById('confirm-proceed-btn');

    if (!modal || !titleEl || !msgEl || !iconEl || !iconContainer || !proceedBtn) return;

    titleEl.textContent = options.title || 'Confirm Action';
    msgEl.innerHTML = options.message || 'Are you sure you want to proceed?';
    iconEl.textContent = options.icon || 'help';

    // Style by type
    if (options.type === 'danger') {
        iconContainer.style.background = 'var(--red-50)';
        iconContainer.style.color = 'var(--red-600)';
        proceedBtn.className = 'btn btn-danger-outline btn-full';
        proceedBtn.style.background = 'var(--red-600)';
        proceedBtn.style.color = 'white';
    } else {
        iconContainer.style.background = 'var(--blue-50)';
        iconContainer.style.color = 'var(--primary)';
        proceedBtn.className = 'btn btn-primary btn-full';
        proceedBtn.style.background = 'var(--primary)';
        proceedBtn.style.color = 'white';
    }

    proceedBtn.textContent = options.confirmText || 'Yes, Proceed';

    // Clone button to remove old listeners
    const newBtn = proceedBtn.cloneNode(true);
    proceedBtn.parentNode.replaceChild(newBtn, proceedBtn);

    newBtn.onclick = async () => {
        if (options.onConfirm) {
            const originalText = newBtn.innerHTML;
            newBtn.disabled = true;
            newBtn.innerHTML = '<span class="material-symbols-outlined" style="animation: spin 1s linear infinite; font-size: 18px;">autorenew</span>';

            try {
                await options.onConfirm();
                closeConfirmModal();
            } catch (e) {
                console.error(e);
            } finally {
                newBtn.disabled = false;
                newBtn.innerHTML = originalText;
            }
        } else {
            closeConfirmModal();
        }
    };

    modal.classList.add('active');
}

function closeConfirmModal() {
    const modal = document.getElementById('confirm-modal');
    if (modal) modal.classList.remove('active');
}

// === TRANSACTIONS PAGE ===
let allTransactions = [];

async function initTransactions() {
    try {
        allTransactions = await API.getTransactions();

        // Handle search query from URL (e.g., from header search)
        const urlParams = new URLSearchParams(window.location.search);
        const query = urlParams.get('q');

        if (query) {
            const searchInput = document.getElementById('tx-search');
            if (searchInput) searchInput.value = query;
            filterTransactions(query);
        } else {
            renderTransactionTable(allTransactions);
        }
    } catch (e) {
        console.error('Transactions error:', e);
        const tbody = document.getElementById('tx-table-body');
        if (tbody) tbody.innerHTML = '<tr><td colspan="5" class="text-center p-6 text-slate-500">Failed to load transactions.</td></tr>';
    }
}

function renderTransactionTable(txList) {
    const tbody = document.getElementById('tx-table-body');
    const countEl = document.getElementById('tx-count');
    if (!tbody) return;

    if (txList.length === 0) {
        tbody.innerHTML = '<tr><td colspan="5" class="text-center p-6 text-slate-500">No transactions found.</td></tr>';
        if (countEl) countEl.textContent = 'Showing 0 results';
        return;
    }

    tbody.innerHTML = txList.map(tx => {
        const icon = getTxIcon(tx.type);
        const isPositive = tx.type === 'TopUp' || tx.type === 'Received';
        const statusCls = getStatusClass(tx.status);
        const dotCls = statusCls === 'completed' ? 'green' : statusCls === 'pending' ? 'orange' : 'red';
        const statusLabel = { completed: 'Completed', pending: 'Pending', failed: 'Failed' }[statusCls] || tx.status;

        return `<tr>
            <td><div class="flex items-center gap-4">
                <div class="tx-icon" style="background:${icon.bg};color:${icon.color}"><span class="material-symbols-outlined" style="font-size:20px">${icon.icon}</span></div>
                <div><span class="tx-name">${tx.otherParty || tx.type}</span><br><span class="tx-desc">${tx.description || ''}</span></div>
            </div></td>
            <td><span class="badge badge-slate">${tx.type}</span></td>
            <td><span class="text-slate-900">${formatDate(tx.timestamp)}</span><br><span class="text-xs text-slate-500">${formatTime(tx.timestamp)}</span></td>
            <td><span class="status-dot ${dotCls}"></span><span class="font-medium text-${statusCls === 'completed' ? 'emerald-600' : statusCls === 'pending' ? 'orange-500' : 'red-500'}">${statusLabel}</span></td>
            <td style="text-align:right"><span class="font-bold ${isPositive ? 'text-emerald-600' : 'text-slate-900'}">${isPositive ? '+' : '-'} ${formatCurrency(tx.amount)}</span></td>
        </tr>`;
    }).join('');

    if (countEl) countEl.innerHTML = `Showing <span class="font-medium text-slate-900">1</span> to <span class="font-medium text-slate-900">${txList.length}</span> of <span class="font-medium text-slate-900">${txList.length}</span> results`;
}

function filterTransactions(query) {
    if (!query) { renderTransactionTable(allTransactions); return; }
    const q = query.toLowerCase();
    const filtered = allTransactions.filter(tx =>
        (tx.otherParty && tx.otherParty.toLowerCase().includes(q)) ||
        (tx.description && tx.description.toLowerCase().includes(q)) ||
        (tx.type && tx.type.toLowerCase().includes(q)) ||
        (String(tx.amount).includes(q))
    );
    renderTransactionTable(filtered);
}

// === SETTINGS PAGE ===
function initSettings() {
    const user = API.getUserInfo();
    if (!user) return;

    // Populate all profile fields from sessionStorage (data from DB via login)
    const nameInput = document.getElementById('settings-username');
    const emailInput = document.getElementById('settings-email');
    const phoneInput = document.getElementById('settings-phone');
    const roleInput = document.getElementById('settings-role');
    const displayName = document.getElementById('settings-display-name');
    const avatarEl = document.getElementById('settings-avatar');
    const roleBadge = document.getElementById('settings-role-badge');

    if (nameInput) nameInput.value = user.username || '';
    if (emailInput) emailInput.value = user.email || '';
    if (phoneInput) phoneInput.value = user.phoneNumber || '';
    if (roleInput) roleInput.value = user.role || 'Customer';
    if (displayName) displayName.textContent = user.username || 'User';
    if (avatarEl) avatarEl.textContent = (user.username || 'U').charAt(0).toUpperCase();
    if (roleBadge) roleBadge.textContent = (user.role || 'Customer') + ' Account';
}

function toggleProfileEdit(editMode) {
    const fields = ['settings-username', 'settings-email', 'settings-phone'];
    const editBtn = document.getElementById('btn-edit-profile');
    const saveBtn = document.getElementById('btn-save-profile');
    const cancelBtn = document.getElementById('btn-cancel-profile');

    fields.forEach(id => {
        const el = document.getElementById(id);
        if (el) {
            if (editMode) {
                el.removeAttribute('readonly');
                el.style.background = 'white';
                el.style.borderColor = 'var(--primary)';
                el.style.color = 'var(--slate-900)';
                el.style.cursor = 'text';
            } else {
                el.setAttribute('readonly', true);
                el.style.background = '';
                el.style.borderColor = '';
                el.style.color = '';
                el.style.cursor = '';
            }
        }
    });

    if (editBtn) editBtn.style.display = editMode ? 'none' : '';
    if (saveBtn) saveBtn.style.display = editMode ? '' : 'none';
    if (cancelBtn) cancelBtn.style.display = editMode ? '' : 'none';

    if (!editMode) {
        // Reset to original values
        initSettings();
    }
}

async function handleUpdateProfile() {
    const username = document.getElementById('settings-username')?.value?.trim();
    const email = document.getElementById('settings-email')?.value?.trim();
    const phone = document.getElementById('settings-phone')?.value?.trim();
    const saveBtn = document.getElementById('btn-save-profile');

    if (!username || !email || !phone) {
        API.showNotification('All fields are required.', 'warning');
        return;
    }

    const originalText = saveBtn ? saveBtn.innerHTML : '';
    if (saveBtn) API.setLoading(saveBtn, true);

    try {
        await API.updateProfile(username, email, phone);
        if (typeof showToast === 'function') {
            showToast('Profile Updated', 'Your profile information has been successfully updated.', 'success');
        } else {
            API.showNotification('Your profile information has been successfully updated.', 'success');
        }
        toggleProfileEdit(false);
        initSettings(); // Refresh displayed data
        initSidebar();  // Update sidebar name
    } catch (e) {
        if (typeof showToast === 'function') {
            showToast('Update Failed', e.message, 'error');
        } else {
            API.showNotification('Update failed: ' + e.message, 'error');
        }
    } finally {
        if (saveBtn) API.setLoading(saveBtn, false, originalText);
    }
}

// === TOP UP MODAL ===
async function handleTopUp() {
    const amountStr = prompt('Enter amount to top up:');
    if (!amountStr) return;
    const amount = parseFloat(amountStr);
    if (isNaN(amount) || amount <= 0) { API.showNotification('Please enter a valid amount.', 'warning'); return; }

    try {
        const result = await API.topUp(amount);
        API.showNotification('Top up successful! New balance: ' + formatCurrency(result.balance), 'success');
        location.reload();
    } catch (e) {
        API.showNotification('Top up failed: ' + e.message, 'error');
    }
}

// === SEND MONEY MODAL ===
async function handleSendMoney() {
    const recipient = prompt('Enter recipient (email, username, or phone):');
    if (!recipient) return;
    const amountStr = prompt('Enter amount to send:');
    if (!amountStr) return;
    const amount = parseFloat(amountStr);
    if (isNaN(amount) || amount <= 0) { API.showNotification('Please enter a valid amount.', 'warning'); return; }
    const desc = prompt('Description (optional):') || '';

    try {
        await API.sendMoney(recipient, amount, desc);
        API.showNotification('Money sent successfully!', 'success');
        location.reload();
    } catch (e) {
        API.showNotification('Send failed: ' + e.message, 'error');
    }
}

// === SPENDING LIMIT ===
// This function originally used `prompt()`, now handled natively by slider in dashboard.
async function handleSetLimit() {
    toggleLimitPopup();
}

// ====================================================
// ========== ADMIN PORTAL FUNCTIONS ==========
// ====================================================

// === Admin Auth Guard ===
function requireAdminAuth(contextPath) {
    if (!API.isLoggedIn()) {
        window.location.href = (contextPath || '') + '/login.jsp';
        return false;
    }
    const user = API.getUserInfo();
    if (!user || user.role !== 'Admin') {
        window.location.href = (contextPath || '') + '/login.jsp';
        return false;
    }
    return true;
}

// === Admin Sidebar Init ===
function initAdminSidebar() {
    const user = API.getUserInfo();
    if (!user) return;
    const nameEl = document.getElementById('sidebar-user-name');
    const emailEl = document.getElementById('sidebar-user-sub');
    const avatarEl = document.getElementById('sidebar-avatar-initials');
    if (nameEl) nameEl.textContent = user.username || 'Admin';
    if (emailEl) emailEl.textContent = 'Administrator';
    if (avatarEl) avatarEl.textContent = (user.username || 'A').charAt(0).toUpperCase();

    // Handle Sidebar toggle
    const toggleBtn = document.getElementById('sidebar-toggle-btn');
    if (toggleBtn) {
        // Use clone to remove potential existing listeners in case initAdminSidebar runs twice
        const newBtn = toggleBtn.cloneNode(true);
        toggleBtn.parentNode.replaceChild(newBtn, toggleBtn);

        newBtn.addEventListener('click', function () {
            const sidebar = document.querySelector('.sidebar');
            if (sidebar) {
                sidebar.classList.toggle('collapsed');
                if (sidebar.classList.contains('collapsed')) {
                    localStorage.setItem('nexus_sidebar_collapsed', 'true');
                } else {
                    localStorage.removeItem('nexus_sidebar_collapsed');
                }
            }
        });

        // Restore previous state
        if (localStorage.getItem('nexus_sidebar_collapsed') === 'true') {
            const sidebar = document.querySelector('.sidebar');
            if (sidebar) sidebar.classList.add('collapsed');
        }
    }
}

// === ADMIN DASHBOARD ===
async function initAdminDashboard() {
    try {
        const stats = await API.getDashboardStats();

        const map = {
            'stat-total-users': stats.totalUsers,
            'stat-active-users': stats.activeUsers,
            'stat-total-customers': stats.totalCustomers,
            'stat-active-customers': stats.activeCustomers,
            'stat-inactive-users': stats.inactiveUsers,
            'stat-total-merchants': stats.totalMerchants,
            'stat-active-merchants': stats.activeMerchants,
            'stat-total-payment-codes': stats.totalPaymentCode,
            'stat-total-tx': stats.totalTransactions,
            'stat-today-tx': stats.todayTransactions,
            'stat-total-volume': formatCurrency(stats.totalTransactionVolume),
            'stat-today-volume': formatCurrency(stats.todayTransactionVolume),
            'stat-used-payment-codes': stats.totalUsedPaymentCode
        };

        for (const [id, val] of Object.entries(map)) {
            const el = document.getElementById(id);
            if (el) el.textContent = val;
        }
    } catch (e) {
        console.error('Admin dashboard error:', e);
    }

    // Load recent transactions
    try {
        const txs = await API.getAllTransactions();
        const container = document.getElementById('admin-recent-tx');
        if (container && txs.length > 0) {
            container.innerHTML = txs.slice(0, 5).map(tx => {
                const isPositive = tx.type === 'TopUp' || tx.type === 'Received';
                return `<div class="tx-row">
                    <div class="tx-left">
                        <div class="tx-icon">
                            <span class="material-symbols-outlined">receipt_long</span>
                        </div>
                        <div class="tx-info">
                            <span class="tx-name">${tx.fromUsername || 'System'} &rarr; ${tx.toUsername || 'System'}</span>
                            <span class="tx-desc">${tx.type} &bull; ${formatDate(tx.timestamp)}</span>
                        </div>
                    </div>
                    <div class="tx-right">
                        <span class="tx-amount ${isPositive ? 'positive' : 'negative'}">${isPositive ? '+' : ''}${formatCurrency(tx.amount)}</span>
                        <span class="tx-status ${getStatusClass(tx.status)}">${tx.status}</span>
                    </div>
                </div>`;
            }).join('');
        } else if (container) {
            container.innerHTML = '<div style="padding: 3rem; text-align: center; color: var(--slate-400); font-weight: 600;">No transactions yet.</div>';
        }
    } catch (e) {
        console.error('Admin recent tx error:', e);
    }
}

// === ADMIN USERS PAGE ===
let adminAllUsers = [];

async function initAdminUsers() {
    try {
        const all = await API.getAllUsers();
        adminAllUsers = all.filter(u => (u.role || '').toLowerCase() === 'customer');
        renderAdminUserTable(adminAllUsers);
    } catch (e) {
        console.error('Admin users error:', e);
        const tbody = document.getElementById('admin-users-tbody');
        if (tbody) tbody.innerHTML = '<tr><td colspan="7" class="text-center p-6 text-slate-500">Failed to load customers.</td></tr>';
    }
}

function renderAdminUserTable(users) {
    const tbody = document.getElementById('admin-users-tbody');
    const countEl = document.getElementById('admin-users-count');
    if (!tbody) return;

    if (users.length === 0) {
        tbody.innerHTML = '<tr><td colspan="7" class="text-center p-6 text-slate-500">No customers found.</td></tr>';
        if (countEl) countEl.textContent = '0 customers';
        return;
    }

    tbody.innerHTML = users.map(u => `<tr>
        <td>
            <div class="flex items-center gap-3">
                <div class="avatar avatar-sm" style="background:var(--primary);display:flex;align-items:center;justify-content:center;color:white;font-weight:700;font-size:0.75rem">${(u.username || 'U').charAt(0).toUpperCase()}</div>
                <div>
                    <span class="font-semibold text-slate-900">${u.username}</span><br>
                    <span class="text-xs text-slate-500">${u.email}</span>
                </div>
            </div>
        </td>
        <td><span class="text-sm text-slate-600">${u.phoneNumber || '—'}</span></td>
        <td><span class="badge ${u.role === 'Merchant' ? 'badge-purple' : 'badge-blue'}">${u.role}</span></td>
        <td><span class="badge ${u.isActive ? 'badge-green' : 'badge-red'}">${u.isActive ? 'Active' : 'Inactive'}</span></td>
        <td><span class="font-medium text-slate-900">${formatCurrency(u.walletBalance)}</span></td>
        <td><span class="text-sm text-slate-500">${formatDate(u.createdAt)}</span></td>
        <td>
            <button class="btn btn-sm ${u.isActive ? 'btn-danger-outline' : 'btn-primary'}" onclick="handleToggleUser(${u.userID})">
                ${u.isActive ? 'Deactivate' : 'Activate'}
            </button>
        </td>
    </tr>`).join('');

    if (countEl) countEl.textContent = users.length + ' user' + (users.length !== 1 ? 's' : '');
}

function filterAdminUsers(query) {
    if (!query) { renderAdminUserTable(adminAllUsers); return; }
    const q = query.toLowerCase();
    const filtered = adminAllUsers.filter(u =>
        (u.username && u.username.toLowerCase().includes(q)) ||
        (u.email && u.email.toLowerCase().includes(q)) ||
        (u.role && u.role.toLowerCase().includes(q))
    );
    renderAdminUserTable(filtered);
}

async function handleToggleUser(userId) {
    const user = adminAllUsers.find(u => u.userID === userId);
    if (!user) return;

    const action = user.isActive ? 'Deactivate' : 'Activate';

    showConfirm({
        title: `${action} Customer`,
        message: `Are you sure you want to <b>${action.toLowerCase()}</b> the account for <b>${user.username}</b>?`,
        icon: user.isActive ? 'person_off' : 'person_check',
        type: user.isActive ? 'danger' : 'primary',
        confirmText: `Yes, ${action}`,
        onConfirm: async () => {
            try {
                await API.toggleUserStatus(userId);
                API.showNotification(`Customer ${user.username} has been ${user.isActive ? 'deactivated' : 'activated'}.`, 'success');
                await initAdminUsers();
            } catch (e) {
                API.showNotification('Failed: ' + e.message, 'error');
                throw e;
            }
        }
    });
}

// === ADMIN MERCHANTS PAGE ===
let adminAllMerchants = [];

async function initAdminMerchants() {
    try {
        adminAllMerchants = await API.getAllMerchants();
        renderAdminMerchantTable(adminAllMerchants);
    } catch (e) {
        console.error('Admin merchants error:', e);
        const tbody = document.getElementById('admin-merchants-tbody');
        if (tbody) tbody.innerHTML = '<tr><td colspan="7" class="text-center p-6 text-slate-500">Failed to load merchants.</td></tr>';
    }
}

function renderAdminMerchantTable(merchants) {
    const tbody = document.getElementById('admin-merchants-tbody');
    const countEl = document.getElementById('admin-merchants-count');
    if (!tbody) return;

    if (merchants.length === 0) {
        tbody.innerHTML = '<tr><td colspan="7" class="text-center p-6 text-slate-500">No merchants found.</td></tr>';
        if (countEl) countEl.textContent = '0 merchants';
        return;
    }

    tbody.innerHTML = merchants.map(m => {
        const statusBadge = m.isActive ? 'badge-green' : (m.status === 'PENDING' ? 'badge-orange' : 'badge-red');
        const statusLabel = m.isActive ? 'Active' : (m.status === 'PENDING' ? 'Pending' : 'Inactive');
        const btnLabel = m.status === 'PENDING' ? 'Approve' : (m.isActive ? 'Deactivate' : 'Activate');
        const btnClass = m.status === 'PENDING' ? 'btn-primary' : (m.isActive ? 'btn-danger-outline' : 'btn-primary');

        return `<tr>
            <td>
                <div class="flex items-center gap-3">
                    <div class="avatar avatar-sm" style="background:var(--purple-600);display:flex;align-items:center;justify-content:center;color:white;font-weight:700;font-size:0.75rem">${(m.username || 'M').charAt(0).toUpperCase()}</div>
                    <div>
                        <span class="font-semibold text-slate-900">${m.username}</span><br>
                        <span class="text-xs text-slate-500">${m.email}</span>
                    </div>
                </div>
            </td>
            <td><span class="text-sm text-slate-600">${m.phoneNumber || '—'}</span></td>
            <td><span class="badge ${statusBadge}">${statusLabel}</span></td>
            <td><span class="font-medium text-slate-900">${formatCurrency(m.walletBalance)}</span></td>
            <td><span class="text-sm text-slate-600">${m.transactionCount || 0}</span></td>
            <td><span class="text-sm text-slate-500">${formatDate(m.createdAt)}</span></td>
            <td>
                <button class="btn btn-sm ${btnClass}" onclick="handleToggleMerchant(${m.userID})">
                    ${btnLabel}
                </button>
            </td>
        </tr>`;
    }).join('');

    if (countEl) countEl.textContent = merchants.length + ' merchant' + (merchants.length !== 1 ? 's' : '');
}

function filterAdminMerchants(query) {
    if (!query) { renderAdminMerchantTable(adminAllMerchants); return; }
    const q = query.toLowerCase();
    const filtered = adminAllMerchants.filter(m =>
        (m.username && m.username.toLowerCase().includes(q)) ||
        (m.email && m.email.toLowerCase().includes(q))
    );
    renderAdminMerchantTable(filtered);
}

async function handleToggleMerchant(userId) {
    const merchant = adminAllMerchants.find(m => m.userID === userId);
    if (!merchant) return;

    const isPending = merchant.status === 'PENDING';
    const action = isPending ? 'Approve' : (merchant.isActive ? 'Deactivate' : 'Activate');

    showConfirm({
        title: `${action} Merchant`,
        message: `Are you sure you want to <b>${action.toLowerCase()}</b> the merchant account for <b>${merchant.username}</b>?`,
        icon: isPending ? 'verified' : (merchant.isActive ? 'block' : 'check_circle'),
        type: (isPending || !merchant.isActive) ? 'primary' : 'danger',
        confirmText: `Yes, ${action}`,
        onConfirm: async () => {
            try {
                await API.toggleMerchantStatus(userId);
                API.showNotification(`Merchant ${merchant.username} has been ${action.toLowerCase()}d successfully.`, 'success');
                await initAdminMerchants();
            } catch (e) {
                API.showNotification('Failed: ' + e.message, 'error');
                throw e;
            }
        }
    });
}

// === ADMIN TRANSACTIONS PAGE ===
let adminAllTx = [];

async function initAdminTransactions() {
    try {
        adminAllTx = await API.getAllTransactions();
        renderAdminTxTable(adminAllTx);
    } catch (e) {
        console.error('Admin transactions error:', e);
        const tbody = document.getElementById('admin-tx-tbody');
        if (tbody) tbody.innerHTML = '<tr><td colspan="7" class="text-center p-6 text-slate-500">Failed to load transactions.</td></tr>';
    }
}

function renderAdminTxTable(txList) {
    const tbody = document.getElementById('admin-tx-tbody');
    const countEl = document.getElementById('admin-tx-count');
    if (!tbody) return;

    if (txList.length === 0) {
        tbody.innerHTML = '<tr><td colspan="7" class="text-center p-6 text-slate-500">No transactions found.</td></tr>';
        if (countEl) countEl.textContent = '0 transactions';
        return;
    }

    tbody.innerHTML = txList.map(tx => {
        const icon = getTxIcon(tx.type);
        const statusCls = getStatusClass(tx.status);
        const dotCls = statusCls === 'completed' ? 'green' : statusCls === 'pending' ? 'orange' : 'red';

        return `<tr>
            <td><span class="text-xs font-mono text-slate-500">#${tx.transactionID}</span></td>
            <td><span class="text-sm text-slate-900">${tx.fromUsername || '—'}</span></td>
            <td><span class="text-sm text-slate-900">${tx.toUsername || '—'}</span></td>
            <td><span class="badge badge-slate">${tx.type}</span></td>
            <td><span class="font-bold text-slate-900">${formatCurrency(tx.amount)}</span></td>
            <td><span class="status-dot ${dotCls}"></span><span class="text-sm font-medium">${tx.status}</span></td>
            <td><span class="text-sm text-slate-500">${formatDate(tx.timestamp)}</span><br><span class="text-xs text-slate-400">${formatTime(tx.timestamp)}</span></td>
        </tr>`;
    }).join('');

    if (countEl) countEl.textContent = txList.length + ' transaction' + (txList.length !== 1 ? 's' : '');
}

function filterAdminTx(query) {
    if (!query) { renderAdminTxTable(adminAllTx); return; }
    const q = query.toLowerCase();
    const filtered = adminAllTx.filter(tx =>
        (tx.fromUsername && tx.fromUsername.toLowerCase().includes(q)) ||
        (tx.toUsername && tx.toUsername.toLowerCase().includes(q)) ||
        (tx.type && tx.type.toLowerCase().includes(q)) ||
        (tx.description && tx.description.toLowerCase().includes(q)) ||
        String(tx.transactionID).includes(q)
    );
    renderAdminTxTable(filtered);
}

// === ADMIN SUPPORT PAGE ===
let adminAllTickets = [];

async function initAdminSupport() {
    try {
        adminAllTickets = await API.getAllTickets();
        renderAdminTicketTable(adminAllTickets);
    } catch (e) {
        console.error('Admin support error:', e);
        const tbody = document.getElementById('admin-tickets-tbody');
        if (tbody) tbody.innerHTML = '<tr><td colspan="6" class="text-center p-6 text-slate-500">Failed to load tickets.</td></tr>';
    }
}

function renderAdminTicketTable(tickets) {
    const tbody = document.getElementById('admin-tickets-tbody');
    const countEl = document.getElementById('admin-tickets-count');
    if (!tbody) return;

    if (tickets.length === 0) {
        tbody.innerHTML = '<tr><td colspan="6" class="text-center p-6 text-slate-500">No tickets found.</td></tr>';
        if (countEl) countEl.textContent = '0 tickets';
        return;
    }

    tbody.innerHTML = tickets.map(t => {
        const statusBadge = t.status === 'Open' ? 'badge-orange' : (t.status === 'Closed' ? 'badge-slate' : 'badge-blue');

        return `<tr>
            <td><span class="text-xs font-mono text-slate-500">#${t.ticketID}</span></td>
            <td><span class="font-medium text-slate-900">${t.userName || '—'}</span></td>
            <td><span class="text-sm text-slate-700">${t.subject}</span></td>
            <td><span class="badge ${statusBadge}">${t.status}</span></td>
            <td><span class="text-sm text-slate-500">${formatDate(t.createdAt)}</span></td>
            <td>
                ${t.status !== 'Closed' ? `<button class="btn btn-sm btn-danger-outline" onclick="handleCloseTicket(${t.ticketID})">Close</button>` : '<span class="text-xs text-slate-400">Resolved</span>'}
            </td>
        </tr>`;
    }).join('');

    if (countEl) countEl.textContent = tickets.length + ' ticket' + (tickets.length !== 1 ? 's' : '');
}

function filterAdminTickets(query) {
    if (!query) { renderAdminTicketTable(adminAllTickets); return; }
    const q = query.toLowerCase();
    const filtered = adminAllTickets.filter(t =>
        (t.userName && t.userName.toLowerCase().includes(q)) ||
        (t.subject && t.subject.toLowerCase().includes(q)) ||
        (t.status && t.status.toLowerCase().includes(q)) ||
        String(t.ticketID).includes(q)
    );
    renderAdminTicketTable(filtered);
}

async function handleCloseTicket(ticketId) {
    if (!confirm('Are you sure you want to close this ticket?')) return;
    try {
        await API.closeTicket(ticketId);
        await initAdminSupport();
    } catch (e) {
        API.showNotification('Failed: ' + e.message, 'error');
    }
}

