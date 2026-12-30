import { useState } from 'react';
import { RefreshCw, Info, Copy, Printer, Share2, QrCode, Hash } from 'lucide-react';

export default function CreatePayment() {
  const [amount, setAmount] = useState('125.50');
  const [category, setCategory] = useState('Retail Sale');
  const [isGenerating, setIsGenerating] = useState(false);
  const [activeTab, setActiveTab] = useState<'code' | 'qr'>('code');

  const handleGenerate = () => {
    setIsGenerating(true);
    setTimeout(() => setIsGenerating(false), 800);
  };

  return (
    <div className="p-8 lg:p-12 min-h-screen">
      <header className="max-w-5xl mx-auto mb-10">
        <h2 className="text-3xl font-extrabold tracking-tight text-slate-900 mb-2">Generate Payment Code</h2>
        <p className="text-slate-500">Select your preferred method to receive payments from customers.</p>
      </header>

      <div className="max-w-5xl mx-auto grid grid-cols-1 lg:grid-cols-2 gap-8 items-start">
        {/* Input Section */}
        <div className="bg-white rounded-xl border border-slate-200 p-8 shadow-sm">
          <form className="space-y-6">
            <div>
              <label className="block text-sm font-semibold text-slate-700 mb-2">Transaction Amount (USD)</label>
              <div className="relative">
                <span className="absolute left-4 top-1/2 -translate-y-1/2 text-slate-400 font-medium">$</span>
                <input 
                  type="text" 
                  value={amount}
                  onChange={(e) => setAmount(e.target.value)}
                  className="w-full pl-8 pr-4 py-4 rounded-lg border border-slate-200 bg-slate-50 text-lg font-semibold focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all outline-none text-slate-900" 
                  placeholder="0.00" 
                />
              </div>
            </div>

            <div>
              <label className="block text-sm font-semibold text-slate-700 mb-2">Transaction Category</label>
              <select 
                value={category}
                onChange={(e) => setCategory(e.target.value)}
                className="w-full px-4 py-4 rounded-lg border border-slate-200 bg-slate-50 text-slate-700 font-medium focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all outline-none appearance-none cursor-pointer"
              >
                <option>Retail Sale</option>
                <option>Service Fee</option>
                <option>Subscription Billing</option>
                <option>Other Merchant Services</option>
              </select>
            </div>

            <div className="pt-4">
              <button 
                type="button" 
                onClick={handleGenerate}
                className="w-full bg-blue-600 hover:bg-blue-700 text-white font-bold py-4 rounded-lg shadow-lg shadow-blue-600/20 transition-all flex items-center justify-center gap-2 group"
              >
                <RefreshCw size={20} className={`group-hover:rotate-180 transition-transform duration-500 ${isGenerating ? 'animate-spin' : ''}`} />
                Refresh Transaction
              </button>
            </div>
          </form>

          <div className="mt-8 p-4 bg-slate-50 rounded-lg flex items-start gap-3">
            <Info className="text-blue-600 flex-shrink-0 mt-0.5" size={20} />
            <p className="text-xs text-slate-500 leading-relaxed">
              Dual-method payment allows customers to either scan the QR code or enter the 4-digit code manually. Both expire in 15 minutes.
            </p>
          </div>
        </div>

        {/* Result Section */}
        <div className="relative group">
          <div className="absolute -inset-0.5 bg-gradient-to-r from-blue-500 to-blue-600 rounded-xl blur opacity-25 group-hover:opacity-40 transition duration-1000"></div>
          <div className="relative bg-white rounded-xl border border-slate-200 p-8 text-center shadow-xl">
            
            {/* Tabs */}
            <div className="flex border-b border-slate-200 mb-8">
              <button 
                onClick={() => setActiveTab('code')}
                className={`flex-1 pb-4 text-sm font-bold flex items-center justify-center gap-2 transition-colors ${activeTab === 'code' ? 'text-blue-600 border-b-2 border-blue-600' : 'text-slate-500 hover:text-slate-700'}`}
              >
                <Hash size={16} />
                Payment Code
              </button>
              <button 
                onClick={() => setActiveTab('qr')}
                className={`flex-1 pb-4 text-sm font-bold flex items-center justify-center gap-2 transition-colors ${activeTab === 'qr' ? 'text-blue-600 border-b-2 border-blue-600' : 'text-slate-500 hover:text-slate-700'}`}
              >
                <QrCode size={16} />
                QR Code
              </button>
            </div>

            <div className="mb-6">
              <span className="inline-flex items-center px-3 py-1 rounded-full text-xs font-bold bg-emerald-100 text-emerald-700 tracking-wider uppercase mb-6 gap-1.5">
                <span className="w-1.5 h-1.5 bg-emerald-500 rounded-full animate-pulse"></span>
                Live Session
              </span>
              
              <h3 className="text-slate-500 text-xs font-bold uppercase tracking-widest mb-6">Security Checkout Pin</h3>
              
              <div className="flex items-center justify-center gap-4">
                <div className="w-16 h-20 flex items-center justify-center bg-slate-50 rounded-lg border border-slate-200 text-5xl font-black text-blue-600 shadow-inner">5</div>
                <div className="w-16 h-20 flex items-center justify-center bg-slate-50 rounded-lg border border-slate-200 text-5xl font-black text-blue-600 shadow-inner">9</div>
                <div className="w-16 h-20 flex items-center justify-center bg-slate-50 rounded-lg border border-slate-200 text-5xl font-black text-blue-600 shadow-inner">8</div>
                <div className="w-16 h-20 flex items-center justify-center bg-slate-50 rounded-lg border border-slate-200 text-5xl font-black text-blue-600 shadow-inner">2</div>
              </div>
            </div>

            <div className="space-y-4 pt-8 border-t border-slate-100 mt-8">
              <div className="flex justify-between items-center text-sm">
                <span className="text-slate-500 font-medium">TRANSACTION ID</span>
                <span className="font-mono font-bold text-slate-900">TXN-492-AXQ-82</span>
              </div>
              <div className="flex justify-between items-center text-sm">
                <span className="text-slate-500 font-medium">MERCHANT AMOUNT</span>
                <span className="font-bold text-slate-900 text-lg">${amount}</span>
              </div>
            </div>

            <div className="mt-8 flex gap-3">
              <button className="flex-[2] bg-slate-900 text-white py-3 rounded-lg text-sm font-bold flex items-center justify-center gap-2 hover:bg-slate-800 transition-colors shadow-md">
                <Copy size={18} />
                Copy Link
              </button>
              <button className="flex-1 border border-slate-200 hover:bg-slate-50 text-slate-700 py-3 rounded-lg text-sm font-bold flex items-center justify-center transition-colors">
                <Printer size={18} />
              </button>
              <button className="flex-1 border border-slate-200 hover:bg-slate-50 text-slate-700 py-3 rounded-lg text-sm font-bold flex items-center justify-center transition-colors">
                <Share2 size={18} />
              </button>
            </div>
          </div>
        </div>
      </div>

      {/* Recent Activity Table */}
      <section className="max-w-5xl mx-auto mt-16">
        <div className="flex items-center justify-between mb-6">
          <h3 className="text-xl font-bold text-slate-900">Transaction History</h3>
          <button className="text-blue-600 text-sm font-bold hover:underline flex items-center gap-1">
            Full Report <span className="text-lg leading-none">&rsaquo;</span>
          </button>
        </div>
        <p className="text-slate-500 text-sm mb-4 -mt-4">Overview of recent code generations</p>
        
        <div className="bg-white border border-slate-200 rounded-xl overflow-hidden shadow-sm">
          <table className="w-full text-left">
            <thead>
              <tr className="bg-slate-50 text-slate-500 text-xs uppercase tracking-widest font-bold border-b border-slate-200">
                <th className="px-6 py-4">Timestamp</th>
                <th className="px-6 py-4">Ref ID</th>
                <th className="px-6 py-4">Amount</th>
                <th className="px-6 py-4">Code/Type</th>
                <th className="px-6 py-4">Status</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100">
              <tr className="hover:bg-slate-50 transition-colors">
                <td className="px-6 py-4 text-sm text-slate-900">10:45 AM, June 24</td>
                <td className="px-6 py-4 text-sm font-mono text-slate-500">TXN-992-KLD</td>
                <td className="px-6 py-4 text-sm font-bold text-slate-900">$45.00</td>
                <td className="px-6 py-4">
                  <div className="flex items-center gap-2">
                    <span className="text-sm font-mono font-bold text-blue-600 bg-blue-50 px-2 py-1 rounded">1209</span>
                    <QrCode size={14} className="text-slate-400" />
                  </div>
                </td>
                <td className="px-6 py-4">
                  <span className="inline-flex items-center px-2 py-0.5 rounded text-[10px] font-bold bg-emerald-100 text-emerald-700 uppercase tracking-wide">Completed</span>
                </td>
              </tr>
              <tr className="hover:bg-slate-50 transition-colors">
                <td className="px-6 py-4 text-sm text-slate-900">10:12 AM, June 24</td>
                <td className="px-6 py-4 text-sm font-mono text-slate-500">TXN-210-MWP</td>
                <td className="px-6 py-4 text-sm font-bold text-slate-900">$12.99</td>
                <td className="px-6 py-4">
                  <div className="flex items-center gap-2">
                    <span className="text-sm font-mono font-bold text-blue-600 bg-blue-50 px-2 py-1 rounded">4812</span>
                    <Hash size={14} className="text-slate-400" />
                  </div>
                </td>
                <td className="px-6 py-4">
                  <span className="inline-flex items-center px-2 py-0.5 rounded text-[10px] font-bold bg-slate-100 text-slate-600 uppercase tracking-wide border border-slate-200">Expired</span>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </section>
    </div>
  );
}
