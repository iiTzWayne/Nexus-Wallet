<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <% String pageTitle=(String) request.getAttribute("pageTitle"); if (pageTitle==null) pageTitle="" ; %>
        <header class="page-header">
            <div class="header-left" style="display: flex; align-items: center; gap: 1rem;">
                <button class="icon-btn" id="sidebar-toggle-btn">
                    <span class="material-symbols-outlined">menu</span>
                </button>
                <% if (!pageTitle.isEmpty()) { %>
                    <h2>
                        <%= pageTitle %>
                    </h2>
                    <% } %>
            </div>
            <div class="header-right">
                <div class="header-search" style="position: relative;">
                    <span class="material-symbols-outlined">search</span>
                    <input type="text" id="header-search-input" placeholder="Search transactions, customers..."
                        autocomplete="off" />
                    <!-- Live Search Results Dropdown -->
                    <div id="header-search-results" class="search-results-dropdown" style="display:none;">
                        <!-- Results injected via JS -->
                    </div>
                </div>
                <!-- Notif Container for relative positioning -->
                <div style="position: relative;">
                    <button class="icon-btn" id="header-notif-btn">
                        <span class="material-symbols-outlined">notifications</span>
                        <span class="notif-dot"></span>
                    </button>
                    <!-- Notification Dropdown -->
                    <div id="notif-dropdown" class="notif-dropdown"
                        style="display:none; position:absolute; top:120%; right:0; width:320px; background:white; border-radius:12px; box-shadow:0 10px 25px -5px rgba(0,0,0,0.1), 0 8px 10px -6px rgba(0,0,0,0.1); border:1px solid var(--slate-200); z-index:100; overflow:hidden;">
                        <div
                            style="padding:1rem; border-bottom:1px solid var(--slate-100); display:flex; justify-content:space-between; align-items:center;">
                            <h4
                                style="margin:0; font-family:'Outfit',sans-serif; font-size:1rem; color:var(--slate-900);">
                                Notifications</h4>
                            <span id="mark-all-read-btn"
                                style="font-size:0.75rem; color:var(--primary); font-weight:600; cursor:pointer; transition: opacity 0.2s;"
                                onmouseover="this.style.opacity=0.8" onmouseout="this.style.opacity=1">Mark all as
                                read</span>
                        </div>
                        <div id="notif-list" style="max-height:300px; overflow-y:auto;">
                            <!-- Dynamic notifications will be injected here -->
                        </div>
                        <div
                            style="padding:0.75rem; text-align:center; border-top:1px solid var(--slate-100); background:var(--slate-50);">
                            <a href="#" id="view-all-activity-btn"
                                style="font-size:0.8125rem; font-weight:600; color:var(--slate-700); text-decoration:none; display:block; transition: color 0.2s;"
                                onmouseover="this.style.color='var(--primary)'"
                                onmouseout="this.style.color='var(--slate-700)'">View All Notification</a>
                        </div>
                    </div>
                </div>
            </div>

            <style>
                .notif-dropdown.active {
                    display: block !important;
                    animation: fadeInUp 0.2s ease-out;
                }

                .modal-overlay {
                    position: fixed;
                    inset: 0;
                    background: rgba(0, 0, 0, 0.5);
                    backdrop-filter: blur(4px);
                    display: none;
                    align-items: center;
                    justify-content: center;
                    z-index: 1000;
                }

                .modal-overlay.active {
                    display: flex;
                    animation: fadeIn 0.2s ease;
                }

                .modal-content {
                    background: white;
                    border-radius: 20px;
                    padding: 2rem;
                    width: 100%;
                    max-width: 480px;
                    box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);
                }

                .modal-overlay.active .modal-content {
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

                /* Live Search Styles */
                .search-results-dropdown {
                    position: absolute;
                    top: calc(100% + 12px);
                    left: 0;
                    right: 0;
                    background: rgba(255, 255, 255, 0.95);
                    backdrop-filter: blur(12px);
                    border-radius: 16px;
                    border: 1px solid rgba(226, 232, 240, 0.8);
                    box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
                    z-index: 1000;
                    max-height: 480px;
                    overflow-y: auto;
                    padding: 0.5rem;
                    animation: fadeInUp 0.2s ease-out;
                }

                .search-section-header {
                    padding: 0.75rem 1rem 0.25rem 1rem;
                    font-size: 0.75rem;
                    font-weight: 700;
                    color: var(--slate-400);
                    text-transform: uppercase;
                    letter-spacing: 0.05em;
                }

                .search-result-item {
                    display: flex;
                    align-items: center;
                    gap: 1rem;
                    padding: 0.75rem 1rem;
                    border-radius: 12px;
                    cursor: pointer;
                    transition: all 0.2s;
                    text-decoration: none;
                }

                .search-result-item:hover {
                    background: var(--slate-50);
                }

                .search-result-icon {
                    width: 36px;
                    height: 36px;
                    border-radius: 10px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    flex-shrink: 0;
                }

                .search-result-info {
                    flex-grow: 1;
                    min-width: 0;
                }

                .search-result-title {
                    font-size: 0.875rem;
                    font-weight: 600;
                    color: var(--slate-900);
                    white-space: nowrap;
                    overflow: hidden;
                    text-overflow: ellipsis;
                }

                .search-result-sub {
                    font-size: 0.75rem;
                    color: var(--slate-500);
                    margin-top: 1px;
                }

                .search-result-meta {
                    text-align: right;
                    font-size: 0.8125rem;
                    font-weight: 700;
                    color: var(--slate-900);
                }
            </style>

            <!-- All Activity Modal -->
            <div class="modal-overlay" id="all-activity-modal" style="z-index: 10000;">
                <div class="modal-content" style="max-width: 600px; width: 90%; padding: 0; overflow: hidden;">
                    <div
                        style="padding: 1.25rem 1.5rem; border-bottom: 1px solid var(--slate-100); display: flex; justify-content: space-between; align-items: center; background: white;">
                        <h3
                            style="margin: 0; font-size: 1.125rem; color: var(--slate-900); font-family: 'Outfit', sans-serif;">
                            All Notifications</h3>
                        <button class="icon-btn"
                            onclick="document.getElementById('all-activity-modal').classList.remove('active')"
                            style="background: var(--slate-50); border: none; width: 32px; height: 32px; border-radius: 50%; display: flex; align-items: center; justify-content: center; cursor: pointer; color: var(--slate-500); transition: all 0.2s;">
                            <span class="material-symbols-outlined" style="font-size: 20px;">close</span>
                        </button>
                    </div>
                    <div id="all-activity-list"
                        style="max-height: 60vh; overflow-y: auto; background: var(--slate-50);">
                        <div style="padding:3rem;text-align:center;color:var(--slate-500);">
                            <span class="material-symbols-outlined"
                                style="font-size: 32px; opacity: 0.5; margin-bottom: 0.5rem; display: block;">hourglass_empty</span>
                            Loading...
                        </div>
                    </div>
                </div>
            </div>

            <!-- Notification Details Modal -->
            <div class="modal-overlay" id="notif-details-modal" style="z-index: 10001;">
                <div class="modal-content" style="max-width: 400px; width: 90%; padding: 0; overflow: hidden;">
                    <div
                        style="padding: 1rem 1.5rem; border-bottom: 1px solid var(--slate-100); display: flex; justify-content: space-between; align-items: center; background: white;">
                        <h3
                            style="margin: 0; font-size: 1rem; color: var(--slate-900); font-family: 'Outfit', sans-serif;">
                            Notification Details</h3>
                        <button class="icon-btn"
                            onclick="document.getElementById('notif-details-modal').classList.remove('active')"
                            style="background: var(--slate-50); border: none; width: 32px; height: 32px; border-radius: 50%; display: flex; align-items: center; justify-content: center; cursor: pointer; color: var(--slate-500); transition: all 0.2s;">
                            <span class="material-symbols-outlined" style="font-size: 20px;">close</span>
                        </button>
                    </div>
                    <div id="notif-details-body" style="padding: 1.5rem; background: white;">
                        <!-- Injected via JS -->
                    </div>
                </div>
            </div>
            <!-- Confirmation Modal -->
            <div class="modal-overlay" id="confirm-modal" style="z-index: 10002;">
                <div class="modal-content" style="max-width: 400px; width: 90%; padding: 2rem; text-align: center;">
                    <div id="confirm-icon-container"
                        style="width: 64px; height: 64px; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 1.5rem auto;">
                        <span class="material-symbols-outlined" id="confirm-icon" style="font-size: 32px;">help</span>
                    </div>
                    <h3 id="confirm-title"
                        style="margin: 0 0 0.5rem 0; font-size: 1.25rem; color: var(--slate-900); font-family: 'Outfit', sans-serif; font-weight: 700;">
                        Confirm Action</h3>
                    <p id="confirm-message"
                        style="margin: 0 0 2rem 0; font-size: 0.9375rem; color: var(--slate-500); line-height: 1.5;">Are
                        you sure you want to proceed with this action?</p>
                    <div style="display: flex; gap: 1rem;">
                        <button class="btn btn-outline btn-full" onclick="closeConfirmModal()">Cancel</button>
                        <button class="btn btn-primary btn-full" id="confirm-proceed-btn">Yes, Proceed</button>
                    </div>
                </div>
            </div>
        </header>