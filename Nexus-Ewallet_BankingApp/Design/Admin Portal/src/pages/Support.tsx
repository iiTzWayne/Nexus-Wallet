import { useState } from "react";

const tickets = [
  { id: "T-1001", user: "Alice Smith", subject: "Payment failed", status: "Open", priority: "High", time: "10:30 AM", unread: 2 },
  { id: "T-1002", user: "Bob Johnson", subject: "How to upgrade?", status: "Bot Handled", priority: "Low", time: "09:15 AM", unread: 0 },
  { id: "T-1003", user: "Charlie Davis", subject: "Account locked", status: "Open", priority: "High", time: "Yesterday", unread: 1 },
  { id: "T-1004", user: "Diana Prince", subject: "Refund request", status: "Closed", priority: "Medium", time: "Yesterday", unread: 0 },
  { id: "T-1005", user: "Evan Wright", subject: "Bug report", status: "In Progress", priority: "Medium", time: "Oct 24", unread: 0 },
];

const messages = [
  { id: 1, sender: "user", text: "Hi, my recent payment failed but money was deducted.", time: "10:30 AM" },
  { id: 2, sender: "bot", text: "Hello! I'm the automated support assistant. I see you're having an issue with a recent payment. Could you please provide the transaction ID?", time: "10:30 AM" },
  { id: 3, sender: "user", text: "It's TX12347", time: "10:31 AM" },
  { id: 4, sender: "bot", text: "Thank you. I've checked transaction TX12347. It appears the payment was declined by your bank, but a temporary hold might have been placed. This usually drops within 24-48 hours. Would you like me to connect you with a human agent for further assistance?", time: "10:31 AM" },
  { id: 5, sender: "user", text: "Yes please, I need this resolved urgently.", time: "10:32 AM" },
  { id: 6, sender: "system", text: "Chatbot has assigned this ticket to Support Agent.", time: "10:32 AM" },
];

