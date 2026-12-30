import React, { useState } from 'react';

export default function Settings() {
  const [activeTab, setActiveTab] = useState('profile');

  const tabs = [
    { id: 'profile', label: 'Profile', icon: 'person' },
    { id: 'security', label: 'Security', icon: 'lock' },
    { id: 'notifications', label: 'Notifications', icon: 'notifications' },
    { id: 'preferences', label: 'Preferences', icon: 'tune' },
  ];

  return (
    <div className="flex flex-1 flex-col overflow-hidden bg-background-light">
      <header className="flex h-16 items-center justify-between border-b border-slate-200 bg-white px-6 py-3 shrink-0">
        <div className="flex items-center gap-4">
          <button className="lg:hidden text-slate-600">
            <span className="material-symbols-outlined">menu</span>
          </button>
          <h2 className="text-lg font-bold text-slate-900 hidden sm:block">Settings</h2>
        </div>
        <div className="flex items-center gap-4">
          <button className="relative flex h-10 w-10 items-center justify-center rounded-full bg-slate-100 text-slate-600 hover:bg-slate-200 transition-colors">
            <span className="material-symbols-outlined text-[20px]">notifications</span>
          </button>
          <button className="flex h-10 w-10 items-center justify-center rounded-full bg-slate-100 text-slate-600 hover:bg-slate-200 transition-colors">
            <span className="material-symbols-outlined text-[20px]">account_circle</span>
          </button>
        </div>
      </header>
      
      <main className="flex-1 overflow-y-auto p-4 md:p-8">
        <div className="mx-auto max-w-6xl flex flex-col md:flex-row gap-8">
          {/* Sidebar Tabs */}
          <div className="w-full md:w-64 shrink-0">
            <h1 className="text-2xl font-bold text-slate-900 mb-6">Settings</h1>
            <nav className="flex flex-col gap-1">
              {tabs.map(tab => (
                <button
                  key={tab.id}
                  onClick={() => setActiveTab(tab.id)}
                  className={`flex items-center gap-3 px-4 py-3 rounded-lg text-sm font-medium transition-colors text-left ${
                    activeTab === tab.id 
                      ? 'bg-primary/10 text-primary' 
                      : 'text-slate-600 hover:bg-slate-50 hover:text-slate-900'
                  }`}
                >
                  <span className={`material-symbols-outlined text-[20px] ${activeTab === tab.id ? 'fill' : ''}`}>{tab.icon}</span>
                  {tab.label}
                </button>
              ))}
            </nav>
          </div>

          {/* Content Area */}
          <div className="flex-1">
            {activeTab === 'profile' && (
              <div className="flex flex-col gap-6">
                <div className="rounded-2xl bg-white shadow-sm border border-slate-200 p-6">
                  <h2 className="text-lg font-bold text-slate-900 mb-6">Personal Information</h2>
                  
                  <div className="flex items-center gap-6 mb-8">
                    <div className="relative">
                      <div className="h-24 w-24 overflow-hidden rounded-full bg-slate-200 border-4 border-white shadow-md">
                        <div className="h-full w-full bg-cover bg-center" style={{ backgroundImage: 'url("https://lh3.googleusercontent.com/aida-public/AB6AXuDT1kUcdJoCncO8NH2VlWNtYpqrupFB8fVMk063eWkVK4B2Veigd6A4JD4JZLGJSGwajDLghxEIiM1xpzaoyHqMCXEjvxv2evMa1OvE0U3ZlKZvfEIjHsXTHgxj0KV6Xo0dZuubN2hIY4yRju9jpTywZC17mO64MLfHI_Shru7HvkyQLZQg8Rimu-c4Y6dI5Kozkepgah1OrF_tVjVBEzOL1fzVUuhtg3DK7VcAcLbiaSmB1ytfPVj_U976GwKaKk126uF_ShzTHLOJ")' }}></div>
                      </div>
                      <button className="absolute bottom-0 right-0 flex h-8 w-8 items-center justify-center rounded-full bg-primary text-white shadow-sm hover:bg-blue-700 transition-colors border-2 border-white">
                        <span className="material-symbols-outlined text-[16px]">edit</span>
                      </button>
                    </div>
                    <div>
                      <h3 className="text-xl font-bold text-slate-900">Alex Morgan</h3>
                      <p className="text-sm text-slate-500">Premium Member</p>
                    </div>
                  </div>

                  <form className="grid grid-cols-1 gap-6 sm:grid-cols-2">
                    <div className="flex flex-col gap-2">
                      <label className="text-sm font-medium text-slate-700">First Name</label>
                      <input type="text" defaultValue="Alex" className="rounded-lg border border-slate-200 bg-slate-50 px-4 py-2.5 text-sm text-slate-900 focus:border-primary focus:ring-1 focus:ring-primary outline-none transition-all" />
                    </div>
                    <div className="flex flex-col gap-2">
                      <label className="text-sm font-medium text-slate-700">Last Name</label>
                      <input type="text" defaultValue="Morgan" className="rounded-lg border border-slate-200 bg-slate-50 px-4 py-2.5 text-sm text-slate-900 focus:border-primary focus:ring-1 focus:ring-primary outline-none transition-all" />
                    </div>
                    <div className="flex flex-col gap-2">
                      <label className="text-sm font-medium text-slate-700">Email Address</label>
                      <input type="email" defaultValue="alex.morgan@example.com" className="rounded-lg border border-slate-200 bg-slate-50 px-4 py-2.5 text-sm text-slate-900 focus:border-primary focus:ring-1 focus:ring-primary outline-none transition-all" />
                    </div>
                    <div className="flex flex-col gap-2">
                      <label className="text-sm font-medium text-slate-700">Phone Number</label>
                      <input type="tel" defaultValue="+1 (555) 123-4567" className="rounded-lg border border-slate-200 bg-slate-50 px-4 py-2.5 text-sm text-slate-900 focus:border-primary focus:ring-1 focus:ring-primary outline-none transition-all" />
                    </div>
                    <div className="sm:col-span-2 flex flex-col gap-2">
                      <label className="text-sm font-medium text-slate-700">Address</label>
                      <input type="text" defaultValue="123 Financial District, Suite 400, New York, NY 10004" className="rounded-lg border border-slate-200 bg-slate-50 px-4 py-2.5 text-sm text-slate-900 focus:border-primary focus:ring-1 focus:ring-primary outline-none transition-all" />
                    </div>
                  </form>
                  
                  <div className="mt-8 flex justify-end gap-3 border-t border-slate-100 pt-6">
                    <button className="rounded-lg px-5 py-2.5 text-sm font-bold text-slate-600 hover:bg-slate-50 transition-colors">Cancel</button>
                    <button className="rounded-lg bg-primary px-5 py-2.5 text-sm font-bold text-white shadow-sm hover:bg-blue-700 transition-colors">Save Changes</button>
                  </div>
                </div>
              </div>
            )}

            {activeTab === 'security' && (
              <div className="flex flex-col gap-6">
                <div className="rounded-2xl bg-white shadow-sm border border-slate-200 p-6">
                  <h2 className="text-lg font-bold text-slate-900 mb-6">Security Settings</h2>
                  
                  <div className="flex flex-col gap-6">
                    <div className="flex items-center justify-between border-b border-slate-100 pb-6">
                      <div>
                        <h3 className="font-semibold text-slate-900">Change Password</h3>
                        <p className="text-sm text-slate-500">Update your password to keep your account secure.</p>
                      </div>
                      <button className="rounded-lg border border-slate-200 bg-white px-4 py-2 text-sm font-bold text-slate-700 hover:bg-slate-50 transition-colors">
                        Update
                      </button>
                    </div>

                    <div className="flex items-center justify-between border-b border-slate-100 pb-6">
                      <div>
                        <h3 className="font-semibold text-slate-900">Two-Factor Authentication (2FA)</h3>
                        <p className="text-sm text-slate-500">Add an extra layer of security to your account.</p>
                      </div>
                      <div className="relative inline-flex h-6 w-11 items-center rounded-full bg-emerald-500 cursor-pointer">
                        <span className="inline-block h-4 w-4 translate-x-6 rounded-full bg-white transition-transform"></span>
                      </div>
                    </div>

                    <div className="flex items-center justify-between">
                      <div>
                        <h3 className="font-semibold text-slate-900">Active Sessions</h3>
                        <p className="text-sm text-slate-500">Manage devices currently logged into your account.</p>
                      </div>
                      <button className="text-sm font-bold text-primary hover:text-blue-700 transition-colors">
                        View Devices
                      </button>
                    </div>
                  </div>
                </div>
              </div>
            )}

            {activeTab === 'notifications' && (
              <div className="flex flex-col gap-6">
                <div className="rounded-2xl bg-white shadow-sm border border-slate-200 p-6">
                  <h2 className="text-lg font-bold text-slate-900 mb-6">Notification Preferences</h2>
                  
                  <div className="flex flex-col gap-6">
                    <div className="flex items-center justify-between border-b border-slate-100 pb-6">
                      <div className="flex items-center gap-4">
                        <div className="flex h-10 w-10 items-center justify-center rounded-full bg-blue-50 text-primary">
                          <span className="material-symbols-outlined text-[20px]">payments</span>
                        </div>
                        <div>
                          <h3 className="font-semibold text-slate-900">Large Transactions</h3>
                          <p className="text-sm text-slate-500">Get notified for transactions over $500.</p>
                        </div>
                      </div>
                      <div className="flex gap-2">
                        <button className="rounded-lg bg-primary px-3 py-1.5 text-xs font-bold text-white shadow-sm">Push</button>
                        <button className="rounded-lg bg-slate-100 px-3 py-1.5 text-xs font-bold text-slate-600 hover:bg-slate-200">Email</button>
                      </div>
                    </div>

                    <div className="flex items-center justify-between border-b border-slate-100 pb-6">
                      <div className="flex items-center gap-4">
                        <div className="flex h-10 w-10 items-center justify-center rounded-full bg-orange-50 text-orange-600">
                          <span className="material-symbols-outlined text-[20px]">receipt_long</span>
                        </div>
                        <div>
                          <h3 className="font-semibold text-slate-900">Bill Reminders</h3>
                          <p className="text-sm text-slate-500">Alerts 3 days before a bill is due.</p>
                        </div>
                      </div>
                      <div className="flex gap-2">
                        <button className="rounded-lg bg-primary px-3 py-1.5 text-xs font-bold text-white shadow-sm">Push</button>
                        <button className="rounded-lg bg-primary px-3 py-1.5 text-xs font-bold text-white shadow-sm">Email</button>
                      </div>
                    </div>

                    <div className="flex items-center justify-between">
                      <div className="flex items-center gap-4">
                        <div className="flex h-10 w-10 items-center justify-center rounded-full bg-emerald-50 text-emerald-600">
                          <span className="material-symbols-outlined text-[20px]">security</span>
                        </div>
                        <div>
                          <h3 className="font-semibold text-slate-900">Security Alerts</h3>
                          <p className="text-sm text-slate-500">Unusual login attempts or password changes.</p>
                        </div>
                      </div>
                      <div className="flex gap-2">
                        <button className="rounded-lg bg-primary px-3 py-1.5 text-xs font-bold text-white shadow-sm">Push</button>
                        <button className="rounded-lg bg-primary px-3 py-1.5 text-xs font-bold text-white shadow-sm">Email</button>
                        <button className="rounded-lg bg-primary px-3 py-1.5 text-xs font-bold text-white shadow-sm">SMS</button>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            )}

            {activeTab === 'preferences' && (
              <div className="flex flex-col gap-6">
                <div className="rounded-2xl bg-white shadow-sm border border-slate-200 p-6">
                  <h2 className="text-lg font-bold text-slate-900 mb-6">App Preferences</h2>
                  
                  <div className="flex flex-col gap-6">
                    <div className="flex items-center justify-between border-b border-slate-100 pb-6">
                      <div>
                        <h3 className="font-semibold text-slate-900">Language</h3>
                        <p className="text-sm text-slate-500">Select your preferred language.</p>
                      </div>
                      <select className="rounded-lg border border-slate-200 bg-slate-50 px-4 py-2 text-sm text-slate-900 focus:border-primary focus:ring-1 focus:ring-primary outline-none">
                        <option>English (US)</option>
                        <option>Spanish</option>
                        <option>French</option>
                      </select>
                    </div>

                    <div className="flex items-center justify-between border-b border-slate-100 pb-6">
                      <div>
                        <h3 className="font-semibold text-slate-900">Currency</h3>
                        <p className="text-sm text-slate-500">Select your base currency for display.</p>
                      </div>
                      <select className="rounded-lg border border-slate-200 bg-slate-50 px-4 py-2 text-sm text-slate-900 focus:border-primary focus:ring-1 focus:ring-primary outline-none">
                        <option>USD ($)</option>
                        <option>EUR (€)</option>
                        <option>GBP (£)</option>
                      </select>
                    </div>

                    <div className="flex items-center justify-between">
                      <div>
                        <h3 className="font-semibold text-slate-900">Dark Mode</h3>
                        <p className="text-sm text-slate-500">Toggle dark theme for the application.</p>
                      </div>
                      <div className="relative inline-flex h-6 w-11 items-center rounded-full bg-slate-200 cursor-pointer">
                        <span className="inline-block h-4 w-4 translate-x-1 rounded-full bg-white transition-transform"></span>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            )}
          </div>
        </div>
      </main>
    </div>
  );
}
