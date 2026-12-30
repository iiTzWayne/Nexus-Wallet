import React from 'react';

export default function AIAssistant() {
  return (
    <div className="flex flex-1 overflow-hidden bg-background-light">
      {/* Main Chat Area */}
      <div className="flex flex-1 flex-col border-r border-slate-200 bg-white">
        {/* Chat Header */}
        <header className="flex h-16 items-center justify-between border-b border-slate-200 px-6 py-3 shrink-0">
          <div className="flex items-center gap-3">
            <div className="flex h-10 w-10 items-center justify-center rounded-full bg-primary text-white shadow-sm">
              <span className="material-symbols-outlined text-[20px]">smart_toy</span>
            </div>
            <div className="flex flex-col">
              <h2 className="text-base font-bold text-slate-900">FinBot</h2>
              <div className="flex items-center gap-1.5 text-xs text-slate-500">
                <span className="h-1.5 w-1.5 rounded-full bg-emerald-500"></span>
                Active Now • Bank-grade Security
              </div>
            </div>
          </div>
          <button className="flex h-10 w-10 items-center justify-center rounded-full text-slate-400 hover:bg-slate-100 hover:text-slate-600 transition-colors">
            <span className="material-symbols-outlined text-[20px]">delete</span>
          </button>
        </header>

        {/* Chat Messages */}
        <div className="flex-1 overflow-y-auto p-6">
          <div className="flex flex-col gap-6">
            <div className="flex justify-center">
              <span className="rounded-full bg-slate-100 px-3 py-1 text-xs font-medium text-slate-500">Today, Oct 24</span>
            </div>

            {/* Bot Message 1 */}
            <div className="flex gap-4 max-w-2xl">
              <div className="flex h-8 w-8 shrink-0 items-center justify-center rounded-full bg-primary text-white shadow-sm mt-1">
                <span className="material-symbols-outlined text-[16px]">smart_toy</span>
              </div>
              <div className="flex flex-col gap-1">
                <div className="flex items-center gap-2 text-xs text-slate-500">
                  <span className="font-medium text-slate-700">FinBot</span>
                  <span>•</span>
                  <span>09:41 AM</span>
                </div>
                <div className="rounded-2xl rounded-tl-none border border-slate-200 bg-white p-4 text-[15px] text-slate-800 shadow-sm leading-relaxed">
                  Hello, Alex. I've noticed your subscription to Netflix is due tomorrow. How can I help you manage your finances today?
                </div>
              </div>
            </div>

            {/* User Message */}
            <div className="flex gap-4 max-w-2xl self-end flex-row-reverse">
              <div className="h-8 w-8 shrink-0 overflow-hidden rounded-full bg-slate-200 mt-1 shadow-sm">
                <div className="h-full w-full bg-cover bg-center" style={{ backgroundImage: 'url("https://lh3.googleusercontent.com/aida-public/AB6AXuDT1kUcdJoCncO8NH2VlWNtYpqrupFB8fVMk063eWkVK4B2Veigd6A4JD4JZLGJSGwajDLghxEIiM1xpzaoyHqMCXEjvxv2evMa1OvE0U3ZlKZvfEIjHsXTHgxj0KV6Xo0dZuubN2hIY4yRju9jpTywZC17mO64MLfHI_Shru7HvkyQLZQg8Rimu-c4Y6dI5Kozkepgah1OrF_tVjVBEzOL1fzVUuhtg3DK7VcAcLbiaSmB1ytfPVj_U976GwKaKk126uF_ShzTHLOJ")' }}></div>
              </div>
              <div className="flex flex-col gap-1 items-end">
                <div className="flex items-center gap-2 text-xs text-slate-500">
                  <span>09:42 AM</span>
                  <span>•</span>
                  <span className="font-medium text-slate-700">You</span>
                </div>
                <div className="rounded-2xl rounded-tr-none bg-primary p-4 text-[15px] text-white shadow-sm leading-relaxed">
                  How much did I spend on coffee this month?
                </div>
              </div>
            </div>

            {/* Bot Message 2 */}
            <div className="flex gap-4 max-w-2xl">
              <div className="flex h-8 w-8 shrink-0 items-center justify-center rounded-full bg-primary text-white shadow-sm mt-1">
                <span className="material-symbols-outlined text-[16px]">smart_toy</span>
              </div>
              <div className="flex flex-col gap-1 w-full">
                <div className="flex items-center gap-2 text-xs text-slate-500">
                  <span className="font-medium text-slate-700">FinBot</span>
                  <span>•</span>
                  <span>09:42 AM</span>
                </div>
                <div className="rounded-2xl rounded-tl-none border border-slate-200 bg-white p-4 text-[15px] text-slate-800 shadow-sm leading-relaxed">
                  <p className="mb-4">You've spent <strong className="font-bold text-slate-900">$45.50</strong> on coffee in October. That's <span className="font-bold text-emerald-600">10% less</span> than last month.</p>
                  
                  <div className="rounded-xl border border-slate-100 bg-slate-50 p-4 mb-2">
                    <div className="flex items-center gap-3 mb-3">
                      <div className="flex h-10 w-10 items-center justify-center rounded-full bg-orange-100 text-orange-600">
                        <span className="material-symbols-outlined text-[20px]">local_cafe</span>
                      </div>
                      <div className="flex-1">
                        <div className="flex justify-between text-sm mb-1">
                          <span className="font-medium text-slate-700">Coffee Budget</span>
                          <span className="font-bold text-slate-900">$45.50 <span className="text-slate-500 font-normal">/ $60.00</span></span>
                        </div>
                        <div className="h-2 w-full overflow-hidden rounded-full bg-slate-200">
                          <div className="h-full w-[75%] rounded-full bg-orange-500"></div>
                        </div>
                      </div>
                    </div>
                  </div>
                  
                  <div className="flex items-center gap-2 mt-2 text-slate-400">
                    <button className="flex h-8 w-8 items-center justify-center rounded-full hover:bg-slate-100 hover:text-slate-600 transition-colors">
                      <span className="material-symbols-outlined text-[18px]">thumb_up</span>
                    </button>
                    <button className="flex h-8 w-8 items-center justify-center rounded-full hover:bg-slate-100 hover:text-slate-600 transition-colors">
                      <span className="material-symbols-outlined text-[18px]">thumb_down</span>
                    </button>
                  </div>
                </div>
              </div>
            </div>

            {/* Typing Indicator */}
            <div className="flex gap-4 max-w-2xl">
              <div className="flex h-8 w-8 shrink-0 items-center justify-center rounded-full bg-primary text-white shadow-sm mt-1">
                <span className="material-symbols-outlined text-[16px]">smart_toy</span>
              </div>
              <div className="flex flex-col gap-1">
                <div className="rounded-2xl rounded-tl-none border border-slate-200 bg-white px-4 py-3 shadow-sm">
                  <div className="flex gap-1">
                    <span className="h-2 w-2 rounded-full bg-slate-300 animate-bounce" style={{ animationDelay: '0ms' }}></span>
                    <span className="h-2 w-2 rounded-full bg-slate-300 animate-bounce" style={{ animationDelay: '150ms' }}></span>
                    <span className="h-2 w-2 rounded-full bg-slate-300 animate-bounce" style={{ animationDelay: '300ms' }}></span>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        {/* Input Area */}
        <div className="border-t border-slate-200 bg-white p-4">
          <div className="mx-auto max-w-3xl">
            {/* Suggestions */}
            <div className="mb-4 flex flex-wrap gap-2">
              <button className="flex items-center gap-2 rounded-full border border-slate-200 bg-white px-4 py-1.5 text-sm font-medium text-slate-600 hover:bg-slate-50 hover:text-primary transition-colors">
                <span className="material-symbols-outlined text-[16px]">account_balance</span>
                Check Balance
              </button>
              <button className="flex items-center gap-2 rounded-full border border-slate-200 bg-white px-4 py-1.5 text-sm font-medium text-slate-600 hover:bg-slate-50 hover:text-primary transition-colors">
                <span className="material-symbols-outlined text-[16px]">receipt_long</span>
                Find last transaction
              </button>
              <button className="flex items-center gap-2 rounded-full border border-slate-200 bg-white px-4 py-1.5 text-sm font-medium text-slate-600 hover:bg-slate-50 hover:text-primary transition-colors">
                <span className="material-symbols-outlined text-[16px]">savings</span>
                Saving tips
              </button>
            </div>

            {/* Input Field */}
            <div className="relative flex items-center rounded-2xl border border-slate-200 bg-slate-50 p-2 shadow-sm focus-within:border-primary focus-within:ring-1 focus-within:ring-primary transition-all">
              <button className="flex h-10 w-10 items-center justify-center rounded-full text-slate-400 hover:bg-slate-200 hover:text-slate-600 transition-colors">
                <span className="material-symbols-outlined text-[24px]">add_circle</span>
              </button>
              <input 
                className="flex-1 bg-transparent px-3 py-2 text-[15px] text-slate-900 placeholder:text-slate-500 outline-none" 
                placeholder="Ask FinBot about your finances..." 
                type="text"
              />
              <div className="flex items-center gap-1 pr-1">
                <button className="flex h-10 w-10 items-center justify-center rounded-full text-slate-400 hover:bg-slate-200 hover:text-slate-600 transition-colors">
                  <span className="material-symbols-outlined text-[24px]">mic</span>
                </button>
                <button className="flex h-10 w-10 items-center justify-center rounded-full bg-primary text-white shadow-sm hover:bg-blue-700 transition-colors">
                  <span className="material-symbols-outlined text-[20px]">arrow_upward</span>
                </button>
              </div>
            </div>
            
            <div className="mt-3 flex items-center justify-center gap-1 text-xs text-slate-400">
              <span className="material-symbols-outlined text-[14px]">lock</span>
              Your conversations are encrypted and secure.
            </div>
          </div>
        </div>
      </div>

      {/* Right Sidebar - Smart Insights */}
      <div className="hidden w-80 flex-col bg-slate-50 lg:flex shrink-0 border-l border-slate-200">
        <div className="flex h-16 items-center gap-2 border-b border-slate-200 px-6 shrink-0">
          <span className="material-symbols-outlined text-primary">insights</span>
          <h2 className="text-base font-bold text-slate-900">Smart Insights</h2>
        </div>
        
        <div className="flex-1 overflow-y-auto p-6 flex flex-col gap-8">
          {/* Spending Trend */}
          <div>
            <div className="mb-4 flex items-center justify-between">
              <h3 className="text-sm font-bold text-slate-900">Spending Trend</h3>
              <span className="rounded-full bg-emerald-100 px-2 py-0.5 text-xs font-bold text-emerald-700">-4.2%</span>
            </div>
            
            <div className="rounded-xl bg-white p-4 shadow-sm border border-slate-100 mb-3">
              <div className="flex h-24 items-end justify-between gap-2">
                <div className="w-full rounded-t-sm bg-slate-200" style={{ height: '40%' }}></div>
                <div className="w-full rounded-t-sm bg-slate-200" style={{ height: '60%' }}></div>
                <div className="w-full rounded-t-sm bg-slate-200" style={{ height: '30%' }}></div>
                <div className="w-full rounded-t-sm bg-slate-200" style={{ height: '80%' }}></div>
                <div className="w-full rounded-t-sm bg-primary" style={{ height: '50%' }}></div>
              </div>
            </div>
            
            <p className="text-xs text-slate-500 leading-relaxed">
              You are spending less than average this week. Good job!
            </p>
          </div>

          {/* Upcoming Bills */}
          <div>
            <h3 className="mb-4 text-sm font-bold text-slate-900">Upcoming Bills</h3>
            <div className="flex flex-col gap-3">
              <div className="flex items-center justify-between rounded-xl bg-white p-4 shadow-sm border border-slate-100">
                <div className="flex items-center gap-3">
                  <div className="flex h-10 w-10 items-center justify-center rounded-full bg-red-50 text-red-500 font-bold text-lg">
                    N
                  </div>
                  <div className="flex flex-col">
                    <span className="text-sm font-bold text-slate-900">Netflix</span>
                    <span className="text-xs font-medium text-red-500">Due Tomorrow</span>
                  </div>
                </div>
                <span className="font-bold text-slate-900">$15.99</span>
              </div>
              
              <div className="flex items-center justify-between rounded-xl bg-white p-4 shadow-sm border border-slate-100">
                <div className="flex items-center gap-3">
                  <div className="flex h-10 w-10 items-center justify-center rounded-full bg-yellow-50 text-yellow-600">
                    <span className="material-symbols-outlined text-[20px]">bolt</span>
                  </div>
                  <div className="flex flex-col">
                    <span className="text-sm font-bold text-slate-900">Electricity</span>
                    <span className="text-xs text-slate-500">Due in 5 days</span>
                  </div>
                </div>
                <span className="font-bold text-slate-900">$120.50</span>
              </div>
            </div>
          </div>

          {/* Security Tip */}
          <div className="rounded-xl border border-blue-100 bg-blue-50 p-5">
            <div className="mb-2 flex items-center gap-2 text-primary">
              <span className="material-symbols-outlined text-[20px]">security</span>
              <h3 className="text-sm font-bold">Security Tip</h3>
            </div>
            <p className="mb-3 text-xs text-slate-600 leading-relaxed">
              Enable 2FA on your account settings to add an extra layer of protection for your large transfers.
            </p>
            <a href="#" className="text-xs font-bold text-primary hover:text-blue-700">Review Settings</a>
          </div>
        </div>
      </div>
    </div>
  );
}
