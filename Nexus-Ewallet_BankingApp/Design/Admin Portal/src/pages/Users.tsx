import { useState } from "react";
import { Link } from "react-router-dom";

const users = [
  { id: "1", name: "Sarah Jenkins", email: "sarah.j@example.com", role: "Admin", status: "Active", lastLogin: "2 mins ago" },
  { id: "2", name: "Michael Chen", email: "m.chen@example.com", role: "Merchant", status: "Active", lastLogin: "1 hour ago" },
  { id: "3", name: "Emma Watson", email: "emma.w@example.com", role: "User", status: "Inactive", lastLogin: "3 days ago" },
  { id: "4", name: "David Miller", email: "david.m@example.com", role: "User", status: "Active", lastLogin: "5 hours ago" },
  { id: "5", name: "Lisa Wong", email: "lisa.w@example.com", role: "Merchant", status: "Pending", lastLogin: "Never" },
];

export function Users() {
  const [searchTerm, setSearchTerm] = useState("");

  const filteredUsers = users.filter(user => 
    user.name.toLowerCase().includes(searchTerm.toLowerCase()) ||
    user.email.toLowerCase().includes(searchTerm.toLowerCase()) ||
    user.id.toLowerCase().includes(searchTerm.toLowerCase())
  );

  return (
    <div className="p-8">
      <div className="flex justify-between items-center mb-8">
        <div>
          <h1 className="text-2xl font-bold text-slate-900">User Management</h1>
          <p className="text-slate-500 text-sm mt-1">Total Users: 12,403</p>
        </div>
        <button className="bg-blue-600 text-white rounded-lg px-4 py-2 text-sm font-medium hover:bg-blue-700 transition-colors flex items-center">
          <span className="material-symbols-outlined mr-2 text-sm">add</span>
          Add New User
        </button>
      </div>

      <div className="bg-white rounded-xl border border-slate-200 shadow-sm overflow-hidden">
        {/* Filters and Search */}
        <div className="p-4 border-b border-slate-200 flex flex-col sm:flex-row justify-between items-center gap-4">
          <div className="relative w-full sm:w-96">
            <span className="material-symbols-outlined absolute left-3 top-1/2 -translate-y-1/2 text-slate-400 text-sm">search</span>
            <input 
              type="text" 
              placeholder="Search by name, email, or ID..." 
              value={searchTerm}
              onChange={(e) => setSearchTerm(e.target.value)}
              className="w-full pl-9 pr-4 py-2 bg-slate-50 border border-slate-200 rounded-lg text-sm focus:bg-white focus:border-blue-500 focus:ring-2 focus:ring-blue-200 outline-none transition-all" 
            />
          </div>
          <div className="flex space-x-3 w-full sm:w-auto">
            <div className="bg-white border border-slate-200 rounded-lg px-3 py-2 flex items-center cursor-pointer hover:bg-slate-50">
              <span className="material-symbols-outlined text-slate-400 mr-2 text-sm">filter_list</span>
              <span className="text-sm font-medium text-slate-700">Role: All</span>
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
                    User
                    <span className="material-symbols-outlined text-sm ml-1">arrow_downward</span>
                  </div>
                </th>
                <th className="py-3 px-6 text-xs font-semibold text-slate-500 uppercase tracking-wider">Role</th>
                <th className="py-3 px-6 text-xs font-semibold text-slate-500 uppercase tracking-wider">Status</th>
                <th className="py-3 px-6 text-xs font-semibold text-slate-500 uppercase tracking-wider">Last Login</th>
                <th className="py-3 px-6 text-xs font-semibold text-slate-500 uppercase tracking-wider text-right">Actions</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-200">
              {filteredUsers.map((user) => (
                <tr key={user.id} className="hover:bg-slate-50 transition-colors">
                  <td className="py-4 px-6">
                    <div className="flex items-center">
                      <img src={`https://ui-avatars.com/api/?name=${encodeURIComponent(user.name)}&background=random`} alt={user.name} className="w-10 h-10 rounded-full" />
                      <div className="ml-3">
                        <p className="text-sm font-medium text-slate-900">{user.name}</p>
                        <p className="text-xs text-slate-500">{user.email}</p>
                      </div>
                    </div>
                  </td>
                  <td className="py-4 px-6 text-sm text-slate-600">
                    <span className={`px-2.5 py-1 rounded-full text-xs font-medium ${
                      user.role === 'Admin' ? 'bg-purple-100 text-purple-700' :
                      user.role === 'Merchant' ? 'bg-blue-100 text-blue-700' :
                      'bg-slate-100 text-slate-700'
                    }`}>
                      {user.role}
                    </span>
                  </td>
                  <td className="py-4 px-6">
                    <span className={`inline-flex items-center px-2.5 py-1 rounded-full text-xs font-medium ${
                      user.status === 'Active' ? 'bg-emerald-100 text-emerald-700' :
                      user.status === 'Inactive' ? 'bg-rose-100 text-rose-700' :
                      'bg-amber-100 text-amber-700'
                    }`}>
                      <span className={`w-1.5 h-1.5 rounded-full mr-1.5 ${
                        user.status === 'Active' ? 'bg-emerald-500' :
                        user.status === 'Inactive' ? 'bg-rose-500' :
                        'bg-amber-500'
                      }`}></span>
                      {user.status}
                    </span>
                  </td>
                  <td className="py-4 px-6 text-sm text-slate-600">{user.lastLogin}</td>
                  <td className="py-4 px-6 text-right">
                    <div className="flex justify-end space-x-2">
                      <Link to={`/users/${user.id}`} className="p-1.5 text-slate-400 hover:text-blue-600 hover:bg-blue-50 rounded transition-colors">
                        <span className="material-symbols-outlined text-sm">edit</span>
                      </Link>
                      <button className="p-1.5 text-slate-400 hover:text-rose-600 hover:bg-rose-50 rounded transition-colors">
                        <span className="material-symbols-outlined text-sm">delete</span>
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
          <p className="text-sm text-slate-500">Showing <span className="font-medium text-slate-900">1</span> to <span className="font-medium text-slate-900">5</span> of <span className="font-medium text-slate-900">12,403</span> results</p>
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
