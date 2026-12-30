import React from 'react';

export default function Dashboard() {
  return (
    <div className="flex flex-1 flex-col overflow-hidden bg-background-light">
      <header className="flex h-16 items-center justify-between border-b border-slate-200 bg-white px-6 py-3 shrink-0">
        <div className="flex items-center gap-4">
          <button className="lg:hidden text-slate-600">
            <span className="material-symbols-outlined">menu</span>
          </button>
          <h2 className="text-lg font-bold text-slate-900 hidden sm:block">Dashboard Overview</h2>
        </div>
        <div className="flex items-center gap-4">
          <div className="hidden sm:flex relative">
            <span className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400 material-symbols-outlined text-[20px]">search</span>
            <input className="h-10 w-64 rounded-lg bg-slate-100 border-none pl-10 text-sm text-slate-900 placeholder:text-slate-500 focus:ring-2 focus:ring-primary/20 outline-none" placeholder="Search..." type="text"/>
          </div>
          <button className="relative flex h-10 w-10 items-center justify-center rounded-full bg-slate-100 text-slate-600 hover:bg-slate-200 transition-colors">
            <span className="material-symbols-outlined text-[20px]">notifications</span>
            <span className="absolute right-2 top-2 h-2.5 w-2.5 rounded-full bg-red-500 border-2 border-white"></span>
          </button>
        </div>
      </header>
      
      <main className="flex-1 overflow-y-auto p-4 md:p-8">
        <div className="mx-auto grid max-w-7xl grid-cols-1 gap-8 lg:grid-cols-3">
          <div className="lg:col-span-2 flex flex-col gap-8">
            <div className="relative overflow-hidden rounded-2xl bg-primary p-6 md:p-8 text-white shadow-lg">
              <div className="absolute right-0 top-0 h-full w-full opacity-10" style={{ backgroundImage: 'radial-gradient(circle at 100% 0%, white 0%, transparent 50%), radial-gradient(circle at 0% 100%, white 0%, transparent 50%)' }}></div>
              <div className="relative z-10 flex flex-col justify-between gap-6 sm:flex-row sm:items-end">
                <div className="flex flex-col gap-2">
                  <div className="flex items-center gap-2 text-blue-100">
                    <span className="material-symbols-outlined text-sm">account_balance_wallet</span>
                    <span className="text-sm font-medium">Total Balance</span>
                    <button className="ml-2 text-blue-200 hover:text-white"><span className="material-symbols-outlined text-sm">visibility</span></button>
                  </div>
                  <h2 className="text-4xl font-bold tracking-tight">$12,450.00</h2>
                  <div className="flex items-center gap-2 mt-1">
                    <span className="flex items-center gap-1 rounded-full bg-white/20 px-2 py-0.5 text-xs font-medium text-white backdrop-blur-sm">
                      <span className="material-symbols-outlined text-[14px]">trending_up</span>
                      +2.5%
                    </span>
                    <span className="text-sm text-blue-100">vs last month</span>
                  </div>
                </div>
                <div className="flex gap-3">
                  <button className="flex items-center gap-2 rounded-lg bg-white px-5 py-2.5 text-sm font-bold text-primary shadow-sm hover:bg-blue-50 transition-colors">
                    <span className="material-symbols-outlined text-[20px]">add</span>
                    Add Money
                  </button>
                </div>
              </div>
            </div>

            <div>
              <h3 className="mb-4 text-base font-bold text-slate-900">Quick Actions</h3>
              <div className="grid grid-cols-2 gap-4 sm:grid-cols-4">
                <button className="group flex flex-col items-center justify-center gap-3 rounded-xl bg-white p-6 shadow-sm hover:shadow-md transition-all hover:-translate-y-1 border border-transparent hover:border-primary/10">
                  <div className="flex h-12 w-12 items-center justify-center rounded-full bg-blue-50 text-primary group-hover:bg-primary group-hover:text-white transition-colors">
                    <span className="material-symbols-outlined">send</span>
                  </div>
                  <span className="text-sm font-medium text-slate-700">Send</span>
                </button>
                <button className="group flex flex-col items-center justify-center gap-3 rounded-xl bg-white p-6 shadow-sm hover:shadow-md transition-all hover:-translate-y-1 border border-transparent hover:border-primary/10">
                  <div className="flex h-12 w-12 items-center justify-center rounded-full bg-purple-50 text-purple-600 group-hover:bg-purple-600 group-hover:text-white transition-colors">
                    <span className="material-symbols-outlined">download</span>
                  </div>
                  <span className="text-sm font-medium text-slate-700">Request</span>
                </button>
                <button className="group flex flex-col items-center justify-center gap-3 rounded-xl bg-white p-6 shadow-sm hover:shadow-md transition-all hover:-translate-y-1 border border-transparent hover:border-primary/10">
                  <div className="flex h-12 w-12 items-center justify-center rounded-full bg-orange-50 text-orange-600 group-hover:bg-orange-600 group-hover:text-white transition-colors">
                    <span className="material-symbols-outlined">receipt_long</span>
                  </div>
                  <span className="text-sm font-medium text-slate-700">Bill Pay</span>
                </button>
                <button className="group flex flex-col items-center justify-center gap-3 rounded-xl bg-white p-6 shadow-sm hover:shadow-md transition-all hover:-translate-y-1 border border-transparent hover:border-primary/10">
                  <div className="flex h-12 w-12 items-center justify-center rounded-full bg-emerald-50 text-emerald-600 group-hover:bg-emerald-600 group-hover:text-white transition-colors">
                    <span className="material-symbols-outlined">more_horiz</span>
                  </div>
                  <span className="text-sm font-medium text-slate-700">More</span>
                </button>
              </div>
            </div>

            <div className="rounded-xl bg-white shadow-sm border border-slate-200">
              <div className="flex items-center justify-between border-b border-slate-100 px-6 py-4">
                <h3 className="text-base font-bold text-slate-900">Recent Transactions</h3>
                <a className="text-sm font-medium text-primary hover:text-blue-700" href="#">View All</a>
              </div>
              <div className="divide-y divide-slate-100">
                <div className="flex items-center justify-between px-6 py-4 hover:bg-slate-50 transition-colors">
                  <div className="flex items-center gap-4">
                    <div className="flex h-10 w-10 items-center justify-center rounded-full bg-green-100 text-green-600">
                      <span className="material-symbols-outlined text-[20px]">music_note</span>
                    </div>
                    <div className="flex flex-col">
                      <span className="text-sm font-semibold text-slate-900">Spotify Premium</span>
                      <span className="text-xs text-slate-500">Entertainment • May 21, 2023</span>
                    </div>
                  </div>
                  <div className="text-right">
                    <span className="block text-sm font-bold text-slate-900">-$9.99</span>
                    <span className="text-xs font-medium text-green-600">Completed</span>
                  </div>
                </div>
                <div className="flex items-center justify-between px-6 py-4 hover:bg-slate-50 transition-colors">
                  <div className="flex items-center gap-4">
                    <div className="h-10 w-10 overflow-hidden rounded-full bg-slate-200">
                      <div className="h-full w-full bg-cover bg-center" style={{ backgroundImage: 'url("https://lh3.googleusercontent.com/aida-public/AB6AXuAxASVMaYsJT86DZ8MOKWwKXspvXaAyjNL5U8F8b84JQbwoGkWJHU9BDPvsA4gfdBUe7gCrHNP65aYPnTeRgPS7kdh5htmvICwXbP_hPXD0c9-fa0r-NEJS-Gw_cZA6I0VAVnGkDkQYUmXg2__UjJDOv1fPADsws_9vTIUCrCqFGNt_crwix0bM3bO0iMbm4yGFp0G8-fQR9_cBhIozm8aPbN9Qn3EoTpyv9iTig1Y1pHxIHxbwoSoeLtzc-nBRtY8XndtoDR2wuUb0")' }}></div>
                    </div>
                    <div className="flex flex-col">
                      <span className="text-sm font-semibold text-slate-900">Transfer from John</span>
                      <span className="text-xs text-slate-500">Incoming Transfer • May 20, 2023</span>
                    </div>
                  </div>
                  <div className="text-right">
                    <span className="block text-sm font-bold text-green-600">+$150.00</span>
                    <span className="text-xs font-medium text-green-600">Completed</span>
                  </div>
                </div>
                <div className="flex items-center justify-between px-6 py-4 hover:bg-slate-50 transition-colors">
                  <div className="flex items-center gap-4">
                    <div className="flex h-10 w-10 items-center justify-center rounded-full bg-orange-100 text-orange-600">
                      <span className="material-symbols-outlined text-[20px]">shopping_bag</span>
                    </div>
                    <div className="flex flex-col">
                      <span className="text-sm font-semibold text-slate-900">Amazon Purchase</span>
                      <span className="text-xs text-slate-500">Shopping • May 19, 2023</span>
                    </div>
                  </div>
                  <div className="text-right">
                    <span className="block text-sm font-bold text-slate-900">-$45.20</span>
                    <span className="text-xs font-medium text-orange-500">Pending</span>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <div className="flex flex-col gap-8">
            <div>
              <div className="mb-4 flex items-center justify-between">
                <h3 className="text-base font-bold text-slate-900">Linked Cards</h3>
                <button className="flex h-8 w-8 items-center justify-center rounded-full bg-white text-slate-500 hover:text-primary shadow-sm border border-slate-200">
                  <span className="material-symbols-outlined text-[20px]">add</span>
                </button>
              </div>
              <div className="flex flex-col gap-4">
                <div className="relative overflow-hidden rounded-xl bg-slate-900 p-5 text-white shadow-md transition-transform hover:scale-[1.02]">
                  <div className="absolute right-0 top-0 h-full w-full opacity-30" style={{ background: 'linear-gradient(135deg, #6366f1 0%, #a855f7 100%)' }}></div>
                  <div className="relative z-10 flex flex-col justify-between h-32">
                    <div className="flex justify-between items-start">
                      <span className="font-medium tracking-wider">NeoBank</span>
                      <span className="material-symbols-outlined">contactless</span>
                    </div>
                    <div className="mt-2 text-xl tracking-widest font-mono">**** **** **** 4242</div>
                    <div className="flex justify-between items-end mt-auto">
                      <div className="flex flex-col">
                        <span className="text-[10px] text-slate-300 uppercase">Card Holder</span>
                        <span className="text-xs font-medium">Alex Morgan</span>
                      </div>
                      <div className="flex flex-col items-end">
                        <span className="text-[10px] text-slate-300 uppercase">Expires</span>
                        <span className="text-xs font-medium">12/25</span>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <div className="rounded-xl bg-white p-6 shadow-sm border border-slate-200">
              <h3 className="mb-4 text-sm font-bold text-slate-900">Monthly Spending Limit</h3>
              <div className="flex flex-col gap-2">
                <div className="flex justify-between text-sm">
                  <span className="text-slate-500">Spent</span>
                  <span className="font-bold text-slate-900">$1,245 / $2,500</span>
                </div>
                <div className="h-2 w-full overflow-hidden rounded-full bg-slate-100">
                  <div className="h-full w-[50%] rounded-full bg-primary"></div>
                </div>
                <p className="mt-2 text-xs text-slate-500">You have spent 50% of your monthly limit.</p>
              </div>
              <button className="mt-4 w-full rounded-lg border border-slate-200 py-2 text-sm font-medium text-slate-600 hover:bg-slate-50">Adjust Limit</button>
            </div>
          </div>
        </div>
      </main>
    </div>
  );
}
