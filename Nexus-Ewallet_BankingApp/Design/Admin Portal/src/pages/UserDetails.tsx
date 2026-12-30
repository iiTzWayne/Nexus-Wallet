import { useParams, Link } from "react-router-dom";

const transactions = [
  { id: "TX12345", date: "2023-10-25", amount: "$120.00", status: "Completed", merchant: "Tech Store Inc." },
  { id: "TX12346", date: "2023-10-22", amount: "$45.50", status: "Completed", merchant: "Coffee Shop" },
  { id: "TX12347", date: "2023-10-18", amount: "$89.99", status: "Failed", merchant: "Online Retailer" },
  { id: "TX12348", date: "2023-10-15", amount: "$210.00", status: "Completed", merchant: "Electronics Hub" },
  { id: "TX12349", date: "2023-10-10", amount: "$15.00", status: "Completed", merchant: "Bookstore" },
];

export function UserDetails() {
  const { id } = useParams();

  // In a real app, fetch user details based on ID
  const user = {
    id: id,
    name: "Sarah Jenkins",
    email: "sarah.j@example.com",
    phone: "+1 (555) 123-4567",
    location: "San Francisco, CA",
    joined: "Oct 12, 2023",
    status: "Active",
    totalSpent: "$480.49",
    lastActive: "2 mins ago"
  };

  return (
    <div className="p-8">
      <div className="flex items-center gap-4 mb-8">
        <Link to="/users" className="p-2 rounded-lg hover:bg-slate-200 text-slate-500 transition-colors flex items-center justify-center">
          <span className="material-symbols-outlined">arrow_back</span>
        </Link>
        <h1 className="text-2xl font-bold text-slate-900">User Details</h1>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        {/* Profile Card */}
        <div className="bg-white rounded-xl shadow-sm border border-slate-200 p-6 lg:col-span-1">
          <div className="flex flex-col items-center text-center">
            <img src={`https://ui-avatars.com/api/?name=${encodeURIComponent(user.name)}&background=random&size=96`} alt={user.name} className="w-24 h-24 rounded-full mb-4" />
            <h2 className="text-xl font-bold text-slate-900">{user.name}</h2>
            <p className="text-slate-500 text-sm mb-4">{user.email}</p>
            <span className={`inline-flex items-center px-3 py-1 rounded-full text-sm font-medium ${
              user.status === 'Active' ? 'bg-emerald-100 text-emerald-700' : 'bg-slate-100 text-slate-700'
            }`}>
              <span className={`w-2 h-2 rounded-full mr-2 ${
                user.status === 'Active' ? 'bg-emerald-500' : 'bg-slate-500'
              }`}></span>
              {user.status}
            </span>
          </div>

          <div className="mt-8 space-y-4">
            <div className="flex items-center gap-3 text-sm text-slate-600">
              <span className="material-symbols-outlined text-slate-400 text-lg">mail</span>
              {user.email}
            </div>
            <div className="flex items-center gap-3 text-sm text-slate-600">
              <span className="material-symbols-outlined text-slate-400 text-lg">call</span>
              {user.phone}
            </div>
            <div className="flex items-center gap-3 text-sm text-slate-600">
              <span className="material-symbols-outlined text-slate-400 text-lg">location_on</span>
              {user.location}
            </div>
            <div className="flex items-center gap-3 text-sm text-slate-600">
              <span className="material-symbols-outlined text-slate-400 text-lg">calendar_today</span>
              Joined {user.joined}
            </div>
            <div className="flex items-center gap-3 text-sm text-slate-600">
              <span className="material-symbols-outlined text-slate-400 text-lg">schedule</span>
              Last active {user.lastActive}
            </div>
          </div>

          <div className="mt-8 pt-6 border-t border-slate-200 grid grid-cols-2 gap-4 text-center">
            <div>
              <p className="text-sm text-slate-500 mb-1">Total Spent</p>
              <p className="text-lg font-bold text-slate-900">{user.totalSpent}</p>
            </div>
            <div>
              <p className="text-sm text-slate-500 mb-1">Transactions</p>
              <p className="text-lg font-bold text-slate-900">{transactions.length}</p>
            </div>
          </div>

          <div className="mt-8 flex gap-3">
            <button className="flex-1 bg-white border border-slate-200 text-slate-700 px-4 py-2 rounded-lg text-sm font-medium hover:bg-slate-50 transition-colors shadow-sm">
              Edit Profile
            </button>
            <button className="flex-1 bg-rose-50 text-rose-600 px-4 py-2 rounded-lg text-sm font-medium hover:bg-rose-100 transition-colors shadow-sm">
              Suspend
            </button>
          </div>
        </div>

        {/* Transactions list */}
        <div className="bg-white rounded-xl shadow-sm border border-slate-200 lg:col-span-2 flex flex-col overflow-hidden">
          <div className="p-6 border-b border-slate-200 flex items-center justify-between">
            <h3 className="text-lg font-semibold text-slate-900">Recent Transactions</h3>
            <button className="text-sm font-medium text-blue-600 hover:text-blue-700 transition-colors">
              View All
            </button>
          </div>
          
          <div className="flex-1 overflow-x-auto">
            <table className="w-full text-left border-collapse">
              <thead>
                <tr className="bg-slate-50 border-b border-slate-200">
                  <th className="py-3 px-6 text-xs font-semibold text-slate-500 uppercase tracking-wider">Transaction ID</th>
                  <th className="py-3 px-6 text-xs font-semibold text-slate-500 uppercase tracking-wider">Date</th>
                  <th className="py-3 px-6 text-xs font-semibold text-slate-500 uppercase tracking-wider">Merchant</th>
                  <th className="py-3 px-6 text-xs font-semibold text-slate-500 uppercase tracking-wider">Amount</th>
                  <th className="py-3 px-6 text-xs font-semibold text-slate-500 uppercase tracking-wider">Status</th>
                  <th className="py-3 px-6 text-xs font-semibold text-slate-500 uppercase tracking-wider text-right"></th>
                </tr>
              </thead>
              <tbody className="divide-y divide-slate-200">
                {transactions.map((tx) => (
                  <tr key={tx.id} className="hover:bg-slate-50 transition-colors">
                    <td className="py-4 px-6 text-sm font-medium text-slate-900">{tx.id}</td>
                    <td className="py-4 px-6 text-sm text-slate-600">{tx.date}</td>
                    <td className="py-4 px-6 text-sm text-slate-600">{tx.merchant}</td>
                    <td className="py-4 px-6 text-sm font-medium text-slate-900">{tx.amount}</td>
                    <td className="py-4 px-6">
                      <span className={`inline-flex items-center px-2.5 py-1 rounded-full text-xs font-medium ${
                        tx.status === 'Completed' ? 'bg-emerald-100 text-emerald-700' : 'bg-rose-100 text-rose-700'
                      }`}>
                        {tx.status}
                      </span>
                    </td>
                    <td className="py-4 px-6 text-right">
                      <button className="p-1.5 text-slate-400 hover:text-slate-600 rounded-md hover:bg-slate-100 transition-colors">
                        <span className="material-symbols-outlined text-sm">more_vert</span>
                      </button>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>
  );
}
