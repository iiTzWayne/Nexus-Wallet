import React from 'react';

interface SidebarProps {
  currentScreen: string;
  setCurrentScreen: (screen: string) => void;
}

export default function Sidebar({ currentScreen, setCurrentScreen }: SidebarProps) {
  const navItems = [
    { id: 'dashboard', icon: 'dashboard', label: 'Dashboard' },
    { id: 'transactions', icon: 'receipt_long', label: 'Transactions' },
    { id: 'billpay', icon: 'payments', label: 'Bill Pay' },
    { id: 'cards', icon: 'credit_card', label: 'Cards' },
    { id: 'savings', icon: 'savings', label: 'Savings Goals' },
    { id: 'ai', icon: 'smart_toy', label: 'AI Assistant' },
    { id: 'settings', icon: 'settings', label: 'Settings' },
  ];

  return (
    <aside className="hidden lg:flex w-72 flex-col border-r border-slate-200 bg-white h-full flex-shrink-0 z-20">
      <div className="p-6 flex items-center gap-3">
        <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-primary text-white shadow-lg shadow-primary/30">
          <span className="material-symbols-outlined text-[24px]">account_balance_wallet</span>
        </div>
        <div className="flex flex-col">
          <h1 className="text-slate-900 text-base font-bold leading-normal">Nexus</h1>
          <p className="text-slate-500 text-xs font-normal leading-normal">Customer Portal</p>
        </div>
      </div>
      
      <div className="p-4">
        <div className="flex items-center gap-3 p-3 rounded-xl bg-slate-50 border border-slate-100 cursor-pointer hover:bg-slate-100 transition-colors">
          <div className="bg-center bg-no-repeat bg-cover rounded-full size-10 flex-shrink-0" style={{ backgroundImage: 'url("https://lh3.googleusercontent.com/aida-public/AB6AXuDT1kUcdJoCncO8NH2VlWNtYpqrupFB8fVMk063eWkVK4B2Veigd6A4JD4JZLGJSGwajDLghxEIiM1xpzaoyHqMCXEjvxv2evMa1OvE0U3ZlKZvfEIjHsXTHgxj0KV6Xo0dZuubN2hIY4yRju9jpTywZC17mO64MLfHI_Shru7HvkyQLZQg8Rimu-c4Y6dI5Kozkepgah1OrF_tVjVBEzOL1fzVUuhtg3DK7VcAcLbiaSmB1ytfPVj_U976GwKaKk126uF_ShzTHLOJ")' }}></div>
          <div className="flex flex-col overflow-hidden">
            <h1 className="text-sm font-bold truncate text-slate-900">Alex Morgan</h1>
            <p className="text-slate-500 text-xs truncate">Premium Member</p>
          </div>
        </div>
      </div>

      <nav className="flex flex-col gap-2 px-4 mt-2 flex-1 overflow-y-auto">
        {navItems.map((item) => {
          const isActive = currentScreen === item.id;
          return (
            <button
              key={item.id}
              onClick={() => setCurrentScreen(item.id)}
              className={`flex items-center gap-3 px-3 py-3 rounded-lg transition-colors text-left ${
                isActive 
                  ? 'bg-primary/10 text-primary' 
                  : 'text-slate-600 hover:bg-slate-50'
              }`}
            >
              <span className={`material-symbols-outlined text-[24px] ${isActive ? 'fill' : ''}`}>
                {item.icon}
              </span>
              <p className={`text-sm leading-normal ${isActive ? 'font-bold' : 'font-medium'}`}>
                {item.label}
              </p>
            </button>
          );
        })}
      </nav>

      <div className="mt-auto p-4 border-t border-slate-200">
        <button 
          onClick={() => setCurrentScreen('login')}
          className="flex items-center gap-3 px-3 py-3 w-full rounded-lg text-slate-600 hover:bg-slate-50 transition-colors"
        >
          <span className="material-symbols-outlined text-[24px]">logout</span>
          <p className="text-sm font-medium leading-normal">Sign Out</p>
        </button>
      </div>
    </aside>
  );
}
