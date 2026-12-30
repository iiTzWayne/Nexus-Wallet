// Merchant-specific API and UI Logic
const MerchantAPI = {
    // Endpoints based on MerchantController.cs
    endpoints: {
        profile: '/Merchant/profile',
        balance: '/Merchant/balance',
        transactions: '/Merchant/transactions',
        paymentCodes: '/Merchant/payment-codes',
        createPaymentCode: '/Merchant/create-payment-code',
        withdraw: '/Merchant/withdraw'
    },

    // --- DASHBOARD LOADERS ---
    async initDashboard() {
        this.loadSidebarProfile();

        try {
            // Load balance
            const balanceData = await API.get(this.endpoints.balance);
            document.getElementById('balance-amount').textContent = API.formatCurrency(balanceData.availableBalance);

            // Load dashboard summary data (simplification for MVP; ideally backend provides this)
            const txData = await API.get(this.endpoints.transactions);
            const today = new Date().toISOString().split('T')[0];

            let todaySales = 0;
            let txCount = txData.length;

            const recentTxList = document.getElementById('recent-transactions');
            recentTxList.innerHTML = ''; // clear skeletons

            txData.forEach((tx, index) => {
                // Calculate today's sales
                const txDate = tx.timestamp || tx.transactionDate || '';
                const txType = tx.type || tx.transactionType || '';
                if (txDate.startsWith(today) && (txType === 'Payment' || txType === 'Received' || txType === 'PAYMENT_RECEIVED')) {
                    todaySales += tx.amount;
                }

                // Render top 5 transactions
                if (index < 5) {
                    const txTypeVal = tx.type || tx.transactionType || '';
                    const isPositive = txTypeVal === 'Payment' || txTypeVal === 'Received' || txTypeVal === 'TopUp' || txTypeVal === 'PAYMENT_RECEIVED';
                    const icon = isPositive ? 'arrow_downward' : 'arrow_upward';
                    const color = isPositive ? 'var(--success)' : 'var(--text-primary)';
                    const sign = isPositive ? '+' : '-';

                    recentTxList.innerHTML += `
                        <div class="tx-item">
                            <div class="tx-icon-bg" style="background: ${isPositive ? 'rgba(16, 185, 129, 0.1)' : 'var(--surface)'}; color: ${color}">
                                <span class="material-symbols-outlined">${icon}</span>
                            </div>
                            <div class="tx-details">
                                <div class="tx-title">${tx.description || txTypeVal}</div>
                                <div class="tx-date">${API.formatDate(tx.timestamp || tx.transactionDate)}</div>
                            </div>
                            <div class="tx-amount" style="color: ${color}">
                                ${sign}${API.formatCurrency(tx.amount)}
                            </div>
                        </div>
                    `;
                }
            });

            if (txData.length === 0) {
                recentTxList.innerHTML = `<div style="text-align:center; padding:1rem; color:var(--text-secondary)">No recent transactions found.</div>`;
            }

            document.getElementById('today-sales').textContent = API.formatCurrency(todaySales);
            document.getElementById('total-txCount').textContent = txCount;

        } catch (error) {
            console.error('Failed to load dashboard data:', error);
            API.showNotification('Failed to load dashboard data.', 'error');
        }
    },

    // --- SIDEBAR PROFILE LOADER ---
    async loadSidebarProfile() {
        try {
            const profile = await API.get(this.endpoints.profile);
            const user = API.getUserInfo();

            const name = profile.businessName || user.username || 'Merchant';
            const initial = name.charAt(0).toUpperCase();

            document.getElementById('sidebar-user-name').textContent = name;
            document.getElementById('sidebar-user-sub').textContent = user.email || 'Merchant Account';

            const avatarEl = document.getElementById('sidebar-avatar-initials');
            if (avatarEl) {
                // Only use profileImageUrl if it's a valid data URI or http(s) URL
                const imgUrl = profile.profileImageUrl;
                const isValidImg = imgUrl && typeof imgUrl === 'string' && imgUrl.trim().length > 10
                    && (imgUrl.startsWith('data:image/') || imgUrl.startsWith('http://') || imgUrl.startsWith('https://'));
                if (isValidImg) {
                    avatarEl.textContent = '';
                    avatarEl.style.background = `url(${imgUrl}) center / cover no-repeat`;
                    avatarEl.style.borderRadius = '50%';
                } else {
                    avatarEl.textContent = initial;
                    avatarEl.style.background = 'var(--primary)';
                }
            }

            const welcomeName = document.getElementById('welcome-name');
            if (welcomeName) welcomeName.textContent = name;

        } catch (error) {
            console.error('Failed to load profile for sidebar', error);
        }
    },

    // --- PAYMENT CODES ---
    async loadPaymentCodes() {
        this.loadSidebarProfile();
        try {
            const codes = await API.get(this.endpoints.paymentCodes);
            const tbody = document.querySelector('#paymentCodesTable tbody');
            tbody.innerHTML = '';

            if (codes.length === 0) {
                tbody.innerHTML = `<tr><td colspan="5" style="text-align:center; padding: 2rem;">No payment codes generated yet.</td></tr>`;
                return;
            }

            codes.forEach(code => {
                const statusColor = code.status === 'ACTIVE' ? 'var(--success)' : (code.status === 'USED' ? 'var(--text-secondary)' : 'var(--danger)');
                tbody.innerHTML += `
                    <tr>
                        <td style="font-family:monospace; font-weight:bold; letter-spacing:1px">${code.code}</td>
                        <td style="font-weight:600">${API.formatCurrency(code.amount)}</td>
                        <td>${code.description || '-'}</td>
                        <td><span class="badge" style="background: ${statusColor}20; color: ${statusColor}; padding: 0.25rem 0.5rem; border-radius: 4px; font-size: 0.75rem; font-weight: 600;">${code.status}</span></td>
                        <td>${API.formatDate(code.expiresAt)}</td>
                    </tr>
                `;
            });
        } catch (error) {
            console.error('Failed to load payment codes:', error);
            API.showNotification('Failed to load payment codes.', 'error');
        }
    },

    async createPaymentCode() {
        const btn = document.getElementById('createCodeBtn');
        const originalText = btn.innerHTML;
        API.setLoading(btn, true);

        const request = {
            amount: parseFloat(document.getElementById('amount').value),
            description: document.getElementById('description').value,
            expiresInMinutes: parseInt(document.getElementById('expiresInMinutes').value)
        };

        try {
            const response = await API.post(this.endpoints.createPaymentCode, request);
            API.showNotification('Payment code created successfully', 'success');

            // Show result block
            document.getElementById('createPaymentCodeForm').reset();
            const resultDiv = document.getElementById('paymentCodeResult');
            resultDiv.style.display = 'block';
            document.getElementById('generatedCode').innerText = response.code;

            // Refresh table
            this.loadPaymentCodes();
        } catch (error) {
            API.showNotification(error.message || 'Failed to create payment code', 'error');
        } finally {
            API.setLoading(btn, false, originalText);
        }
    },

    // --- WITHDRAWALS ---
    async initWithdraw() {
        this.loadSidebarProfile();
        try {
            const balanceData = await API.get(this.endpoints.balance);
            document.getElementById('available-balance').textContent = API.formatCurrency(balanceData.availableBalance);
            // Set max on amount input
            document.getElementById('amount').max = balanceData.availableBalance;
        } catch (error) {
            console.error('Failed to load balance:', error);
            API.showNotification('Failed to load balance.', 'error');
        }
    },

    async withdraw() {
        const btn = document.getElementById('withdrawBtn');
        const originalText = btn.innerHTML;
        API.setLoading(btn, true);

        const request = {
            amount: parseFloat(document.getElementById('amount').value),
            bankName: document.getElementById('bankName').value,
            accountNumber: document.getElementById('accountNumber').value,
            description: `Withdrawal to ${document.getElementById('bankName').value}`
        };

        try {
            const response = await API.post(this.endpoints.withdraw, request);
            API.showNotification('Withdrawal requested successfully', 'success');
            document.getElementById('withdrawForm').reset();

            // Refresh balance
            this.initWithdraw();

            // Redirect to transactions after short delay
            setTimeout(() => {
                window.location.href = `${API.baseUrl.replace('/api', '')}/merchant/transactions.jsp`;
            }, 1500);

        } catch (error) {
            API.showNotification(error.message || 'Failed to process withdrawal', 'error');
        } finally {
            API.setLoading(btn, false, originalText);
        }
    },

    // --- TRANSACTIONS ---
    allTransactions: [],

    async loadTransactions() {
        this.loadSidebarProfile();
        try {
            this.allTransactions = await API.get(this.endpoints.transactions);
            this.renderTransactions(this.allTransactions);
        } catch (error) {
            console.error('Failed to load transactions:', error);
            API.showNotification('Failed to load transactions.', 'error');
            document.querySelector('#transactionsBody').innerHTML = `<tr><td colspan="6" style="text-align:center; color:var(--danger)">Failed to load transactions.</td></tr>`;
        }
    },

    filterTransactions() {
        const searchTerm = document.getElementById('searchTx').value.toLowerCase();
        const typeFilter = document.getElementById('typeFilter').value;

        const filtered = this.allTransactions.filter(tx => {
            const txType = tx.type || tx.transactionType || '';
            const txId = String(tx.transactionID || tx.referenceNumber || '');
            const matchesSearch = txId.toLowerCase().includes(searchTerm) ||
                tx.description?.toLowerCase().includes(searchTerm) ||
                (tx.otherParty || '').toLowerCase().includes(searchTerm);
            const matchesType = typeFilter === 'ALL' || txType === typeFilter;
            return matchesSearch && matchesType;
        });

        this.renderTransactions(filtered);
    },

    renderTransactions(transactions) {
        const tbody = document.getElementById('transactionsBody');
        const noData = document.getElementById('noDataMessage');
        const table = document.getElementById('transactionsTable');

        tbody.innerHTML = '';

        if (transactions.length === 0) {
            table.style.display = 'none';
            noData.style.display = 'block';
            return;
        }

        table.style.display = 'table';
        noData.style.display = 'none';

        transactions.forEach(tx => {
            const txType = tx.type || tx.transactionType || 'UNKNOWN';
            const txDate = tx.timestamp || tx.transactionDate || new Date().toISOString();
            const txRef = tx.transactionID || tx.referenceNumber || '-';
            const isPositive = txType === 'Payment' || txType === 'Received' || txType === 'TopUp' || txType === 'PAYMENT_RECEIVED';
            const color = isPositive ? 'var(--success)' : 'var(--text-primary)';
            const sign = isPositive ? '+' : '-';
            const stRaw = (tx.status || 'Completed').toLowerCase();
            const statusColor = stRaw === 'completed' || stRaw === 'success' ? 'var(--success)' : (stRaw === 'pending' ? 'var(--warning)' : 'var(--danger)');

            tbody.innerHTML += `
                <tr>
                    <td>
                        <div style="font-weight:600">${new Date(txDate).toLocaleDateString()}</div>
                        <div style="font-size:0.75rem; color:var(--text-secondary)">${new Date(txDate).toLocaleTimeString()}</div>
                    </td>
                    <td style="font-family:monospace; font-size:0.875rem">#${txRef}</td>
                    <td>
                        <span style="display:inline-flex;align-items:center;background:var(--surface-hover);padding:0.25rem 0.5rem;border-radius:4px;font-size:0.75rem;font-weight:600;">
                            <span class="material-symbols-outlined" style="font-size:1rem;margin-right:0.25rem;color:${isPositive ? 'var(--success)' : 'inherit'}">
                                ${isPositive ? 'arrow_downward' : 'arrow_upward'}
                            </span>
                            ${txType.replace('_', ' ')}
                        </span>
                    </td>
                    <td>${tx.description || tx.otherParty || '-'}</td>
                    <td style="font-weight:700; color:${color}">${sign}${API.formatCurrency(tx.amount)}</td>
                    <td>
                        <span class="badge" style="background: ${statusColor}20; color: ${statusColor}; padding: 0.25rem 0.5rem; border-radius: 4px; font-size: 0.75rem; font-weight: 600;">
                            ${tx.status || 'Completed'}
                        </span>
                    </td>
                </tr>
            `;
        });
    },

    // --- SETTINGS (PROFILE) ---
    async loadProfile() {
        this.loadSidebarProfile();
        try {
            const profile = await API.get(this.endpoints.profile);
            const user = API.getUserInfo();

            const name = profile.businessName || user.username || 'Merchant';
            const initial = name.charAt(0).toUpperCase();

            document.getElementById('settings-avatar').textContent = initial;
            document.getElementById('settings-name').textContent = name;
            document.getElementById('settings-email').textContent = user.email || '-';

            document.getElementById('settings-business-name').textContent = profile.businessName || '-';
            document.getElementById('settings-registration-number').textContent = profile.registrationNumber || '-';
            document.getElementById('settings-mcc').textContent = profile.merchantCategoryCode || '-';
            document.getElementById('settings-address').textContent = profile.businessAddress || '-';

        } catch (error) {
            console.error('Failed to load settings profile:', error);
            API.showNotification('Failed to load profile details.', 'error');
        }
    }
};
