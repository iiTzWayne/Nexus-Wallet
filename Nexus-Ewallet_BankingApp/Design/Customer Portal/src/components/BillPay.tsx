import React from 'react';

export default function BillPay() {
  return (
    <div className="flex flex-1 flex-col overflow-hidden bg-background-light">
      <header className="flex h-16 items-center justify-between border-b border-slate-200 bg-white px-6 py-3 shrink-0">
        <div className="flex items-center gap-4 flex-1">
          <button className="lg:hidden text-slate-600">
            <span className="material-symbols-outlined">menu</span>
          </button>
          <div className="hidden sm:flex relative max-w-md w-full">
            <span className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400 material-symbols-outlined text-[20px]">search</span>
            <input className="h-10 w-full rounded-lg bg-slate-50 border border-slate-100 pl-10 text-sm text-slate-900 placeholder:text-slate-500 focus:border-primary focus:ring-1 focus:ring-primary outline-none transition-all" placeholder="Search transactions, bills..." type="text"/>
          </div>
        </div>
        <div className="flex items-center gap-6">
          <div className="hidden md:flex items-center gap-4 text-sm font-medium text-slate-600">
            <a href="#" className="hover:text-slate-900">Support</a>
            <a href="#" className="hover:text-slate-900">Locations</a>
          </div>
          <div className="h-6 w-px bg-slate-200 hidden md:block"></div>
          <div className="flex items-center gap-3">
            <button className="relative flex h-10 w-10 items-center justify-center rounded-full text-slate-600 hover:bg-slate-100 transition-colors">
              <span className="material-symbols-outlined text-[20px]">notifications</span>
              <span className="absolute right-2.5 top-2.5 h-2 w-2 rounded-full bg-red-500 border-2 border-white"></span>
            </button>
            <button className="flex h-10 w-10 items-center justify-center rounded-full text-slate-600 hover:bg-slate-100 transition-colors">
              <span className="material-symbols-outlined text-[20px]">mail</span>
            </button>
          </div>
        </div>
      </header>
      
      <main className="flex-1 overflow-y-auto p-4 md:p-8">
        <div className="mx-auto max-w-6xl">
          <div className="mb-8 flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
            <div>
              <h1 className="text-3xl font-bold text-slate-900">Bill Management Hub</h1>
              <p className="mt-1 text-slate-500">Stay on top of your financial obligations with smart scheduling and insights.</p>
            </div>
            <button className="flex items-center justify-center gap-2 rounded-lg bg-slate-900 px-5 py-2.5 text-sm font-bold text-white shadow-sm hover:bg-slate-800 transition-colors">
              <span className="material-symbols-outlined text-[18px]">add</span>
              Add New Biller
            </button>
          </div>

          <div className="mb-8 grid grid-cols-1 gap-6 md:grid-cols-3">
            {/* Total Due Card */}
            <div className="relative overflow-hidden rounded-2xl bg-white p-6 shadow-sm border border-slate-200">
              <div className="absolute right-4 top-4 text-slate-100">
                <span className="material-symbols-outlined text-[80px]">calendar_month</span>
              </div>
              <div className="relative z-10 flex h-full flex-col justify-between">
                <div>
                  <h3 className="text-xs font-bold uppercase tracking-wider text-slate-500">Total Due This Week</h3>
                  <div className="mt-2 text-3xl font-bold text-slate-900">$345.19</div>
                </div>
                <div className="mt-4 inline-flex items-center gap-1 self-start rounded-md bg-emerald-50 px-2 py-1 text-xs font-medium text-emerald-700">
                  <span className="material-symbols-outlined text-[14px]">trending_down</span>
                  12% less than last week
                </div>
              </div>
            </div>

            {/* Projected Balance Card */}
            <div className="relative overflow-hidden rounded-2xl bg-white p-6 shadow-sm border border-slate-200">
              <div className="absolute right-4 top-4 text-purple-50">
                <span className="material-symbols-outlined text-[80px]">savings</span>
              </div>
              <div className="relative z-10 flex h-full flex-col justify-between">
                <div>
                  <h3 className="text-xs font-bold uppercase tracking-wider text-slate-500">Projected Balance</h3>
                  <div className="mt-2 text-3xl font-bold text-slate-900">$2,450.80</div>
                </div>
                <div className="mt-4 text-sm text-slate-500">
                  After all bills paid
                </div>
              </div>
            </div>

            {/* Quick Action Card */}
            <div className="relative overflow-hidden rounded-2xl bg-primary p-6 text-white shadow-md">
              <div className="absolute right-0 top-0 h-full w-full opacity-20" style={{ background: 'linear-gradient(135deg, transparent 0%, rgba(255,255,255,0.8) 100%)' }}></div>
              <div className="absolute right-4 top-4 text-white/20">
                <span className="material-symbols-outlined text-[80px]">bolt</span>
              </div>
              <div className="relative z-10 flex h-full flex-col justify-between">
                <div>
                  <h3 className="text-xs font-bold uppercase tracking-wider text-blue-200">Quick Action</h3>
                  <div className="mt-2 text-2xl font-bold">2 Bills Due Soon</div>
                  <p className="mt-1 text-sm text-blue-100">Metro Electric & FiberNet</p>
                </div>
                <button className="mt-4 w-full rounded-lg bg-white/20 px-4 py-2 text-sm font-bold text-white backdrop-blur-sm hover:bg-white/30 transition-colors">
                  Review & Pay All
                </button>
              </div>
            </div>
          </div>

          <div className="grid grid-cols-1 gap-8 lg:grid-cols-3">
            <div className="lg:col-span-2 flex flex-col gap-6">
              {/* Upcoming Bills */}
              <div>
                <div className="mb-4 flex items-center justify-between">
                  <div className="flex items-center gap-2">
                    <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-blue-50 text-primary">
                      <span className="material-symbols-outlined text-[18px]">receipt_long</span>
                    </div>
                    <h2 className="text-lg font-bold text-slate-900">Upcoming Bills</h2>
                  </div>
                  <a href="#" className="flex items-center gap-1 text-sm font-medium text-primary hover:text-blue-700">
                    View History
                    <span className="material-symbols-outlined text-[16px]">arrow_forward</span>
                  </a>
                </div>

                <div className="flex flex-col gap-4">
                  {/* Bill 1 */}
                  <div className="flex flex-col gap-4 rounded-xl border-l-4 border-orange-500 bg-white p-5 shadow-sm sm:flex-row sm:items-center sm:justify-between">
                    <div className="flex items-center gap-4">
                      <div className="flex h-12 w-12 shrink-0 items-center justify-center rounded-full bg-orange-50 text-orange-500">
                        <span className="material-symbols-outlined text-[24px]">bolt</span>
                      </div>
                      <div>
                        <div className="flex items-center gap-2">
                          <h3 className="font-bold text-slate-900">Metro Electric</h3>
                          <span className="rounded-full bg-red-50 px-2 py-0.5 text-[10px] font-bold text-red-600 uppercase tracking-wider">In 2 Days</span>
                        </div>
                        <p className="text-sm text-slate-500">Bill #4920 • Monthly Usage</p>
                      </div>
                    </div>
                    <div className="flex items-center justify-between sm:gap-6">
                      <div className="text-right">
                        <div className="text-xl font-bold text-slate-900">$145.20</div>
                        <div className="text-xs text-slate-500">Due Oct 15</div>
                      </div>
                      <div className="flex items-center gap-4">
                        <div className="flex flex-col items-center">
                          <div className="relative inline-flex h-6 w-11 items-center rounded-full bg-slate-200">
                            <span className="inline-block h-4 w-4 translate-x-1 rounded-full bg-white transition-transform"></span>
                          </div>
                          <span className="mt-1 text-[10px] text-slate-500">Auto-Pay</span>
                        </div>
                        <button className="rounded-lg bg-slate-900 px-5 py-2 text-sm font-bold text-white hover:bg-slate-800 transition-colors">
                          Pay Now
                        </button>
                      </div>
                    </div>
                  </div>

                  {/* Bill 2 */}
                  <div className="flex flex-col gap-4 rounded-xl border-l-4 border-primary bg-white p-5 shadow-sm sm:flex-row sm:items-center sm:justify-between">
                    <div className="flex items-center gap-4">
                      <div className="flex h-12 w-12 shrink-0 items-center justify-center rounded-full bg-blue-50 text-primary">
                        <span className="material-symbols-outlined text-[24px]">wifi</span>
                      </div>
                      <div>
                        <h3 className="font-bold text-slate-900">FiberNet</h3>
                        <p className="text-sm text-slate-500">Internet Services</p>
                      </div>
                    </div>
                    <div className="flex items-center justify-between sm:gap-6">
                      <div className="text-right">
                        <div className="text-xl font-bold text-slate-900">$89.99</div>
                        <div className="text-xs text-slate-500">Due Oct 18</div>
                      </div>
                      <div className="flex items-center gap-4">
                        <div className="flex flex-col items-center">
                          <div className="relative inline-flex h-6 w-11 items-center rounded-full bg-emerald-500">
                            <span className="inline-block h-4 w-4 translate-x-6 rounded-full bg-white transition-transform"></span>
                          </div>
                          <span className="mt-1 text-[10px] font-medium text-emerald-600">On</span>
                        </div>
                        <button className="rounded-lg bg-slate-100 px-5 py-2 text-sm font-bold text-slate-400 cursor-not-allowed">
                          Scheduled
                        </button>
                      </div>
                    </div>
                  </div>

                  {/* Bill 3 */}
                  <div className="flex flex-col gap-4 rounded-xl border-l-4 border-purple-500 bg-white p-5 shadow-sm sm:flex-row sm:items-center sm:justify-between">
                    <div className="flex items-center gap-4">
                      <div className="flex h-12 w-12 shrink-0 items-center justify-center rounded-full bg-purple-50 text-purple-500">
                        <span className="material-symbols-outlined text-[24px]">credit_card</span>
                      </div>
                      <div>
                        <h3 className="font-bold text-slate-900">Platinum Card</h3>
                        <p className="text-sm text-slate-500">Statement Balance</p>
                      </div>
                    </div>
                    <div className="flex items-center justify-between sm:gap-6">
                      <div className="text-right">
                        <div className="text-xl font-bold text-slate-900">$450.00</div>
                        <div className="text-xs text-slate-500">Due Oct 24</div>
                      </div>
                      <div className="flex items-center gap-4">
                        <div className="flex flex-col items-center">
                          <div className="relative inline-flex h-6 w-11 items-center rounded-full bg-slate-200">
                            <span className="inline-block h-4 w-4 translate-x-1 rounded-full bg-white transition-transform"></span>
                          </div>
                          <span className="mt-1 text-[10px] text-slate-500">Auto-Pay</span>
                        </div>
                        <button className="rounded-lg bg-slate-900 px-5 py-2 text-sm font-bold text-white hover:bg-slate-800 transition-colors">
                          Pay Now
                        </button>
                      </div>
                    </div>
                  </div>
                </div>
                
                <button className="mt-4 flex w-full items-center justify-center gap-1 text-sm font-medium text-slate-500 hover:text-slate-700">
                  Show 2 more bills
                  <span className="material-symbols-outlined text-[18px]">expand_more</span>
                </button>
              </div>

              {/* Recurring Subscriptions */}
              <div className="mt-4 rounded-xl border border-slate-200 bg-white p-5 shadow-sm">
                <div className="flex items-center justify-between">
                  <div className="flex items-center gap-3">
                    <div className="flex h-10 w-10 items-center justify-center rounded-lg bg-purple-50 text-purple-600">
                      <span className="material-symbols-outlined text-[20px]">subscriptions</span>
                    </div>
                    <h2 className="text-lg font-bold text-slate-900">Recurring Subscriptions</h2>
                  </div>
                  <button className="text-slate-400 hover:text-slate-600">
                    <span className="material-symbols-outlined">filter_list</span>
                  </button>
                </div>
              </div>
            </div>

            <div className="flex flex-col gap-6">
              {/* Calendar */}
              <div className="rounded-xl border border-slate-200 bg-white p-6 shadow-sm">
                <div className="mb-6 flex items-center justify-between">
                  <h2 className="text-lg font-bold text-slate-900">Calendar</h2>
                  <div className="flex items-center gap-2 rounded-lg bg-slate-50 px-2 py-1">
                    <button className="flex h-6 w-6 items-center justify-center rounded text-slate-400 hover:bg-slate-200 hover:text-slate-700">
                      <span className="material-symbols-outlined text-[16px]">chevron_left</span>
                    </button>
                    <span className="text-xs font-bold text-slate-700">October 2023</span>
                    <button className="flex h-6 w-6 items-center justify-center rounded text-slate-400 hover:bg-slate-200 hover:text-slate-700">
                      <span className="material-symbols-outlined text-[16px]">chevron_right</span>
                    </button>
                  </div>
                </div>

                <div className="grid grid-cols-7 gap-1 text-center text-xs">
                  <div className="py-2 font-medium text-slate-400">S</div>
                  <div className="py-2 font-medium text-slate-400">M</div>
                  <div className="py-2 font-medium text-slate-400">T</div>
                  <div className="py-2 font-medium text-slate-400">W</div>
                  <div className="py-2 font-medium text-slate-400">T</div>
                  <div className="py-2 font-medium text-slate-400">F</div>
                  <div className="py-2 font-medium text-slate-400">S</div>

                  {/* Empty days */}
                  <div></div>
                  <div className="py-2 text-slate-700">1</div>
                  <div className="py-2 text-slate-700">2</div>
                  <div className="py-2 text-slate-700">3</div>
                  <div className="py-2 text-slate-700">4</div>
                  <div className="py-2 text-slate-700">5</div>
                  
                  <div className="py-2 text-slate-700">6</div>
                  <div className="py-2 text-slate-700">7</div>
                  <div className="py-2 text-slate-700">8</div>
                  <div className="py-2 text-slate-700">9</div>
                  <div className="py-2 text-slate-700">10</div>
                  <div className="py-2 text-slate-700">11</div>
                  <div className="py-2 text-slate-700">12</div>

                  <div className="relative mx-auto flex h-8 w-8 items-center justify-center rounded-full bg-slate-900 font-bold text-white">
                    13
                  </div>
                  <div className="py-2 text-slate-700">14</div>
                  <div className="relative mx-auto flex h-8 w-8 items-center justify-center rounded-full bg-blue-100 font-bold text-primary">
                    15
                    <span className="absolute -top-1 -right-1 h-2 w-2 rounded-full bg-orange-500 border border-white"></span>
                  </div>
                  <div className="py-2 text-slate-700">16</div>
                  <div className="py-2 text-slate-700">17</div>
                  <div className="relative mx-auto flex h-8 w-8 items-center justify-center rounded-full bg-blue-100 font-bold text-primary">
                    18
                  </div>
                  <div className="py-2 text-slate-700">19</div>

                  <div className="py-2 text-slate-700">20</div>
                  <div className="py-2 text-slate-700">21</div>
                  <div className="py-2 text-slate-700">22</div>
                  <div className="py-2 text-slate-700">23</div>
                  <div className="relative mx-auto flex h-8 w-8 items-center justify-center rounded-full bg-blue-100 font-bold text-primary">
                    24
                    <span className="absolute bottom-1 h-1 w-1 rounded-full bg-primary"></span>
                  </div>
                  <div className="py-2 text-slate-700">25</div>
                  <div className="py-2 text-slate-700">26</div>

                  <div className="py-2 text-slate-700">27</div>
                  <div className="py-2 text-slate-700">28</div>
                  <div className="py-2 text-slate-700">29</div>
                  <div className="py-2 text-slate-700">30</div>
                  <div className="py-2 text-slate-700">31</div>
                </div>
              </div>

              {/* Today's Schedule */}
              <div>
                <h3 className="mb-3 text-xs font-bold uppercase tracking-wider text-slate-500">Today's Schedule</h3>
                <div className="flex items-center gap-4 rounded-xl border border-emerald-100 bg-emerald-50/50 p-4">
                  <div className="flex h-10 w-10 items-center justify-center rounded-full bg-emerald-100 text-emerald-600">
                    <span className="material-symbols-outlined text-[20px]">check</span>
                  </div>
                  <div>
                    <h4 className="font-bold text-slate-900">All clear today</h4>
                    <p className="text-sm text-slate-500">Relax, no payments due.</p>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </main>
    </div>
  );
}