export function Support() {
  const [activeTicket, setActiveTicket] = useState(tickets[0]);
  const [messageInput, setMessageInput] = useState("");
  const [searchTerm, setSearchTerm] = useState("");

  const filteredTickets = tickets.filter(ticket => 
    ticket.user.toLowerCase().includes(searchTerm.toLowerCase()) ||
    ticket.subject.toLowerCase().includes(searchTerm.toLowerCase()) ||
    ticket.id.toLowerCase().includes(searchTerm.toLowerCase())
  );

  return (
    <div className="h-[calc(100vh-4rem)] p-6 flex flex-col sm:flex-row gap-6">
      {/* Sidebar - Ticket List */}
      <div className="w-full sm:w-80 lg:w-96 bg-white rounded-xl shadow-sm border border-slate-200 flex flex-col overflow-hidden shrink-0">
        <div className="p-4 border-b border-slate-200">
          <h2 className="text-lg font-bold text-slate-900 mb-4">Support Tickets</h2>
          <div className="relative">
            <span className="material-symbols-outlined absolute left-3 top-1/2 -translate-y-1/2 text-slate-400 text-sm">search</span>
            <input 
              type="text" 
              placeholder="Search tickets..." 
              value={searchTerm}
              onChange={(e) => setSearchTerm(e.target.value)}
              className="w-full pl-9 pr-4 py-2 bg-slate-50 border border-slate-200 rounded-lg text-sm focus:bg-white focus:border-blue-500 focus:ring-2 focus:ring-blue-200 outline-none transition-all"
            />
          </div>
          <div className="flex gap-2 mt-4 overflow-x-auto pb-1 scrollbar-hide">
            <button className="px-3 py-1.5 bg-blue-50 text-blue-700 rounded-full text-xs font-medium whitespace-nowrap">
              All Active
            </button>
            <button className="px-3 py-1.5 bg-slate-50 text-slate-600 hover:bg-slate-100 rounded-full text-xs font-medium whitespace-nowrap transition-colors">
              Unassigned
            </button>
            <button className="px-3 py-1.5 bg-slate-50 text-slate-600 hover:bg-slate-100 rounded-full text-xs font-medium whitespace-nowrap transition-colors">
              Bot Handled
            </button>
          </div>
        </div>

        <div className="flex-1 overflow-y-auto">
          {filteredTickets.map((ticket) => (
            <div 
              key={ticket.id}
              onClick={() => setActiveTicket(ticket)}
              className={`p-4 border-b border-slate-100 cursor-pointer transition-colors ${
                activeTicket.id === ticket.id ? 'bg-blue-50/50 border-l-4 border-l-blue-600' : 'hover:bg-slate-50 border-l-4 border-l-transparent'
              }`}
            >
              <div className="flex justify-between items-start mb-1">
                <div className="font-medium text-slate-900 text-sm">{ticket.user}</div>
                <div className="text-xs text-slate-500">{ticket.time}</div>
              </div>
              <div className="text-sm text-slate-600 mb-2 truncate">{ticket.subject}</div>
              <div className="flex items-center justify-between">
                <div className="flex items-center gap-2">
                  <span className={`text-[10px] font-medium px-2 py-0.5 rounded-full ${
                    ticket.status === 'Open' ? 'bg-amber-100 text-amber-700' :
                    ticket.status === 'Bot Handled' ? 'bg-blue-100 text-blue-700' :
                    ticket.status === 'In Progress' ? 'bg-purple-100 text-purple-700' :
                    'bg-slate-100 text-slate-700'
                  }`}>
                    {ticket.status}
                  </span>
                  {ticket.priority === 'High' && (
                    <span className="text-[10px] font-medium px-2 py-0.5 rounded-full bg-rose-100 text-rose-700 flex items-center gap-1">
                      <span className="material-symbols-outlined text-[10px]">error</span> High
                    </span>
                  )}
                </div>
                {ticket.unread > 0 && (
                  <div className="w-5 h-5 rounded-full bg-blue-600 text-white text-[10px] font-bold flex items-center justify-center">
                    {ticket.unread}
                  </div>
                )}
              </div>
            </div>
          ))}
        </div>
      </div>

      {/* Main Chat Area */}
      <div className="flex-1 bg-white rounded-xl shadow-sm border border-slate-200 flex flex-col overflow-hidden min-w-0">
        {/* Chat Header */}
        <div className="h-16 border-b border-slate-200 flex items-center justify-between px-6 shrink-0">
          <div>
            <div className="flex items-center gap-3">
              <h2 className="font-bold text-slate-900">{activeTicket.user}</h2>
              <span className="text-xs font-medium text-slate-500 bg-slate-100 px-2 py-0.5 rounded-md">
                {activeTicket.id}
              </span>
            </div>
            <div className="text-sm text-slate-500">{activeTicket.subject}</div>
          </div>
          <div className="flex items-center gap-3">
            <button className="bg-blue-50 text-blue-700 px-3 py-1.5 rounded-lg text-sm font-medium hover:bg-blue-100 transition-colors">
              Assign to me
            </button>
            <button className="p-2 text-slate-400 hover:text-slate-600 rounded-lg hover:bg-slate-50 transition-colors">
              <span className="material-symbols-outlined text-lg">more_vert</span>
            </button>
          </div>
        </div>

        {/* Chat Messages */}
        <div className="flex-1 overflow-y-auto p-6 space-y-6 bg-slate-50/50">
          {messages.map((msg) => (
            <div key={msg.id} className={`flex ${msg.sender === 'user' ? 'justify-start' : msg.sender === 'system' ? 'justify-center' : 'justify-end'}`}>
              {msg.sender === 'system' ? (
                <div className="bg-slate-100 text-slate-500 text-xs font-medium px-4 py-1.5 rounded-full flex items-center gap-2">
                  <span className="material-symbols-outlined text-[14px]">schedule</span>
                  {msg.text}
                </div>
              ) : (
                <div className={`flex gap-3 max-w-[80%] ${msg.sender === 'bot' ? 'flex-row-reverse' : ''}`}>
                  <div className={`w-8 h-8 rounded-full flex items-center justify-center shrink-0 ${
                    msg.sender === 'user' ? 'bg-slate-200 text-slate-600' : 'bg-blue-100 text-blue-700'
                  }`}>
                    {msg.sender === 'user' ? <span className="material-symbols-outlined text-sm">person</span> : <span className="material-symbols-outlined text-sm">smart_toy</span>}
                  </div>
                  <div className={`flex flex-col ${msg.sender === 'bot' ? 'items-end' : 'items-start'}`}>
                    <div className={`px-4 py-2.5 rounded-2xl text-sm ${
                      msg.sender === 'user' 
                        ? 'bg-white border border-slate-200 text-slate-800 rounded-tl-sm shadow-sm' 
                        : 'bg-blue-600 text-white rounded-tr-sm shadow-sm'
                    }`}>
                      {msg.text}
                    </div>
                    <span className="text-[10px] text-slate-400 mt-1 px-1">{msg.time}</span>
                  </div>
                </div>
              )}
            </div>
          ))}
        </div>

        {/* Chat Input */}
        <div className="p-4 border-t border-slate-200 bg-white shrink-0">
          <div className="flex items-center gap-2">
            <button className="p-2 text-slate-400 hover:text-slate-600 hover:bg-slate-50 rounded-lg transition-colors">
              <span className="material-symbols-outlined text-lg">attach_file</span>
            </button>
            <div className="flex-1 relative">
              <input 
                type="text" 
                placeholder="Type your message..." 
                value={messageInput}
                onChange={(e) => setMessageInput(e.target.value)}
                className="w-full pl-4 pr-12 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-sm focus:bg-white focus:border-blue-500 focus:ring-2 focus:ring-blue-200 outline-none transition-all"
                onKeyDown={(e) => {
                  if (e.key === 'Enter' && messageInput.trim()) {
                    setMessageInput("");
                  }
                }}
              />
              <button 
                className="absolute right-2 top-1/2 -translate-y-1/2 p-1.5 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors disabled:opacity-50 disabled:cursor-not-allowed flex items-center justify-center"
                disabled={!messageInput.trim()}
                onClick={() => setMessageInput("")}
              >
                <span className="material-symbols-outlined text-sm">send</span>
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
