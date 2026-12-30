export function Dashboard() {
  return (
    <div className="p-8">
      <div className="flex justify-between items-center mb-8">
        <div>
          <h1 className="text-2xl font-bold text-slate-900">Analytics Overview</h1>
          <p className="text-slate-500 text-sm mt-1">Track your platform's performance metrics</p>
        </div>
        <div className="flex space-x-3">
          <div className="bg-white border border-slate-200 rounded-lg px-4 py-2 flex items-center cursor-pointer hover:bg-slate-50">
            <span className="material-symbols-outlined text-slate-400 mr-2 text-sm">calendar_today</span>
            <span className="text-sm font-medium">Last 30 Days</span>
            <span className="material-symbols-outlined text-slate-400 ml-2 text-sm">expand_more</span>
          </div>
          <button className="bg-blue-600 text-white rounded-lg px-4 py-2 text-sm font-medium hover:bg-blue-700 transition-colors flex items-center">
            <span className="material-symbols-outlined mr-2 text-sm">download</span>
            Export Report
          </button>
        </div>
      </div>

      {/* KPI Cards */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
        <div className="bg-white p-6 rounded-xl border border-slate-200 shadow-sm">
          <div className="flex justify-between items-start mb-4">
            <div className="p-2 bg-blue-50 rounded-lg">
              <span className="material-symbols-outlined text-blue-600">payments</span>
            </div>
            <span className="flex items-center text-emerald-600 text-sm font-medium bg-emerald-50 px-2 py-1 rounded-md">
              <span className="material-symbols-outlined text-sm mr-1">trending_up</span>
              +12.5%
            </span>
          </div>
          <h3 className="text-slate-500 text-sm font-medium">Total Transaction Volume</h3>
          <p className="text-2xl font-bold text-slate-900 mt-1">$2.4M</p>
        </div>

        <div className="bg-white p-6 rounded-xl border border-slate-200 shadow-sm">
          <div className="flex justify-between items-start mb-4">
            <div className="p-2 bg-purple-50 rounded-lg">
              <span className="material-symbols-outlined text-purple-600">group</span>
            </div>
            <span className="flex items-center text-emerald-600 text-sm font-medium bg-emerald-50 px-2 py-1 rounded-md">
              <span className="material-symbols-outlined text-sm mr-1">trending_up</span>
              +8.2%
            </span>
          </div>
          <h3 className="text-slate-500 text-sm font-medium">Active Users</h3>
          <p className="text-2xl font-bold text-slate-900 mt-1">45,231</p>
        </div>

        <div className="bg-white p-6 rounded-xl border border-slate-200 shadow-sm">
          <div className="flex justify-between items-start mb-4">
            <div className="p-2 bg-amber-50 rounded-lg">
              <span className="material-symbols-outlined text-amber-600">storefront</span>
            </div>
            <span className="flex items-center text-emerald-600 text-sm font-medium bg-emerald-50 px-2 py-1 rounded-md">
              <span className="material-symbols-outlined text-sm mr-1">trending_up</span>
              +15.3%
            </span>
          </div>
          <h3 className="text-slate-500 text-sm font-medium">Active Merchants</h3>
          <p className="text-2xl font-bold text-slate-900 mt-1">1,204</p>
        </div>

        <div className="bg-white p-6 rounded-xl border border-slate-200 shadow-sm">
          <div className="flex justify-between items-start mb-4">
            <div className="p-2 bg-rose-50 rounded-lg">
              <span className="material-symbols-outlined text-rose-600">warning</span>
            </div>
            <span className="flex items-center text-rose-600 text-sm font-medium bg-rose-50 px-2 py-1 rounded-md">
              <span className="material-symbols-outlined text-sm mr-1">trending_down</span>
              -2.4%
            </span>
          </div>
          <h3 className="text-slate-500 text-sm font-medium">Failed Transactions</h3>
          <p className="text-2xl font-bold text-slate-900 mt-1">1.2%</p>
        </div>
      </div>

      {/* Charts Section */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        {/* Main Chart */}
        <div className="bg-white p-6 rounded-xl border border-slate-200 shadow-sm lg:col-span-2">
          <div className="flex justify-between items-center mb-6">
            <h2 className="text-lg font-bold text-slate-900">Revenue Trend</h2>
            <div className="flex space-x-2">
              <button className="px-3 py-1 text-sm font-medium bg-slate-100 text-slate-700 rounded-md">Daily</button>
              <button className="px-3 py-1 text-sm font-medium text-slate-500 hover:bg-slate-50 rounded-md">Weekly</button>
              <button className="px-3 py-1 text-sm font-medium text-slate-500 hover:bg-slate-50 rounded-md">Monthly</button>
            </div>
          </div>
          <div className="h-72 w-full flex items-end relative">
            {/* Y-axis labels */}
            <div className="absolute left-0 top-0 h-full flex flex-col justify-between text-xs text-slate-400 pb-6">
              <span>$100k</span>
              <span>$75k</span>
              <span>$50k</span>
              <span>$25k</span>
              <span>$0</span>
            </div>
            {/* Chart Area */}
            <div className="ml-12 w-full h-full relative border-b border-slate-100">
              {/* Grid lines */}
              <div className="absolute inset-0 flex flex-col justify-between">
                <div className="border-t border-slate-100 w-full h-0"></div>
                <div className="border-t border-slate-100 w-full h-0"></div>
                <div className="border-t border-slate-100 w-full h-0"></div>
                <div className="border-t border-slate-100 w-full h-0"></div>
                <div className="w-full h-0"></div>
              </div>
              {/* SVG Line Chart */}
              <svg className="absolute inset-0 h-full w-full" preserveAspectRatio="none" viewBox="0 0 100 100">
                <defs>
                  <linearGradient id="gradient" x1="0" x2="0" y1="0" y2="1">
                    <stop offset="0%" stopColor="#3b82f6" stopOpacity="0.2" />
                    <stop offset="100%" stopColor="#3b82f6" stopOpacity="0" />
                  </linearGradient>
                </defs>
                <path d="M0,80 L10,70 L20,75 L30,50 L40,60 L50,30 L60,40 L70,20 L80,35 L90,10 L100,25 L100,100 L0,100 Z" fill="url(#gradient)" />
                <path d="M0,80 L10,70 L20,75 L30,50 L40,60 L50,30 L60,40 L70,20 L80,35 L90,10 L100,25" fill="none" stroke="#3b82f6" strokeWidth="2" vectorEffect="non-scaling-stroke" />
              </svg>
            </div>
            {/* X-axis labels */}
            <div className="absolute bottom-0 left-12 right-0 flex justify-between text-xs text-slate-400 mt-2">
              <span>Mon</span>
              <span>Tue</span>
              <span>Wed</span>
              <span>Thu</span>
              <span>Fri</span>
              <span>Sat</span>
              <span>Sun</span>
            </div>
          </div>
        </div>

        {/* Secondary Chart/List */}
        <div className="bg-white p-6 rounded-xl border border-slate-200 shadow-sm">
          <h2 className="text-lg font-bold text-slate-900 mb-6">Top Merchants</h2>
          <div className="space-y-6">
            <div className="flex items-center justify-between">
              <div className="flex items-center">
                <div className="w-10 h-10 rounded-full bg-slate-100 flex items-center justify-center text-slate-600 font-bold">A</div>
                <div className="ml-3">
                  <p className="text-sm font-medium text-slate-900">Amazon</p>
                  <p className="text-xs text-slate-500">E-commerce</p>
                </div>
              </div>
              <div className="text-right">
                <p className="text-sm font-bold text-slate-900">$452k</p>
                <p className="text-xs text-emerald-600">+12%</p>
              </div>
            </div>
            <div className="flex items-center justify-between">
              <div className="flex items-center">
                <div className="w-10 h-10 rounded-full bg-slate-100 flex items-center justify-center text-slate-600 font-bold">W</div>
                <div className="ml-3">
                  <p className="text-sm font-medium text-slate-900">Walmart</p>
                  <p className="text-xs text-slate-500">Retail</p>
                </div>
              </div>
              <div className="text-right">
                <p className="text-sm font-bold text-slate-900">$385k</p>
                <p className="text-xs text-emerald-600">+8%</p>
              </div>
            </div>
            <div className="flex items-center justify-between">
              <div className="flex items-center">
                <div className="w-10 h-10 rounded-full bg-slate-100 flex items-center justify-center text-slate-600 font-bold">T</div>
                <div className="ml-3">
                  <p className="text-sm font-medium text-slate-900">Target</p>
                  <p className="text-xs text-slate-500">Retail</p>
                </div>
              </div>
              <div className="text-right">
                <p className="text-sm font-bold text-slate-900">$210k</p>
                <p className="text-xs text-rose-600">-3%</p>
              </div>
            </div>
            <div className="flex items-center justify-between">
              <div className="flex items-center">
                <div className="w-10 h-10 rounded-full bg-slate-100 flex items-center justify-center text-slate-600 font-bold">S</div>
                <div className="ml-3">
                  <p className="text-sm font-medium text-slate-900">Starbucks</p>
                  <p className="text-xs text-slate-500">Food & Beverage</p>
                </div>
              </div>
              <div className="text-right">
                <p className="text-sm font-bold text-slate-900">$185k</p>
                <p className="text-xs text-emerald-600">+15%</p>
              </div>
            </div>
          </div>
          <button className="w-full mt-6 py-2 text-sm font-medium text-blue-600 hover:text-blue-700 border border-blue-100 rounded-lg hover:bg-blue-50 transition-colors">
            View All Merchants
          </button>
        </div>
      </div>
    </div>
  );
}
