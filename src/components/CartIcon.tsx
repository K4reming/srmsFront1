/**
 * Cart Icon Component
 * 
 * Floating action button that displays cart item count and toggles cart drawer.
 * Features animated badge with quantity and responsive design.
 */

import React from 'react';
import { useCart } from '../hooks/useCart';

/**
 * Floating cart icon with quantity badge
 * 
 * Positioned fixed to bottom-right of screen for easy access.
 * Shows animated badge when items are in cart.
 */
export const CartIcon: React.FC = () => {
  const { totalQuantity, toggleCart } = useCart();

  return (
    <button
      onClick={toggleCart}
      className={`
        fixed bottom-6 right-6 z-50
        w-14 h-14 bg-blue-600 hover:bg-blue-700
        text-white rounded-full shadow-lg
        flex items-center justify-center
        transition-all duration-200 ease-in-out
        hover:scale-105 active:scale-95
        focus:outline-none focus:ring-4 focus:ring-blue-300
      `}
      aria-label={`Shopping cart with ${totalQuantity} items`}
    >
      {/* Cart Icon SVG */}
      <svg
        className="w-6 h-6"
        fill="none"
        stroke="currentColor"
        viewBox="0 0 24 24"
        xmlns="http://www.w3.org/2000/svg"
      >
        <path
          strokeLinecap="round"
          strokeLinejoin="round"
          strokeWidth={2}
          d="M3 3h2l.4 2M7 13h10l4-8H5.4m0 0L7 13m0 0l-2.5 5M7 13l2.5 5m0 0h8"
        />
      </svg>

      {/* Quantity Badge */}
      {totalQuantity > 0 && (
        <span
          className={`
            absolute -top-2 -right-2
            bg-red-500 text-white text-xs font-bold
            w-6 h-6 rounded-full
            flex items-center justify-center
            animate-pulse
            ${totalQuantity > 99 ? 'text-[10px]' : ''}
          `}
        >
          {totalQuantity > 99 ? '99+' : totalQuantity}
        </span>
      )}
    </button>
  );
};
