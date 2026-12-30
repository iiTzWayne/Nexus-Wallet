import React from 'react';

export default function Transactions() {
  const transactions = [
    {
      id: 1,
      name: 'Netflix Subscription',
      description: 'Monthly Plan',
      category: 'Entertainment',
      categoryColor: 'bg-purple-100 text-purple-700',
      date: 'Oct 24, 2023',
      time: '4:30 PM',
      status: 'Completed',
      statusColor: 'text-emerald-600',
      amount: '- $15.99',
      icon: 'movie',
      iconBg: 'bg-red-50 text-red-500'
    },
    {
      id: 2,
      name: 'Sarah Jenkins',
      description: 'Transfer from savings',
      category: 'Transfer',
      categoryColor: 'bg-blue-100 text-blue-700',
      date: 'Oct 23, 2023',
      time: '10:15 AM',
      status: 'Completed',
      statusColor: 'text-emerald-600',
      amount: '+ $1,200.00',
      amountColor: 'text-emerald-600',
      avatar: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAxASVMaYsJT86DZ8MOKWwKXspvXaAyjNL5U8F8b84JQbwoGkWJHU9BDPvsA4gfdBUe7gCrHNP65aYPnTeRgPS7kdh5htmvICwXbP_hPXD0c9-fa0r-NEJS-Gw_cZA6I0VAVnGkDkQYUmXg2__UjJDOv1fPADsws_9vTIUCrCqFGNt_crwix0bM3bO0iMbm4yGFp0G8-fQR9_cBhIozm8aPbN9Qn3EoTpyv9iTig1Y1pHxIHxbwoSoeLtzc-nBRtY8XndtoDR2wuUb0'
    },
    {
      id: 3,
      name: 'Amazon Purchase',
      description: 'Order #342-991',
      category: 'Shopping',
      categoryColor: 'bg-orange-100 text-orange-700',
      date: 'Oct 22, 2023',
      time: '8:45 PM',
      status: 'Pending',
      statusColor: 'text-orange-500',
      amount: '- $89.50',
      icon: 'shopping_bag',
      iconBg: 'bg-orange-50 text-orange-600'
    },
    {
      id: 4,
      name: 'Spotify Premium',
      description: 'Family Plan',
      category: 'Entertainment',
      categoryColor: 'bg-purple-100 text-purple-700',
      date: 'Oct 21, 2023',
      time: '1:00 AM',
      status: 'Failed',
      statusColor: 'text-red-500',
      amount: '- $16.99',
      icon: 'music_note',
      iconBg: 'bg-green-50 text-green-600'
    },
    {
      id: 5,
      name: 'City Power & Light',
      description: 'Utility Bill',
      category: 'Utilities',
      categoryColor: 'bg-slate-100 text-slate-700',
      date: 'Oct 20, 2023',
      time: '3:30 PM',
      status: 'Completed',
      statusColor: 'text-emerald-600',
      amount: '- $145.20',
      icon: 'bolt',
      iconBg: 'bg-blue-50 text-blue-500'
    }
  ];

  return (
    <div className="flex flex-1 flex-col overflow-hidden bg-background-light">
      <header className="flex h-16 items-center justify-between border-b border-slate-200 bg-white px-6 py-3 shrink-0">
        <div className="flex items-center gap-4">
          <button className="lg:hidden text-slate-600">
            <span className="material-symbols-outlined">menu</span>
          </button>
        </div>
        <div className="flex items-center gap-4">
          <button className="relative flex h-10 w-10 items-center justify-center rounded-full bg-slate-100 text-slate-600 hover:bg-slate-200 transition-colors">
            <span className="material-symbols-outlined text-[20px]">notifications</span>
            <span className="absolute right-2 top-2 h-2.5 w-2.5 rounded-full bg-red-500 border-2 border-white"></span>
          </button>
          <button className="flex h-10 w-10 items-center justify-center rounded-full bg-slate-100 text-slate-600 hover:bg-slate-200 transition-colors">
            <span className="material-symbols-outlined text-[20px]">help</span>
          </button>
        </div>
      </header>
      
      <main className="flex-1 overflow-y-auto p-4 md:p-8">
        <div className="mx-auto max-w-6xl">
          <div className="mb-8 flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
            <div>
              <h1 className="text-3xl font-bold text-slate-900">Transaction History</h1>
              <p className="mt-1 text-slate-500">View and manage your recent financial activity.</p>
            </div>
            <button className="flex items-center justify-center gap-2 rounded-lg bg-primary px-4 py-2.5 text-sm font-bold text-white shadow-sm hover:bg-blue-700 transition-colors">
              <span className="material-symbols-outlined text-[18px]">download</span>
              Export CSV
            </button>
          </div>

          <div className="rounded-xl border border-slate-200 bg-white shadow-sm">
            <div className="flex flex-col gap-4 border-b border-slate-200 p-4 sm:flex-row sm:items-center sm:justify-between">
              <div className="relative flex-1 max-w-md">
                <span className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400 material-symbols-outlined text-[20px]">search</span>
                <input 
                  className="h-10 w-full rounded-lg bg-slate-50 border border-slate-200 pl-10 text-sm text-slate-900 placeholder:text-slate-500 focus:border-primary focus:ring-1 focus:ring-primary outline-none transition-all" 
                  placeholder="Search by name, amount or ID..." 
                  type="text"
                />
              </div>
              <div className="flex flex-wrap items-center gap-3">
                <button className="flex h-10 items-center gap-2 rounded-lg border border-slate-200 bg-white px-3 text-sm font-medium text-slate-700 hover:bg-slate-50">
                  <span className="material-symbols-outlined text-[18px]">calendar_today</span>
                  Last 30 Days
                  <span className="material-symbols-outlined text-[18px]">expand_more</span>
                </button>
                <button className="flex h-10 items-center gap-2 rounded-lg border border-slate-200 bg-white px-3 text-sm font-medium text-slate-700 hover:bg-slate-50">
                  <span className="material-symbols-outlined text-[18px]">filter_list</span>
                  All Types
                  <span className="material-symbols-outlined text-[18px]">expand_more</span>
                </button>
                <button className="flex h-10 items-center gap-2 rounded-lg border border-slate-200 bg-white px-3 text-sm font-medium text-slate-700 hover:bg-slate-50">
                  <span className="material-symbols-outlined text-[18px]">check_circle</span>
                  Status: All
                  <span className="material-symbols-outlined text-[18px]">expand_more</span>
                </button>
              </div>
            </div>

            <div className="overflow-x-auto">
              <table className="w-full text-left text-sm">
                <thead className="border-b border-slate-200 bg-slate-50 text-xs font-semibold uppercase text-slate-500">
                  <tr>
                    <th className="px-6 py-4">Transaction</th>
                    <th className="px-6 py-4">Category</th>
                    <th className="px-6 py-4">Date</th>
                    <th className="px-6 py-4">Status</th>
                    <th className="px-6 py-4 text-right">Amount</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-slate-100">
                  {transactions.map((tx) => (
                    <tr key={tx.id} className="hover:bg-slate-50 transition-colors">
                      <td className="px-6 py-4">
                        <div className="flex items-center gap-4">
                          {tx.avatar ? (
                            <div className="h-10 w-10 overflow-hidden rounded-full bg-slate-200 shrink-0">
                              <div className="h-full w-full bg-cover bg-center" style={{ backgroundImage: `url("${tx.avatar}")` }}></div>
                            </div>
                          ) : (
                            <div className={`flex h-10 w-10 items-center justify-center rounded-full shrink-0 ${tx.iconBg}`}>
                              <span className="material-symbols-outlined text-[20px]">{tx.icon}</span>
                            </div>
                          )}
                          <div className="flex flex-col">
                            <span className="font-semibold text-slate-900">{tx.name}</span>
                            <span className="text-xs text-slate-500">{tx.description}</span>
                          </div>
                        </div>
                      </td>
                      <td className="px-6 py-4">
                        <span className={`inline-flex items-center rounded-full px-2.5 py-0.5 text-xs font-medium ${tx.categoryColor}`}>
                          {tx.category}
                        </span>
                      </td>
                      <td className="px-6 py-4">
                        <div className="flex flex-col">
                          <span className="text-slate-900">{tx.date}</span>
                          <span className="text-xs text-slate-500">{tx.time}</span>
                        </div>
                      </td>
                      <td className="px-6 py-4">
                        <div className="flex items-center gap-1.5">
                          <div className={`h-1.5 w-1.5 rounded-full ${tx.status === 'Completed' ? 'bg-emerald-500' : tx.status === 'Pending' ? 'bg-orange-500' : 'bg-red-500'}`}></div>
                          <span className={`font-medium ${tx.statusColor}`}>{tx.status}</span>
                        </div>
                      </td>
                      <td className="px-6 py-4 text-right">
                        <span className={`font-bold ${tx.amountColor || 'text-slate-900'}`}>{tx.amount}</span>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>

            <div className="flex items-center justify-between border-t border-slate-200 px-6 py-4">
              <span className="text-sm text-slate-500">
                Showing <span className="font-medium text-slate-900">1</span> to <span className="font-medium text-slate-900">5</span> of <span className="font-medium text-slate-900">128</span> results
              </span>
              <div className="flex items-center gap-1">
                <button className="flex h-8 w-8 items-center justify-center rounded-lg text-slate-500 hover:bg-slate-100">
                  <span className="material-symbols-outlined text-[18px]">chevron_left</span>
                </button>
                <button className="flex h-8 w-8 items-center justify-center rounded-lg bg-primary text-sm font-medium text-white">1</button>
                <button className="flex h-8 w-8 items-center justify-center rounded-lg text-sm font-medium text-slate-700 hover:bg-slate-100">2</button>
                <button className="flex h-8 w-8 items-center justify-center rounded-lg text-sm font-medium text-slate-700 hover:bg-slate-100">3</button>
                <span className="flex h-8 w-8 items-center justify-center text-sm text-slate-500">...</span>
                <button className="flex h-8 w-8 items-center justify-center rounded-lg text-sm font-medium text-slate-700 hover:bg-slate-100">10</button>
                <button className="flex h-8 w-8 items-center justify-center rounded-lg text-slate-500 hover:bg-slate-100">
                  <span className="material-symbols-outlined text-[18px]">chevron_right</span>
                </button>
              </div>
            </div>
          </div>
        </div>
      </main>
    </div>
  );
}
