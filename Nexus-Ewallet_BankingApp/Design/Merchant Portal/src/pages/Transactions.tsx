import { Search, Filter, Download } from 'lucide-react';

export default function Transactions() {
  return (
    <div className="p-8 space-y-8 min-h-screen">
      <div className="flex flex-col md:flex-row justify-between items-start md:items-center gap-4">
        <div>
          <h2 className="text-3xl font-black tracking-tight text-slate-900">Transactions</h2>
          <p className="text-slate-500 mt-1">View and manage all your business transactions.</p>
        </div>
        <div className="flex gap-3">
          <button className="bg-white border border-slate-200 hover:bg-slate-50 text-slate-700 px-4 py-2 rounded-lg font-medium flex items-center gap-2 transition-colors shadow-sm">
            <Filter size={18} />
            Filter
          </button>
          <button className="bg-white border border-slate-200 hover:bg-slate-50 text-slate-700 px-4 py-2 rounded-lg font-medium flex items-center gap-2 transition-colors shadow-sm">
            <Download size={18} />
            Export
          </button>
        </div>
      </div>

      <div className="bg-white rounded-2xl border border-slate-200 shadow-sm overflow-hidden">
        <div className="p-4 border-b border-slate-100 flex justify-between items-center bg-slate-50/50">
          <div className="relative w-full max-w-md">
            <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" size={18} />
            <input 
              type="text" 
              placeholder="Search by ID, customer, or amount..." 
              className="w-full bg-white border border-slate-200 rounded-lg pl-10 pr-4 py-2 text-sm focus:ring-2 focus:ring-blue-500/50 outline-none"
            />
          </div>
        </div>
        <div className="overflow-x-auto">
          <table className="w-full text-left">
            <thead className="bg-slate-50 text-slate-500 text-xs uppercase tracking-wider font-bold border-b border-slate-200">
              <tr>
                <th className="px-6 py-4">Transaction ID</th>
                <th className="px-6 py-4">Customer</th>
                <th className="px-6 py-4">Date & Time</th>
                <th className="px-6 py-4">Status</th>
                <th className="px-6 py-4 text-right">Amount</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100">
              {/* Sample Rows */}
              {[
                { id: 'TXN-992-KLD-11', customer: 'Sarah Miller', initials: 'SM', colorClass: 'bg-blue-100 text-blue-600', date: 'Oct 21, 2023, 10:45 AM', status: 'Success', amount: '$420.00' },
                { id: 'TXN-210-MWP-56', customer: 'James Dean', initials: 'JD', colorClass: 'bg-amber-100 text-amber-600', date: 'Oct 21, 2023, 10:12 AM', status: 'Success', amount: '$1,250.00' },
                { id: 'TXN-334-OPX-09', customer: 'Robert Brown', initials: 'RB', colorClass: 'bg-purple-100 text-purple-600', date: 'Oct 20, 2023, 09:55 AM', status: 'Pending', amount: '$89.99' },
                { id: 'TXN-881-LQA-22', customer: 'Alice Kim', initials: 'AK', colorClass: 'bg-slate-100 text-slate-600', date: 'Oct 20, 2023, 08:30 AM', status: 'Success', amount: '$3,100.50' },
                { id: 'TXN-445-ZXC-99', customer: 'Michael Scott', initials: 'MS', colorClass: 'bg-emerald-100 text-emerald-600', date: 'Oct 19, 2023, 04:15 PM', status: 'Failed', amount: '$15.50' },
                { id: 'TXN-112-QWE-44', customer: 'Pam Beesly', initials: 'PB', colorClass: 'bg-rose-100 text-rose-600', date: 'Oct 19, 2023, 02:20 PM', status: 'Success', amount: '$450.00' },
              ].map((txn, i) => (
                <tr key={i} className="hover:bg-slate-50 transition-colors">
                  <td className="px-6 py-4 text-sm font-mono text-slate-600">{txn.id}</td>
                  <td className="px-6 py-4">
                    <div className="flex items-center gap-3">
                      <div className={`w-8 h-8 rounded-full ${txn.colorClass} flex items-center justify-center font-bold text-xs`}>
                        {txn.initials}
                      </div>
                      <span className="text-sm font-medium text-slate-900">{txn.customer}</span>
                    </div>
                  </td>
                  <td className="px-6 py-4 text-sm text-slate-500">{txn.date}</td>
                  <td className="px-6 py-4">
                    <span className={`inline-flex items-center px-2 py-0.5 rounded-full text-[10px] font-bold uppercase tracking-wide ${
                      txn.status === 'Success' ? 'bg-emerald-100 text-emerald-700' :
                      txn.status === 'Pending' ? 'bg-amber-100 text-amber-700' :
                      'bg-red-100 text-red-700'
                    }`}>
                      {txn.status}
                    </span>
                  </td>
                  <td className="px-6 py-4 text-sm font-bold text-right text-slate-900">{txn.amount}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
        <div className="p-4 border-t border-slate-100 flex items-center justify-between text-sm text-slate-500">
          <div>Showing 1 to 6 of 124 results</div>
          <div className="flex gap-2">
            <button className="px-3 py-1 border border-slate-200 rounded hover:bg-slate-50 disabled:opacity-50" disabled>Previous</button>
            <button className="px-3 py-1 border border-slate-200 rounded hover:bg-slate-50">Next</button>
          </div>
        </div>
      </div>
    </div>
  );
}
