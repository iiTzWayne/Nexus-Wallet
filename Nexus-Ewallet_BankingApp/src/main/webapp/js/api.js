/**
 * Nexus Wallet — API Service Layer
 * Handles all communication with the NexusWalletAPI
 */
const API = (() => {
    // === Configuration ===
    const BASE_URL = 'http://localhost:5041/api'; // Change to match your API port

    // === Session Helpers ===
    function getToken() { return sessionStorage.getItem('nexus_token'); }
    function setToken(token) { sessionStorage.setItem('nexus_token', token); }
    function clearToken() { sessionStorage.removeItem('nexus_token'); }

    function getUserInfo() {
        const data = sessionStorage.getItem('nexus_user');
        return data ? JSON.parse(data) : null;
    }
    function setUserInfo(user) { sessionStorage.setItem('nexus_user', JSON.stringify(user)); }
    function clearUserInfo() { sessionStorage.removeItem('nexus_user'); }

    function isLoggedIn() { return !!getToken(); }

    // === Core Fetch Wrapper ===
    async function apiCall(endpoint, method = 'GET', body = null) {
        const headers = { 'Content-Type': 'application/json' };
        const token = getToken();
        if (token) headers['Authorization'] = 'Bearer ' + token;

        const options = { method, headers };
        if (body) options.body = JSON.stringify(body);

        try {
            const response = await fetch(BASE_URL + endpoint, options);
            const text = await response.text();
            let data;
            try { data = JSON.parse(text); } catch { data = { message: text }; }

            if (!response.ok) {
                // Try to extract a meaningful error message
                let errorMsg = data.message || data.Message;

                // Handle ASP.NET Validation errors (errors: { Field: ["Msg"] })
                if (!errorMsg && data.errors) {
                    const firstField = Object.keys(data.errors)[0];
                    if (firstField && data.errors[firstField].length > 0) {
                        errorMsg = data.errors[firstField][0];
                    }
                }

                throw new Error(errorMsg || `API Error ${response.status}`);
            }
            return data;
        } catch (error) {
            console.error('API Call failed:', endpoint, error);
            throw error;
        }
    }

    // === Auth ===
    async function login(emailOrUsername, password) {
        const data = await apiCall('/Auth/login', 'POST', { emailOrUsername, password });
        setToken(data.token);
        setUserInfo({
            userID: data.userID,
            username: data.username,
            email: data.email,
            phoneNumber: data.phoneNumber,
            role: data.role,
            isActive: data.isActive,
            status: data.status
        });
        return data;
    }

    async function register(username, email, password, phoneNumber, role = 'Customer') {
        return apiCall('/Auth/register', 'POST', { username, email, password, phoneNumber, role });
    }

    async function sendOTP(email, purpose) {
        return apiCall('/Auth/send-otp', 'POST', { email, purpose });
    }

    async function verifyOTP(email, otp) {
        return apiCall('/Auth/verify-otp', 'POST', { email, otp });
    }

    async function resetPassword(email, otp, newPassword) {
        return apiCall('/Auth/reset-password', 'POST', { email, otp, newPassword });
    }

    function logout(contextPath) {
        const user = getUserInfo();
        const isMerchant = user && user.role === 'Merchant';
        const isAdmin = user && user.role === 'Admin';
        clearToken();
        clearUserInfo();
        if (isMerchant) {
            window.location.href = (contextPath || '') + '/merchant-login.jsp';
        } else if (isAdmin) {
            window.location.href = (contextPath || '') + '/admin/login.jsp';
        } else {
            window.location.href = (contextPath || '') + '/login.jsp';
        }
    }

    // === Wallet ===
    async function getBalance() { return apiCall('/Wallet/balance'); }
    async function topUp(amount) { return apiCall('/Wallet/topup', 'POST', { amount }); }
    async function sendMoney(recipientIdentifier, amount, description) {
        return apiCall('/Wallet/send', 'POST', { recipientIdentifier, amount, description });
    }
    async function setSpendingLimit(limit) {
        return apiCall('/Wallet/set-spending-limit', 'POST', { limit });
    }
    async function convertCurrency(toCurrency) {
        return apiCall('/Wallet/convert-currency', 'POST', { toCurrency });
    }
    async function getTransactions() { return apiCall('/Wallet/transactions'); }

    // === Profile ===
    async function updateProfile(username, email, phoneNumber) {
        const data = await apiCall('/Auth/update-profile', 'PUT', { username, email, phoneNumber });
        // Update sessionStorage with new data and token
        setToken(data.token);
        setUserInfo({
            userID: data.userID,
            username: data.username,
            email: data.email,
            phoneNumber: data.phoneNumber,
            role: data.role,
            isActive: data.isActive,
            status: data.status
        });
        return data;
    }

    // === Support ===
    async function createTicket(subject, message) {
        return apiCall('/Support/create-ticket', 'POST', { subject, message });
    }
    async function getMyTickets() { return apiCall('/Support/my-tickets'); }
    async function getTicket(ticketId) { return apiCall('/Support/ticket/' + ticketId); }
    async function sendMessage(ticketId, message) {
        return apiCall('/Support/ticket/' + ticketId + '/message', 'POST', { message });
    }
    async function sendAutoReply(ticketId, message) {
        return apiCall('/Support/ticket/' + ticketId + '/auto-reply', 'POST', { message });
    }

    // === Admin ===
    async function getDashboardStats() { return apiCall('/Admin/dashboard'); }
    async function getAllUsers() { return apiCall('/Admin/users'); }
    async function getUser(userId) { return apiCall('/Admin/users/' + userId); }
    async function toggleUserStatus(userId) { return apiCall('/Admin/users/' + userId + '/toggle-status', 'POST'); }
    async function getUserTransactions(userId) { return apiCall('/Admin/users/' + userId + '/transactions'); }
    async function getAllMerchants() { return apiCall('/Admin/merchants'); }
    async function toggleMerchantStatus(userId) { return apiCall('/Admin/merchants/' + userId + '/toggle-status', 'POST'); }
    async function getAllTickets() { return apiCall('/Admin/support/tickets'); }
    async function getAdminTicket(ticketId) { return apiCall('/Admin/support/tickets/' + ticketId); }
    async function assignTicket(ticketId, agentId) { return apiCall('/Admin/support/tickets/' + ticketId + '/assign/' + agentId, 'POST'); }
    async function closeTicket(ticketId) { return apiCall('/Admin/support/tickets/' + ticketId + '/close', 'POST'); }
    async function adminSendMessage(ticketId, senderID, message) { return apiCall('/Admin/support/tickets/' + ticketId + '/message', 'POST', { senderID, message }); }
    async function getAllTransactions() { return apiCall('/Admin/transactions'); }

    // === Virtual Cards ===
    async function getCards() { return apiCall('/Customer/cards'); }
    async function createCard(req) { return apiCall('/Customer/cards', 'POST', req); }
    async function editCard(id, req) { return apiCall('/Customer/cards/' + id, 'PUT', req); }
    async function deleteCard(id) { return apiCall('/Customer/cards/' + id, 'DELETE'); }
    async function toggleCardFreeze(id) { return apiCall('/Customer/cards/' + id + '/freeze', 'POST'); }
    async function updateCardLimit(id, dailyLimit) { return apiCall('/Customer/cards/' + id + '/limit', 'POST', { dailyLimit }); }

    // === Merchant ===
    async function getMerchantProfile() { return apiCall('/Merchant/profile'); }
    async function getMerchantBalance() { return apiCall('/Merchant/balance'); }
    async function getMerchantTransactions() { return apiCall('/Merchant/transactions'); }
    async function getPaymentCodes() { return apiCall('/Merchant/payment-codes'); }
    async function createPaymentCode(amount, description, expiresInMinutes) {
        return apiCall('/Merchant/create-payment-code', 'POST', { amount, description, expiresInMinutes });
    }
    async function merchantWithdraw(amount, bankName, accountNumber, description) {
        return apiCall('/Merchant/withdraw', 'POST', { amount, bankName, accountNumber, description });
    }

    // === Payment Codes (Customer) ===
    async function verifyPaymentCode(code) {
        return apiCall('/Payment/' + encodeURIComponent(code));
    }
    async function processPaymentCode(paymentCode, userId) {
        return apiCall('/Payment/process', 'POST', { paymentCode, userId });
    }

    // === Utility & Auth Guards ===
    function requireAuth(allowedRole = null) {
        if (!isLoggedIn()) {
            logout();
            return false;
        }
        if (allowedRole) {
            const user = getUserInfo();
            if (!user || user.role !== allowedRole) {
                showNotification('Unauthorized Access', 'error');
                window.location.href = BASE_URL.replace('/api', '') + `/${user ? user.role.toLowerCase() : 'customer'}/dashboard.jsp`;
                return false;
            }
        }
        return true;
    }

    // UI Helpers

    function formatDate(dateStr) {
        if (!dateStr) return 'N/A';
        const d = new Date(dateStr);
        return d.toLocaleDateString() + ' ' + d.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
    }

    function setLoading(btn, isLoading, originalText = '') {
        if (!btn) return;
        if (isLoading) {
            btn.disabled = true;
            btn.innerHTML = `<span class="material-symbols-outlined" style="animation: spin 1s linear infinite; margin-right: 8px;">autorenew</span> Please wait...`;
        } else {
            btn.disabled = false;
            btn.innerHTML = originalText;
        }
    }

    function showNotification(message, type = 'info') {
        if (type === 'error') console.error(message);

        let container = document.getElementById('nexus-toast-container');
        if (!container) {
            container = document.createElement('div');
            container.id = 'nexus-toast-container';
            container.style.position = 'fixed';
            container.style.bottom = '24px';
            container.style.right = '24px';
            container.style.zIndex = '99999';
            container.style.display = 'flex';
            container.style.flexDirection = 'column';
            container.style.gap = '12px';
            document.body.appendChild(container);

            const style = document.createElement('style');
            style.textContent = `
                @keyframes slideInRight {
                    from { transform: translateX(100%); opacity: 0; }
                    to { transform: translateX(0); opacity: 1; }
                }
                @keyframes fadeOutDown {
                    from { opacity: 1; transform: translateY(0); }
                    to { opacity: 0; transform: translateY(20px); }
                }
                .nexus-toast {
                    animation: slideInRight 0.4s cubic-bezier(0.16, 1, 0.3, 1) forwards;
                    background: rgba(255, 255, 255, 0.95);
                    backdrop-filter: blur(10px);
                    border-left: 4px solid #3b82f6;
                    box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 8px 10px -6px rgba(0, 0, 0, 0.1), 0 0 0 1px rgba(0,0,0,0.05);
                    border-radius: 12px;
                    padding: 16px 20px;
                    display: flex;
                    align-items: flex-start;
                    gap: 14px;
                    min-width: 320px;
                    max-width: 420px;
                    font-family: 'Outfit', 'Inter', sans-serif;
                    position: relative;
                }
                .nexus-toast.error { border-left-color: #ef4444; }
                .nexus-toast.success { border-left-color: #10b981; }
                .nexus-toast.warning { border-left-color: #f59e0b; }
                
                .nexus-toast-icon {
                    flex-shrink: 0;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    width: 28px;
                    height: 28px;
                    border-radius: 50%;
                    margin-top: 2px;
                }
                .nexus-toast.info .nexus-toast-icon { color: #3b82f6; background: #eff6ff; }
                .nexus-toast.error .nexus-toast-icon { color: #ef4444; background: #fef2f2; }
                .nexus-toast.success .nexus-toast-icon { color: #10b981; background: #ecfdf5; }
                .nexus-toast.warning .nexus-toast-icon { color: #f59e0b; background: #fffbeb; }

                .nexus-toast-content {
                    flex-grow: 1;
                }
                .nexus-toast-title {
                    font-weight: 700;
                    font-size: 0.9375rem;
                    color: #111827;
                    margin-bottom: 4px;
                }
                .nexus-toast-message {
                    font-size: 0.875rem;
                    color: #4b5563;
                    line-height: 1.4;
                }
                .nexus-toast-close {
                    background: transparent;
                    border: none;
                    color: #9ca3af;
                    cursor: pointer;
                    padding: 4px;
                    border-radius: 6px;
                    display: flex;
                    transition: all 0.2s;
                    margin-top: -2px;
                    margin-right: -4px;
                }
                .nexus-toast-close:hover {
                    background: #f3f4f6;
                    color: #4b5563;
                }
            `;
            document.head.appendChild(style);
        }

        const toast = document.createElement('div');
        toast.className = `nexus-toast ${type}`;

        let iconName = 'info';
        let defaultTitle = 'Information';
        if (type === 'error') { iconName = 'error'; defaultTitle = 'Error'; }
        if (type === 'success') { iconName = 'check_circle'; defaultTitle = 'Success'; }
        if (type === 'warning') { iconName = 'warning'; defaultTitle = 'Warning'; }

        toast.innerHTML = `
            <div class="nexus-toast-icon">
                <span class="material-symbols-outlined" style="font-size: 20px;">${iconName}</span>
            </div>
            <div class="nexus-toast-content">
                <div class="nexus-toast-title">${defaultTitle}</div>
                <div class="nexus-toast-message">${message}</div>
            </div>
            <button class="nexus-toast-close">
                <span class="material-symbols-outlined" style="font-size: 18px;">close</span>
            </button>
        `;

        container.appendChild(toast);

        const closeBtn = toast.querySelector('.nexus-toast-close');

        const removeToast = () => {
            toast.style.animation = 'fadeOutDown 0.3s ease-in forwards';
            setTimeout(() => {
                if (toast.parentElement) toast.remove();
            }, 300);
        };

        closeBtn.addEventListener('click', removeToast);
        setTimeout(removeToast, 5000);
    }

    function formatCurrency(amount) {
        return 'RM ' + Number(amount || 0).toLocaleString('en-US', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
    }

    // === Generic CRUD Helpers for compatibility ===
    async function get(url) { return apiCall(url.replace(BASE_URL, ''), 'GET'); }
    async function post(url, data) { return apiCall(url.replace(BASE_URL, ''), 'POST', data); }
    async function put(url, data) { return apiCall(url.replace(BASE_URL, ''), 'PUT', data); }
    async function del(url) { return apiCall(url.replace(BASE_URL, ''), 'DELETE'); }

    // === Public API ===
    return {
        BASE_URL, baseUrl: BASE_URL, getToken, getUserInfo, getUser: getUserInfo, isLoggedIn, requireAuth,
        get, post, put, delete: del,
        login, register, sendOTP, verifyOTP, resetPassword, logout,
        formatDate, setLoading, showNotification, formatCurrency,
        getBalance, topUp, sendMoney, setSpendingLimit, convertCurrency, getTransactions,
        updateProfile,
        createTicket, getMyTickets, getTicket, sendMessage, sendAutoReply,
        getDashboardStats, getAllUsers, getUser, toggleUserStatus, getUserTransactions,
        getAllMerchants, toggleMerchantStatus,
        getAllTickets, getAdminTicket, assignTicket, closeTicket, adminSendMessage, getAllTransactions,
        getCards, createCard, editCard, deleteCard, toggleCardFreeze, updateCardLimit,
        getMerchantProfile, getMerchantBalance, getMerchantTransactions, getPaymentCodes, createPaymentCode, merchantWithdraw,
        verifyPaymentCode, processPaymentCode
    };
})();
