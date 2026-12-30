/**
 * @license
 * SPDX-License-Identifier: Apache-2.0
 */

import React, { useState } from 'react';
import Sidebar from './components/Sidebar';
import Dashboard from './components/Dashboard';
import Transactions from './components/Transactions';
import Cards from './components/Cards';
import BillPay from './components/BillPay';
import AIAssistant from './components/AIAssistant';
import SavingsGoals from './components/SavingsGoals';
import Settings from './components/Settings';

export default function App() {
  const [currentScreen, setCurrentScreen] = useState('dashboard');

  return (
    <div className="flex h-screen w-full overflow-hidden bg-background-light">
      <Sidebar currentScreen={currentScreen} setCurrentScreen={setCurrentScreen} />
      {currentScreen === 'dashboard' ? (
        <Dashboard />
      ) : currentScreen === 'transactions' ? (
        <Transactions />
      ) : currentScreen === 'cards' ? (
        <Cards />
      ) : currentScreen === 'billpay' ? (
        <BillPay />
      ) : currentScreen === 'ai' ? (
        <AIAssistant />
      ) : currentScreen === 'savings' ? (
        <SavingsGoals />
      ) : currentScreen === 'settings' ? (
        <Settings />
      ) : (
        <div className="flex flex-1 items-center justify-center">
          <div className="text-center">
            <span className="material-symbols-outlined text-6xl text-slate-300 mb-4">construction</span>
            <h2 className="text-2xl font-bold text-slate-700">Coming Soon</h2>
            <p className="text-slate-500 mt-2">The {currentScreen} screen is under construction.</p>
          </div>
        </div>
      )}
    </div>
  );
}
