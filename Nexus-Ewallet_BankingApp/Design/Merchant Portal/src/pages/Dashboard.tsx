import { Search, Bell, PlusCircle, TrendingUp, CreditCard, Landmark, Wallet, Rocket } from 'lucide-react';
import { Link } from 'react-router-dom';

export default function Dashboard() {
  return (
    <div className="flex flex-col min-h-screen">
      {/* Header */}
      <header className="sticky top-0 z-10 bg-white/80 backdrop-blur-md border-b border-slate-200 px-8 py-4 flex items-center justify-between">
        <div className="flex items-center gap-4 w-1/3">
          <div className="relative w-full max-w-sm">
            <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" size={18} />
            <input 
              type="text" 
              placeholder="Search transactions, customers..." 
              className="w-full bg-slate-100 border-none rounded-lg pl-10 pr-4 py-2 text-sm focus:ring-2 focus:ring-blue-500/50 outline-none"
            />
          </div>
        </div>
        <div className="flex items-center gap-4">
          <button className="w-10 h-10 flex items-center justify-center rounded-lg bg-slate-100 text-slate-600 relative">
            <Bell size={20} />
            <span className="absolute top-2 right-2 w-2 h-2 bg-red-500 rounded-full border-2 border-white"></span>
          </button>
          <div className="h-6 w-px bg-slate-200 mx-2"></div>
          <div className="flex items-center gap-3">
            <div className="text-right hidden sm:block">
              <p className="text-sm font-semibold text-slate-900">Thompson Electronics</p>
              <p className="text-[10px] text-blue-600 font-bold uppercase tracking-wider">Verified Merchant</p>
            </div>
          </div>
        </div>
      </header>

      <div className="p-8 space-y-8 flex-1">
        {/* Page Title & Primary Action */}
        <div className="flex flex-col md:flex-row justify-between items-start md:items-center gap-4">
          <div>
            <h2 className="text-3xl font-black tracking-tight text-slate-900">Dashboard Overview</h2>
            <p className="text-slate-500 mt-1">Welcome back, Thompson. Here's what's happening today.</p>
          </div>
          <Link 
            to="/create-payment"
            className="bg-blue-600 hover:bg-blue-700 text-white px-6 py-3 rounded-xl font-bold flex items-center gap-2 transition-all shadow-lg shadow-blue-600/20"
          >
            <PlusCircle size={20} />
            Create New Payment
          </Link>
        </div>

        {/* Stats Cards */}
        <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
          <div className="bg-white p-6 rounded-2xl border border-slate-200 shadow-sm relative overflow-hidden group">
            <div className="absolute -right-4 -top-4 w-24 h-24 bg-blue-50 rounded-full group-hover:scale-110 transition-transform"></div>
            <div className="flex justify-between items-start mb-4 relative z-10">
              <p className="text-slate-500 font-medium">Total Revenue</p>
              <div className="flex bg-slate-100 p-1 rounded-lg text-[10px] font-bold">
                <span className="px-2 py-1 bg-white rounded shadow-sm text-blue-600 uppercase">USD</span>
                <span className="px-2 py-1 text-slate-400 uppercase">EUR</span>
              </div>
            </div>
            <h3 className="text-3xl font-black text-slate-900 relative z-10">$128,450.00</h3>
            <div className="flex items-center gap-1 mt-2 text-emerald-500 font-bold text-sm relative z-10">
              <TrendingUp size={16} />
              +12.5% vs last month
            </div>
          </div>

          <div className="bg-white p-6 rounded-2xl border border-slate-200 shadow-sm relative overflow-hidden group">
            <div className="absolute -right-4 -top-4 w-24 h-24 bg-blue-50 rounded-full group-hover:scale-110 transition-transform"></div>
            <p className="text-slate-500 font-medium mb-4 relative z-10">Successful Payments</p>
            <h3 className="text-3xl font-black text-slate-900 relative z-10">1,248</h3>
            <div className="flex items-center gap-1 mt-2 text-emerald-500 font-bold text-sm relative z-10">
              <TrendingUp size={16} />
              +4.2% daily average
            </div>
          </div>

          <div className="bg-white p-6 rounded-2xl border border-slate-200 shadow-sm relative overflow-hidden group">
            <div className="absolute -right-4 -top-4 w-24 h-24 bg-blue-50 rounded-full group-hover:scale-110 transition-transform"></div>
            <p className="text-slate-500 font-medium mb-4 relative z-10">Pending Payouts</p>
            <h3 className="text-3xl font-black text-slate-900 relative z-10">$14,205.12</h3>
            <div className="flex items-center gap-1 mt-2 text-slate-400 font-bold text-sm relative z-10">
              Scheduled for Oct 24
            </div>
          </div>
        </div>

        <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
          {/* Recent Sales Table */}
          <div className="lg:col-span-2 bg-white rounded-2xl border border-slate-200 shadow-sm overflow-hidden">
            <div className="p-6 border-b border-slate-100 flex justify-between items-center">
              <h3 className="font-bold text-lg text-slate-900">Recent Sales</h3>
              <button className="text-blue-600 text-sm font-semibold hover:underline">View All</button>
            </div>
            <div className="overflow-x-auto">
              <table className="w-full text-left">
                <thead className="bg-slate-50 text-slate-500 text-xs uppercase tracking-wider font-bold">
                  <tr>
                    <th className="px-6 py-4">Customer</th>
                    <th className="px-6 py-4">Status</th>
                    <th className="px-6 py-4">Date</th>
                    <th className="px-6 py-4 text-right">Amount</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-slate-100">
                  <tr className="hover:bg-slate-50 transition-colors">
                    <td className="px-6 py-4">
                      <div className="flex items-center gap-3">
                        <div className="w-8 h-8 rounded-full bg-blue-100 text-blue-600 flex items-center justify-center font-bold text-xs">SM</div>
                        <span className="text-sm font-medium text-slate-900">Sarah Miller</span>
                      </div>
                    </td>
                    <td className="px-6 py-4">
                      <span className="inline-flex items-center px-2 py-0.5 rounded-full text-[10px] font-bold bg-emerald-100 text-emerald-700 uppercase tracking-wide">Success</span>
                    </td>
                    <td className="px-6 py-4 text-sm text-slate-500">Oct 21, 2023</td>
                    <td className="px-6 py-4 text-sm font-bold text-right text-slate-900">$420.00</td>
                  </tr>
                  <tr className="hover:bg-slate-50 transition-colors">
                    <td className="px-6 py-4">
                      <div className="flex items-center gap-3">
                        <div className="w-8 h-8 rounded-full bg-amber-100 text-amber-600 flex items-center justify-center font-bold text-xs">JD</div>
                        <span className="text-sm font-medium text-slate-900">James Dean</span>
                      </div>
                    </td>
                    <td className="px-6 py-4">
                      <span className="inline-flex items-center px-2 py-0.5 rounded-full text-[10px] font-bold bg-emerald-100 text-emerald-700 uppercase tracking-wide">Success</span>
                    </td>
                    <td className="px-6 py-4 text-sm text-slate-500">Oct 21, 2023</td>
                    <td className="px-6 py-4 text-sm font-bold text-right text-slate-900">$1,250.00</td>
                  </tr>
                  <tr className="hover:bg-slate-50 transition-colors">
                    <td className="px-6 py-4">
                      <div className="flex items-center gap-3">
                        <div className="w-8 h-8 rounded-full bg-purple-100 text-purple-600 flex items-center justify-center font-bold text-xs">RB</div>
                        <span className="text-sm font-medium text-slate-900">Robert Brown</span>
                      </div>
                    </td>
                    <td className="px-6 py-4">
                      <span className="inline-flex items-center px-2 py-0.5 rounded-full text-[10px] font-bold bg-amber-100 text-amber-700 uppercase tracking-wide">Pending</span>
                    </td>
                    <td className="px-6 py-4 text-sm text-slate-500">Oct 20, 2023</td>
                    <td className="px-6 py-4 text-sm font-bold text-right text-slate-900">$89.99</td>
                  </tr>
                  <tr className="hover:bg-slate-50 transition-colors">
                    <td className="px-6 py-4">
                      <div className="flex items-center gap-3">
                        <div className="w-8 h-8 rounded-full bg-slate-200 text-slate-600 flex items-center justify-center font-bold text-xs">AK</div>
                        <span className="text-sm font-medium text-slate-900">Alice Kim</span>
                      </div>
                    </td>
                    <td className="px-6 py-4">
                      <span className="inline-flex items-center px-2 py-0.5 rounded-full text-[10px] font-bold bg-emerald-100 text-emerald-700 uppercase tracking-wide">Success</span>
                    </td>
                    <td className="px-6 py-4 text-sm text-slate-500">Oct 20, 2023</td>
                    <td className="px-6 py-4 text-sm font-bold text-right text-slate-900">$3,100.50</td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>

          {/* Right Column */}
          <div className="space-y-6">
            {/* Top Payment Types Widget */}
            <div className="bg-white p-6 rounded-2xl border border-slate-200 shadow-sm">
              <h3 className="font-bold text-lg mb-6 text-slate-900">Top Payment Types</h3>
              <div className="space-y-5">
                <div>
                  <div className="flex justify-between items-center mb-2">
                    <div className="flex items-center gap-2">
                      <CreditCard className="text-blue-600" size={18} />
                      <span className="text-sm font-medium text-slate-900">Credit/Debit Cards</span>
                    </div>
                    <span className="text-sm font-bold text-slate-900">62%</span>
                  </div>
                  <div className="w-full h-2 bg-slate-100 rounded-full overflow-hidden">
                    <div className="bg-blue-600 h-full rounded-full" style={{ width: '62%' }}></div>
                  </div>
                </div>
                
                <div>
                  <div className="flex justify-between items-center mb-2">
                    <div className="flex items-center gap-2">
                      <Landmark className="text-emerald-500" size={18} />
                      <span className="text-sm font-medium text-slate-900">Direct Bank Transfer</span>
                    </div>
                    <span className="text-sm font-bold text-slate-900">25%</span>
                  </div>
                  <div className="w-full h-2 bg-slate-100 rounded-full overflow-hidden">
                    <div className="bg-emerald-500 h-full rounded-full" style={{ width: '25%' }}></div>
                  </div>
                </div>

                <div>
                  <div className="flex justify-between items-center mb-2">
                    <div className="flex items-center gap-2">
                      <Wallet className="text-amber-500" size={18} />
                      <span className="text-sm font-medium text-slate-900">E-Wallet</span>
                    </div>
                    <span className="text-sm font-bold text-slate-900">13%</span>
                  </div>
                  <div className="w-full h-2 bg-slate-100 rounded-full overflow-hidden">
                    <div className="bg-amber-500 h-full rounded-full" style={{ width: '13%' }}></div>
                  </div>
                </div>
              </div>
            </div>

            {/* Promotion Card */}
            <div className="bg-gradient-to-br from-blue-600 to-blue-800 p-6 rounded-2xl text-white shadow-lg shadow-blue-600/30 relative overflow-hidden group">
              <div className="relative z-10">
                <h4 className="font-bold text-lg leading-tight">Apply for Merchant Financing</h4>
                <p className="text-white/80 text-xs mt-2 mb-4">Get up to $50k in business credit based on your sales volume.</p>
                <button className="bg-white text-blue-600 px-4 py-2 rounded-lg text-xs font-bold hover:bg-slate-50 transition-colors">
                  Apply Now
                </button>
              </div>
              <Rocket className="absolute -bottom-6 -right-6 text-white/10 w-32 h-32 group-hover:scale-110 transition-transform" />
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
