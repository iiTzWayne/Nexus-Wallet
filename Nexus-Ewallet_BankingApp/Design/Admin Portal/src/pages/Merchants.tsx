import { useState } from "react";

const merchants = [
  { id: "M1", name: "Tech Store Inc.", category: "Electronics", status: "Active", joined: "2023-01-15", revenue: "$45,200" },
  { id: "M2", name: "Coffee Shop", category: "Food & Beverage", status: "Active", joined: "2023-03-22", revenue: "$12,400" },
  { id: "M3", name: "Online Retailer", category: "E-commerce", status: "Inactive", joined: "2023-05-10", revenue: "$8,900" },
  { id: "M4", name: "Electronics Hub", category: "Electronics", status: "Active", joined: "2023-07-01", revenue: "$32,100" },
  { id: "M5", name: "Bookstore", category: "Retail", status: "Active", joined: "2023-08-15", revenue: "$5,600" },
  { id: "M6", name: "Fitness Center", category: "Health & Wellness", status: "Inactive", joined: "2023-09-20", revenue: "$2,300" },
  { id: "M7", name: "Grocery Market", category: "Retail", status: "Active", joined: "2023-11-05", revenue: "$18,700" },
];

export function Merchants() {
  const [searchTerm, setSearchTerm] = useState("");

  const filteredMerchants = merchants.filter(merchant => 
    merchant.name.toLowerCase().includes(searchTerm.toLowerCase()) ||
    merchant.category.toLowerCase().includes(searchTerm.toLowerCase()) ||
    merchant.id.toLowerCase().includes(searchTerm.toLowerCase())
  );

  return (
    <div className="p-8">
      <div className="flex justify-between items-center mb-8">
        <div>
          <h1 className="text-2xl font-bold text-slate-900">Merchant Management</h1>
          <p className="text-slate-500 text-sm mt-1">Total Merchants: 1,204</p>
        </div>
        <button className="bg-blue-600 text-white rounded-lg px-4 py-2 text-sm font-medium hover:bg-blue-700 transition-colors flex items-center">
          <span className="material-symbols-outlined mr-2 text-sm">add</span>
          Add New Merchant
        </button>
      </div>

      <div className="bg-white rounded-xl border border-slate-200 shadow-sm overflow-hidden">
        {/* Filters and Search */}
        <div className="p-4 border-b border-slate-200 flex flex-col sm:flex-row justify-between items-center gap-4">
          <div className="relative w-full sm:w-96">
            <span className="material-symbols-outlined absolute left-3 top-1/2 -translate-y-1/2 text-slate-400 text-sm">search</span>
            <input 
              type="text" 
              placeholder="Search by name or category..." 
              value={searchTerm}
              onChange={(e) => setSearchTerm(e.target.value)}
              className="w-full pl-9 pr-4 py-2 bg-slate-50 border border-slate-200 rounded-lg text-sm focus:bg-white focus:border-blue-500 focus:ring-2 focus:ring-blue-200 outline-none transition-all" 
            />
          </div>
          <div className="flex space-x-3 w-full sm:w-auto">
            <div className="bg-white border border-slate-200 rounded-lg px-3 py-2 flex items-center cursor-pointer hover:bg-slate-50">
              <span className="material-symbols-outlined text-slate-400 mr-2 text-sm">filter_list</span>
              <span className="text-sm font-medium text-slate-700">Category: All</span>
              <span className="material-symbols-outlined text-slate-400 ml-2 text-sm">expand_more</span>
            </div>
            <div className="bg-white border border-slate-200 rounded-lg px-3 py-2 flex items-center cursor-pointer hover:bg-slate-50">
              <span className="text-sm font-medium text-slate-700">Status: All</span>
              <span className="material-symbols-outlined text-slate-400 ml-2 text-sm">expand_more</span>
            </div>
          </div>
        </div>

        {/* Table */}
        <div className="overflow-x-auto">
          <table className="w-full text-left border-collapse">
            <thead>
              <tr className="bg-slate-50 border-b border-slate-200">
                <th className="py-3 px-6 text-xs font-semibold text-slate-500 uppercase tracking-wider">
                  <div className="flex items-center cursor-pointer">
                    Merchant Name
                    <span className="material-symbols-outlined text-sm ml-1">arrow_downward</span>
                  </div>
                </th>
                <th className="py-3 px-6 text-xs font-semibold text-slate-500 uppercase tracking-wider">Category</th>
                <th className="py-3 px-6 text-xs font-semibold text-slate-500 uppercase tracking-wider">Status</th>
                <th className="py-3 px-6 text-xs font-semibold text-slate-500 uppercase tracking-wider">Revenue</th>
                <th className="py-3 px-6 text-xs font-semibold text-slate-500 uppercase tracking-wider">Joined</th>
                <th className="py-3 px-6 text-xs font-semibold text-slate-500 uppercase tracking-wider text-right">Actions</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-200">
              {filteredMerchants.map((merchant) => (
                <tr key={merchant.id} className="hover:bg-slate-50 transition-colors">
                  <td className="py-4 px-6">
                    <div className="flex items-center">
                      <div className="w-10 h-10 rounded-lg bg-slate-100 flex items-center justify-center text-slate-600 font-bold">
                        {merchant.name.charAt(0)}
                      </div>
                      <div className="ml-3">
                        <p className="text-sm font-medium text-slate-900">{merchant.name}</p>
                        <p className="text-xs text-slate-500">{merchant.id}</p>
                      </div>
                    </div>
                  </td>
                  <td className="py-4 px-6 text-sm text-slate-600">{merchant.category}</td>
                  <td className="py-4 px-6">
                    <span className={`inline-flex items-center px-2.5 py-1 rounded-full text-xs font-medium ${
                      merchant.status === 'Active' ? 'bg-emerald-100 text-emerald-700' : 'bg-rose-100 text-rose-700'
                    }`}>
                      <span className={`w-1.5 h-1.5 rounded-full mr-1.5 ${
                        merchant.status === 'Active' ? 'bg-emerald-500' : 'bg-rose-500'
                      }`}></span>
                      {merchant.status}
                    </span>
                  </td>
                  <td className="py-4 px-6 text-sm font-medium text-slate-900">{merchant.revenue}</td>
                  <td className="py-4 px-6 text-sm text-slate-600">{merchant.joined}</td>
                  <td className="py-4 px-6 text-right">
                    <div className="flex justify-end space-x-2">
                      <button className="p-1.5 text-slate-400 hover:text-blue-600 hover:bg-blue-50 rounded transition-colors">
                        <span className="material-symbols-outlined text-sm">visibility</span>
                      </button>
                      <button className="p-1.5 text-slate-400 hover:text-slate-600 hover:bg-slate-100 rounded transition-colors">
                        <span className="material-symbols-outlined text-sm">more_vert</span>
                      </button>
                    </div>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>

        {/* Pagination */}
        <div className="p-4 border-t border-slate-200 flex items-center justify-between">
          <p className="text-sm text-slate-500">Showing <span className="font-medium text-slate-900">1</span> to <span className="font-medium text-slate-900">7</span> of <span className="font-medium text-slate-900">1,204</span> results</p>
          <div className="flex space-x-1">
            <button className="px-3 py-1 border border-slate-200 rounded text-sm font-medium text-slate-400 cursor-not-allowed">Previous</button>
            <button className="px-3 py-1 bg-blue-600 text-white rounded text-sm font-medium">1</button>
            <button className="px-3 py-1 border border-slate-200 rounded text-sm font-medium text-slate-600 hover:bg-slate-50">2</button>
            <button className="px-3 py-1 border border-slate-200 rounded text-sm font-medium text-slate-600 hover:bg-slate-50">3</button>
            <span className="px-3 py-1 text-slate-400">...</span>
            <button className="px-3 py-1 border border-slate-200 rounded text-sm font-medium text-slate-600 hover:bg-slate-50">Next</button>
          </div>
        </div>
      </div>
    </div>
  );
}
