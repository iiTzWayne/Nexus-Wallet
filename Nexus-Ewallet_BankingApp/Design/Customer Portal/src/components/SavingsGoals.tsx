import React from 'react';

export default function SavingsGoals() {
  const goals = [
    {
      id: 1,
      name: 'Emergency Fund',
      target: 15000,
      current: 10000,
      color: 'bg-emerald-500',
      lightColor: 'bg-emerald-100',
      textColor: 'text-emerald-600',
      icon: 'health_and_safety',
      date: 'Dec 2024'
    },
    {
      id: 2,
      name: 'Japan Trip',
      target: 5000,
      current: 3000,
      color: 'bg-purple-500',
      lightColor: 'bg-purple-100',
      textColor: 'text-purple-600',
      icon: 'flight_takeoff',
      date: 'Oct 2024'
    },
    {
      id: 3,
      name: 'House Down Payment',
      target: 40000,
      current: 11500,
      color: 'bg-blue-500',
      lightColor: 'bg-blue-100',
      textColor: 'text-blue-600',
      icon: 'home',
      date: 'Jun 2026'
    }
  ];

  return (
    <div className="flex flex-1 flex-col overflow-hidden bg-background-light">
      <header className="flex h-16 items-center justify-between border-b border-slate-200 bg-white px-6 py-3 shrink-0">
        <div className="flex items-center gap-4">
          <button className="lg:hidden text-slate-600">
            <span className="material-symbols-outlined">menu</span>
          </button>
          <h2 className="text-lg font-bold text-slate-900 hidden sm:block">Savings Goals</h2>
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
              <h1 className="text-3xl font-bold text-slate-900">Your Savings</h1>
              <p className="mt-1 text-slate-500">Track and manage your financial goals.</p>
            </div>
            <button className="flex items-center justify-center gap-2 rounded-lg bg-primary px-4 py-2.5 text-sm font-bold text-white shadow-sm hover:bg-blue-700 transition-colors">
              <span className="material-symbols-outlined text-[18px]">add</span>
              Create New Goal
            </button>
          </div>

          {/* Overview Cards */}
          <div className="mb-8 grid grid-cols-1 gap-6 md:grid-cols-3">
            <div className="rounded-2xl bg-white p-6 shadow-sm border border-slate-200">
              <div className="flex items-center gap-3 mb-4">
                <div className="flex h-10 w-10 items-center justify-center rounded-full bg-emerald-50 text-emerald-600">
                  <span className="material-symbols-outlined text-[20px]">savings</span>
                </div>
                <h3 className="text-sm font-bold text-slate-700">Total Saved</h3>
              </div>
              <div className="text-3xl font-bold text-slate-900">$24,500.00</div>
              <p className="mt-2 text-sm text-emerald-600 font-medium flex items-center gap-1">
                <span className="material-symbols-outlined text-[16px]">trending_up</span>
                +$850 this month
              </p>
            </div>

            <div className="rounded-2xl bg-white p-6 shadow-sm border border-slate-200">
              <div className="flex items-center gap-3 mb-4">
                <div className="flex h-10 w-10 items-center justify-center rounded-full bg-blue-50 text-blue-600">
                  <span className="material-symbols-outlined text-[20px]">autorenew</span>
                </div>
                <h3 className="text-sm font-bold text-slate-700">Monthly Auto-Save</h3>
              </div>
              <div className="text-3xl font-bold text-slate-900">$850.00</div>
              <p className="mt-2 text-sm text-slate-500 font-medium flex items-center gap-1">
                Across 3 active goals
              </p>
            </div>

            <div className="rounded-2xl bg-white p-6 shadow-sm border border-slate-200">
              <div className="flex items-center gap-3 mb-4">
                <div className="flex h-10 w-10 items-center justify-center rounded-full bg-purple-50 text-purple-600">
                  <span className="material-symbols-outlined text-[20px]">emoji_events</span>
                </div>
                <h3 className="text-sm font-bold text-slate-700">Goals Completed</h3>
              </div>
              <div className="text-3xl font-bold text-slate-900">2</div>
              <p className="mt-2 text-sm text-slate-500 font-medium flex items-center gap-1">
                <a href="#" className="text-primary hover:underline">View past goals</a>
              </p>
            </div>
          </div>

          <div className="grid grid-cols-1 gap-8 lg:grid-cols-3">
            <div className="lg:col-span-2 flex flex-col gap-6">
              <h2 className="text-xl font-bold text-slate-900">Active Goals</h2>
              
              <div className="grid grid-cols-1 gap-6 md:grid-cols-2">
                {goals.map((goal) => {
                  const percentage = Math.round((goal.current / goal.target) * 100);
                  return (
                    <div key={goal.id} className="rounded-2xl bg-white p-6 shadow-sm border border-slate-200 flex flex-col transition-transform hover:-translate-y-1 hover:shadow-md">
                      <div className="flex justify-between items-start mb-6">
                        <div className={`flex h-12 w-12 items-center justify-center rounded-xl ${goal.lightColor} ${goal.textColor}`}>
                          <span className="material-symbols-outlined text-[24px]">{goal.icon}</span>
                        </div>
                        <button className="text-slate-400 hover:text-slate-600">
                          <span className="material-symbols-outlined">more_vert</span>
                        </button>
                      </div>
                      
                      <div className="mb-1">
                        <h3 className="text-lg font-bold text-slate-900">{goal.name}</h3>
                        <p className="text-sm text-slate-500">Target: {goal.date}</p>
                      </div>
                      
                      <div className="mt-auto pt-6">
                        <div className="flex justify-between items-end mb-2">
                          <div className="flex flex-col">
                            <span className="text-2xl font-bold text-slate-900">${goal.current.toLocaleString()}</span>
                            <span className="text-xs text-slate-500">of ${goal.target.toLocaleString()}</span>
                          </div>
                          <span className="text-sm font-bold text-slate-700">{percentage}%</span>
                        </div>
                        
                        <div className="h-2.5 w-full overflow-hidden rounded-full bg-slate-100">
                          <div className={`h-full rounded-full ${goal.color}`} style={{ width: `${percentage}%` }}></div>
                        </div>
                        
                        <div className="mt-6 flex gap-3">
                          <button className="flex-1 rounded-lg bg-slate-50 py-2 text-sm font-bold text-slate-700 hover:bg-slate-100 border border-slate-200 transition-colors">
                            Edit Goal
                          </button>
                          <button className="flex-1 rounded-lg bg-primary py-2 text-sm font-bold text-white hover:bg-blue-700 shadow-sm transition-colors">
                            Add Funds
                          </button>
                        </div>
                      </div>
                    </div>
                  );
                })}
              </div>
            </div>

            <div className="flex flex-col gap-6">
              <h2 className="text-xl font-bold text-slate-900">Recent Activity</h2>
              
              <div className="rounded-2xl bg-white shadow-sm border border-slate-200">
                <div className="divide-y divide-slate-100">
                  <div className="flex items-center justify-between p-5 hover:bg-slate-50 transition-colors">
                    <div className="flex items-center gap-4">
                      <div className="flex h-10 w-10 items-center justify-center rounded-full bg-emerald-50 text-emerald-600">
                        <span className="material-symbols-outlined text-[20px]">autorenew</span>
                      </div>
                      <div className="flex flex-col">
                        <span className="text-sm font-semibold text-slate-900">Auto-save</span>
                        <span className="text-xs text-slate-500">Emergency Fund • Today</span>
                      </div>
                    </div>
                    <span className="text-sm font-bold text-emerald-600">+$500.00</span>
                  </div>

                  <div className="flex items-center justify-between p-5 hover:bg-slate-50 transition-colors">
                    <div className="flex items-center gap-4">
                      <div className="flex h-10 w-10 items-center justify-center rounded-full bg-blue-50 text-blue-600">
                        <span className="material-symbols-outlined text-[20px]">add</span>
                      </div>
                      <div className="flex flex-col">
                        <span className="text-sm font-semibold text-slate-900">Manual Transfer</span>
                        <span className="text-xs text-slate-500">Japan Trip • Oct 20</span>
                      </div>
                    </div>
                    <span className="text-sm font-bold text-emerald-600">+$200.00</span>
                  </div>

                  <div className="flex items-center justify-between p-5 hover:bg-slate-50 transition-colors">
                    <div className="flex items-center gap-4">
                      <div className="flex h-10 w-10 items-center justify-center rounded-full bg-emerald-50 text-emerald-600">
                        <span className="material-symbols-outlined text-[20px]">autorenew</span>
                      </div>
                      <div className="flex flex-col">
                        <span className="text-sm font-semibold text-slate-900">Auto-save</span>
                        <span className="text-xs text-slate-500">House Down Payment • Oct 15</span>
                      </div>
                    </div>
                    <span className="text-sm font-bold text-emerald-600">+$350.00</span>
                  </div>
                  
                  <div className="p-4 text-center border-t border-slate-100">
                    <button className="text-sm font-medium text-primary hover:text-blue-700">View All Activity</button>
                  </div>
                </div>
              </div>
              
              <div className="rounded-2xl bg-gradient-to-br from-slate-900 to-slate-800 p-6 text-white shadow-lg mt-2">
                <div className="flex items-center gap-2 mb-3 text-blue-300">
                  <span className="material-symbols-outlined text-[20px]">lightbulb</span>
                  <h3 className="text-sm font-bold uppercase tracking-wider">Pro Tip</h3>
                </div>
                <p className="text-sm leading-relaxed text-slate-300 mb-4">
                  You're on track to hit your Emergency Fund goal 2 months early! Consider increasing your House Down Payment contribution.
                </p>
                <button className="text-sm font-bold text-white hover:text-blue-300 transition-colors">
                  Adjust Contributions &rarr;
                </button>
              </div>
            </div>
          </div>
        </div>
      </main>
    </div>
  );
}
