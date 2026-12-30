import React from 'react';

export default function Cards() {
  return (
    <div className="flex flex-1 flex-col overflow-hidden bg-background-light">
      <header className="flex h-16 items-center justify-between border-b border-slate-200 bg-white px-6 py-3 shrink-0">
        <div className="flex items-center gap-4">
          <button className="lg:hidden text-slate-600">
            <span className="material-symbols-outlined">menu</span>
          </button>
          <h2 className="text-lg font-bold text-slate-900 hidden sm:block">Card Management</h2>
        </div>
        <div className="flex items-center gap-4">
          <button className="relative flex h-10 w-10 items-center justify-center rounded-full bg-slate-100 text-slate-600 hover:bg-slate-200 transition-colors">
            <span className="material-symbols-outlined text-[20px]">notifications</span>
            <span className="absolute right-2 top-2 h-2.5 w-2.5 rounded-full bg-red-500 border-2 border-white"></span>
          </button>
          <button className="flex h-10 w-10 items-center justify-center rounded-full bg-slate-100 text-slate-600 hover:bg-slate-200 transition-colors">
            <span className="material-symbols-outlined text-[20px]">account_circle</span>
          </button>
        </div>
      </header>
      
      <main className="flex-1 overflow-y-auto p-4 md:p-8">
        <div className="mx-auto max-w-6xl">
          <div className="mb-8 flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
            <div>
              <h1 className="text-3xl font-bold text-slate-900">Your Cards</h1>
              <p className="mt-1 text-slate-500">Manage your physical and virtual cards</p>
            </div>
            <button className="flex items-center justify-center gap-2 rounded-lg bg-primary px-4 py-2.5 text-sm font-bold text-white shadow-sm hover:bg-blue-700 transition-colors">
              <span className="material-symbols-outlined text-[18px]">add</span>
              Request New Card
            </button>
          </div>

          <div className="mb-8 flex gap-6 overflow-x-auto pb-4">
            {/* Card 1 */}
            <div className="relative h-56 w-96 shrink-0 overflow-hidden rounded-2xl bg-primary p-6 text-white shadow-xl shadow-primary/20 transition-transform hover:-translate-y-1">
              <div className="absolute right-0 top-0 h-full w-full opacity-10" style={{ backgroundImage: 'radial-gradient(circle at 100% 0%, white 0%, transparent 50%), radial-gradient(circle at 0% 100%, white 0%, transparent 50%)' }}></div>
              <div className="relative z-10 flex h-full flex-col justify-between">
                <div className="flex items-start justify-between">
                  <span className="material-symbols-outlined text-3xl">contactless</span>
                  <div className="h-8 w-12 rounded bg-white/20 backdrop-blur-sm"></div>
                </div>
                <div>
                  <div className="mb-2 h-8 w-12 rounded bg-yellow-400/80"></div>
                  <div className="font-mono text-2xl tracking-widest">**** **** **** 4242</div>
                </div>
                <div className="flex items-end justify-between">
                  <div className="flex flex-col">
                    <span className="text-[10px] uppercase tracking-wider text-blue-200">Card Holder</span>
                    <span className="font-medium tracking-wide">ALEX MORGAN</span>
                  </div>
                  <div className="flex flex-col items-end">
                    <span className="text-[10px] uppercase tracking-wider text-blue-200">Expires</span>
                    <span className="font-medium tracking-wide">12/25</span>
                  </div>
                </div>
              </div>
            </div>

            {/* Card 2 */}
            <div className="relative h-56 w-96 shrink-0 overflow-hidden rounded-2xl bg-slate-800 p-6 text-white shadow-xl shadow-slate-900/20 transition-transform hover:-translate-y-1">
              <div className="absolute right-0 top-0 h-full w-full opacity-10" style={{ background: 'linear-gradient(135deg, #ffffff 0%, transparent 100%)' }}></div>
              <div className="relative z-10 flex h-full flex-col justify-between">
                <div className="flex items-start justify-between">
                  <span className="material-symbols-outlined text-3xl">contactless</span>
                  <div className="flex h-8 w-12 items-center justify-center rounded bg-white/10 backdrop-blur-sm">
                    <div className="flex -space-x-2">
                      <div className="h-5 w-5 rounded-full bg-red-500/80 mix-blend-multiply"></div>
                      <div className="h-5 w-5 rounded-full bg-yellow-500/80 mix-blend-multiply"></div>
                    </div>
                  </div>
                </div>
                <div>
                  <div className="mb-2 h-8 w-12 rounded bg-slate-400/50"></div>
                  <div className="font-mono text-2xl tracking-widest text-slate-300">**** **** **** 8888</div>
                </div>
                <div className="flex items-end justify-between">
                  <div className="flex flex-col">
                    <span className="text-[10px] uppercase tracking-wider text-slate-400">Card Holder</span>
                    <span className="font-medium tracking-wide text-slate-300">ALEX MORGAN</span>
                  </div>
                  <div className="flex flex-col items-end">
                    <span className="text-[10px] uppercase tracking-wider text-slate-400">Expires</span>
                    <span className="font-medium tracking-wide text-slate-300">09/24</span>
                  </div>
                </div>
              </div>
            </div>
          </div>
          
          <div className="flex justify-center mb-8">
            <div className="flex gap-2">
              <div className="h-1.5 w-1.5 rounded-full bg-primary"></div>
              <div className="h-1.5 w-1.5 rounded-full bg-slate-300"></div>
            </div>
          </div>

          <div className="grid grid-cols-1 gap-8 lg:grid-cols-3">
            <div className="lg:col-span-2 flex flex-col gap-8">
              {/* Security Settings */}
              <div className="rounded-xl border border-slate-200 bg-white p-6 shadow-sm">
                <div className="mb-6 flex items-center justify-between">
                  <div className="flex items-center gap-2">
                    <span className="material-symbols-outlined text-primary">security</span>
                    <h2 className="text-lg font-bold text-slate-900">Security Settings</h2>
                  </div>
                  <span className="rounded-md bg-slate-100 px-2 py-1 text-xs font-medium text-slate-600">Visa •• 4242</span>
                </div>
                
                <div className="flex flex-col gap-6">
                  <div className="flex items-center justify-between rounded-lg border border-red-100 bg-red-50/50 p-4">
                    <div className="flex items-center gap-4">
                      <div className="flex h-10 w-10 items-center justify-center rounded-full bg-red-100 text-red-600">
                        <span className="material-symbols-outlined text-[20px]">lock</span>
                      </div>
                      <div>
                        <h3 className="font-semibold text-slate-900">Lock Card</h3>
                        <p className="text-sm text-slate-500">Instantly freeze all transactions on this card.</p>
                      </div>
                    </div>
                    <div className="relative inline-flex h-6 w-11 items-center rounded-full bg-slate-200">
                      <span className="inline-block h-4 w-4 translate-x-1 rounded-full bg-white transition-transform"></span>
                    </div>
                  </div>

                  <div className="flex items-center justify-between rounded-lg border border-slate-100 p-4">
                    <div className="flex items-center gap-4">
                      <div className="flex h-10 w-10 items-center justify-center rounded-full bg-blue-50 text-blue-600">
                        <span className="material-symbols-outlined text-[20px]">wifi</span>
                      </div>
                      <div>
                        <h3 className="font-semibold text-slate-900">Online Payments</h3>
                        <p className="text-sm text-slate-500">Allow card to be used for internet transactions.</p>
                      </div>
                    </div>
                    <div className="relative inline-flex h-6 w-11 items-center rounded-full bg-primary">
                      <span className="inline-block h-4 w-4 translate-x-6 rounded-full bg-white transition-transform"></span>
                    </div>
                  </div>

                  <div className="flex items-center justify-between rounded-lg border border-slate-100 p-4">
                    <div className="flex items-center gap-4">
                      <div className="flex h-10 w-10 items-center justify-center rounded-full bg-purple-50 text-purple-600">
                        <span className="material-symbols-outlined text-[20px]">flight</span>
                      </div>
                      <div>
                        <h3 className="font-semibold text-slate-900">International Usage</h3>
                        <p className="text-sm text-slate-500">Enable payments outside your home country.</p>
                      </div>
                    </div>
                    <div className="relative inline-flex h-6 w-11 items-center rounded-full bg-slate-200">
                      <span className="inline-block h-4 w-4 translate-x-1 rounded-full bg-white transition-transform"></span>
                    </div>
                  </div>
                </div>
              </div>

              {/* Recent Transactions */}
              <div className="rounded-xl border border-slate-200 bg-white p-6 shadow-sm">
                <div className="mb-6 flex items-center justify-between">
                  <h2 className="text-lg font-bold text-slate-900">Recent Transactions</h2>
                  <a href="#" className="text-sm font-medium text-primary hover:text-blue-700">View All</a>
                </div>
                
                <div className="flex flex-col gap-4">
                  <div className="flex items-center justify-between border-b border-slate-100 pb-4">
                    <div className="flex items-center gap-4">
                      <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-slate-100 text-slate-600">
                        <span className="material-symbols-outlined text-[20px]">shopping_bag</span>
                      </div>
                      <div>
                        <h3 className="font-semibold text-slate-900">Apple Store</h3>
                        <p className="text-xs text-slate-500">Electronics</p>
                      </div>
                    </div>
                    <div className="text-right">
                      <span className="block font-bold text-slate-900">-$299.00</span>
                      <span className="text-xs text-slate-500">Today, 10:23 AM</span>
                    </div>
                  </div>
                  
                  <div className="flex items-center justify-between pb-2">
                    <div className="flex items-center gap-4">
                      <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-slate-100 text-slate-600">
                        <span className="material-symbols-outlined text-[20px]">restaurant</span>
                      </div>
                      <div>
                        <h3 className="font-semibold text-slate-900">Starbucks</h3>
                        <p className="text-xs text-slate-500">Food & Drink</p>
                      </div>
                    </div>
                    <div className="text-right">
                      <span className="block font-bold text-slate-900">-$12.50</span>
                      <span className="text-xs text-slate-500">Yesterday</span>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <div className="flex flex-col gap-8">
              {/* Card Limits */}
              <div className="rounded-xl border border-slate-200 bg-white p-6 shadow-sm">
                <div className="mb-6 flex items-center justify-between">
                  <div className="flex items-center gap-2">
                    <span className="material-symbols-outlined text-primary">bar_chart</span>
                    <h2 className="text-lg font-bold text-slate-900">Card Limits</h2>
                  </div>
                  <a href="#" className="text-sm font-medium text-primary hover:text-blue-700">Edit Limits</a>
                </div>

                <div className="flex flex-col gap-6">
                  <div>
                    <div className="mb-2 flex justify-between text-sm">
                      <span className="font-medium text-slate-700">Monthly Spending</span>
                      <div>
                        <span className="font-bold text-slate-900">$1,240</span>
                        <span className="text-slate-500"> / $2,000</span>
                      </div>
                    </div>
                    <div className="h-2 w-full overflow-hidden rounded-full bg-slate-100">
                      <div className="h-full w-[62%] rounded-full bg-primary"></div>
                    </div>
                    <p className="mt-2 text-xs text-slate-500">62% of your monthly limit used.</p>
                  </div>

                  <div>
                    <div className="mb-2 flex justify-between text-sm">
                      <span className="font-medium text-slate-700">Online Daily Limit</span>
                      <div>
                        <span className="font-bold text-slate-900">$150</span>
                        <span className="text-slate-500"> / $500</span>
                      </div>
                    </div>
                    <div className="h-2 w-full overflow-hidden rounded-full bg-slate-100">
                      <div className="h-full w-[30%] rounded-full bg-emerald-500"></div>
                    </div>
                  </div>

                  <div>
                    <div className="mb-2 flex justify-between text-sm">
                      <span className="font-medium text-slate-700">ATM Withdrawal</span>
                      <div>
                        <span className="font-bold text-slate-900">$800</span>
                        <span className="text-slate-500"> / $1,000</span>
                      </div>
                    </div>
                    <div className="h-2 w-full overflow-hidden rounded-full bg-slate-100">
                      <div className="h-full w-[80%] rounded-full bg-orange-500"></div>
                    </div>
                    <p className="mt-2 flex items-center gap-1 text-xs font-medium text-orange-600">
                      <span className="material-symbols-outlined text-[14px]">warning</span>
                      Approaching limit
                    </p>
                  </div>
                </div>
              </div>

              {/* Quick Actions */}
              <div className="rounded-xl border border-slate-200 bg-white p-6 shadow-sm">
                <h2 className="mb-4 text-lg font-bold text-slate-900">Quick Actions</h2>
                <div className="flex flex-wrap gap-3">
                  <button className="flex items-center gap-2 rounded-lg border border-slate-200 bg-white px-4 py-2 text-sm font-medium text-slate-700 hover:bg-slate-50">
                    <span className="material-symbols-outlined text-[18px]">visibility</span>
                    View PIN
                  </button>
                  <button className="flex items-center gap-2 rounded-lg border border-slate-200 bg-white px-4 py-2 text-sm font-medium text-slate-700 hover:bg-slate-50">
                    <span className="material-symbols-outlined text-[18px]">ac_unit</span>
                    Freeze
                  </button>
                  <button className="flex items-center gap-2 rounded-lg border border-red-200 bg-red-50 px-4 py-2 text-sm font-medium text-red-700 hover:bg-red-100">
                    <span className="material-symbols-outlined text-[18px]">block</span>
                    Block
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>
      </main>
    </div>
  );
}
