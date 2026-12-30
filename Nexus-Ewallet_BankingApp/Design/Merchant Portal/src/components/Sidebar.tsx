import { Link, useLocation } from 'react-router-dom';
import { 
  Wallet, 
  LayoutDashboard, 
  History, 
  QrCode, 
  Landmark, 
  BarChart3, 
  Settings 
} from 'lucide-react';

export default function Sidebar() {
  const location = useLocation();
  
  const navItems = [
    { path: '/dashboard', label: 'Dashboard', icon: LayoutDashboard },
    { path: '/transactions', label: 'Transactions', icon: History },
    { path: '/create-payment', label: 'Create Payment', icon: QrCode },
    { path: '/settlements', label: 'Settlements', icon: Landmark },
    { path: '/reports', label: 'Reports', icon: BarChart3 },
  ];

  return (
    <aside className="w-64 border-r border-slate-200 bg-white flex flex-col h-full flex-shrink-0">
      <div className="p-6 flex items-center gap-3">
        <div className="w-10 h-10 bg-blue-500 rounded-xl flex items-center justify-center text-white">
          <Wallet size={20} />
        </div>
        <div>
          <h1 className="font-bold text-lg leading-tight text-slate-900">Nexus</h1>
          <p className="text-xs text-slate-500">Merchant Portal</p>
        </div>
      </div>
      
      <nav className="flex-1 px-4 space-y-1 mt-2">
        {navItems.map((item) => {
          const isActive = location.pathname.startsWith(item.path);
          return (
            <Link
              key={item.path}
              to={item.path}
              className={`flex items-center gap-3 px-3 py-2.5 rounded-lg transition-colors ${
                isActive 
                  ? 'bg-blue-50 text-blue-600 font-medium' 
                  : 'text-slate-600 hover:bg-slate-50 font-medium'
              }`}
            >
              <item.icon size={20} className={isActive ? 'text-blue-600' : 'text-slate-500'} />
              <span className="text-sm">{item.label}</span>
            </Link>
          );
        })}
      </nav>
      
      <div className="p-4 border-t border-slate-200">
        <div className="flex items-center gap-3 p-2 rounded-lg bg-slate-50">
          <div className="w-8 h-8 rounded-full bg-lime-200 flex items-center justify-center overflow-hidden flex-shrink-0">
            <span className="text-xs font-bold text-lime-800">GT</span>
          </div>
          <div className="flex-1 min-w-0">
            <p className="text-sm font-semibold text-slate-900 truncate">Global Trade Co.</p>
            <p className="text-xs text-slate-500 truncate">ID: #882910</p>
          </div>
          <button className="text-slate-400 hover:text-slate-600">
            <Settings size={16} />
          </button>
        </div>
      </div>
    </aside>
  );
}
