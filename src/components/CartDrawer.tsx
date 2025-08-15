/**
 * Cart Drawer Component
 * 
 * Slide-in panel showing cart contents with quantity controls and checkout.
 * Features smooth animations, accessibility, and responsive design.
 */

import React from 'react';
import { useCart } from '../hooks/useCart';

/**
 * Slide-in cart drawer with item management and checkout
 * 
 * Displays cart items with quantity controls, pricing, and totals.
 * Includes backdrop overlay and smooth slide animations.
 */
export const CartDrawer: React.FC = () => {
  const {
    items,
    isOpen,
    isEmpty,
    totalQuantity,
    formattedSubtotal,
    updateQuantity,
    removeItem,
    closeCart,
    clearCart,
  } = useCart();

  // Prevent body scroll when drawer is open
  React.useEffect(() => {
    if (isOpen) {
      document.body.style.overflow = 'hidden';
    } else {
      document.body.style.overflow = 'unset';
    }

    return () => {
      document.body.style.overflow = 'unset';
    };
  }, [isOpen]);

  if (!isOpen) return null;

  return (
    <div className="fixed inset-0 z-50 overflow-hidden">
      {/* Backdrop */}
      <div
        className="absolute inset-0 bg-black bg-opacity-50 transition-opacity"
        onClick={closeCart}
        aria-hidden="true"
      />

      {/* Drawer */}
      <div className="absolute right-0 top-0 h-full w-full max-w-md bg-white shadow-xl">
        <div className="flex h-full flex-col">
          {/* Header */}
          <div className="flex items-center justify-between border-b px-4 py-3">
            <h2 className="text-lg font-semibold text-gray-900">
              Shopping Cart ({totalQuantity})
            </h2>
            <button
              onClick={closeCart}
              className={`
                p-2 text-gray-400 hover:text-gray-600
                rounded-full hover:bg-gray-100
                transition-colors duration-200
                focus:outline-none focus:ring-2 focus:ring-blue-500
              `}
              aria-label="Close cart"
            >
              <svg className="w-5 h-5" fill="currentColor" viewBox="0 0 20 20">
                <path
                  fillRule="evenodd"
                  d="M4.293 4.293a1 1 0 011.414 0L10 8.586l4.293-4.293a1 1 0 111.414 1.414L11.414 10l4.293 4.293a1 1 0 01-1.414 1.414L10 11.414l-4.293 4.293a1 1 0 01-1.414-1.414L8.586 10 4.293 5.707a1 1 0 010-1.414z"
                  clipRule="evenodd"
                />
              </svg>
            </button>
          </div>

          {/* Content */}
          <div className="flex-1 overflow-y-auto px-4 py-4">
            {isEmpty ? (
              <div className="flex flex-col items-center justify-center h-64">
                <svg
                  className="w-16 h-16 text-gray-300 mb-4"
                  fill="none"
                  stroke="currentColor"
                  viewBox="0 0 24 24"
                >
                  <path
                    strokeLinecap="round"
                    strokeLinejoin="round"
                    strokeWidth={1}
                    d="M3 3h2l.4 2M7 13h10l4-8H5.4m0 0L7 13m0 0l-2.5 5M7 13l2.5 5m0 0h8"
                  />
                </svg>
                <p className="text-gray-500 text-center">
                  Your cart is empty
                </p>
              </div>
            ) : (
              <div className="space-y-4">
                {items.map((item) => (
                  <div key={item.id} className="flex items-center space-x-3">
                    {/* Product Image */}
                    <img
                      src={item.imageUrl}
                      alt={item.name}
                      className="w-16 h-16 object-cover rounded-lg bg-gray-100"
                      onError={(e) => {
                        const target = e.target as HTMLImageElement;
                        target.src = 'data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iNjQiIGhlaWdodD0iNjQiIHZpZXdCb3g9IjAgMCA2NCA2NCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3Qgd2lkdGg9IjY0IiBoZWlnaHQ9IjY0IiBmaWxsPSIjRjNGNEY2Ii8+CjxwYXRoIGQ9Ik0yMSAyMUg0M1Y0M0gyMVYyMVoiIGZpbGw9IiNEMUQ1REIiLz4KPC9zdmc+';
                      }}
                    />

                    {/* Product Details */}
                    <div className="flex-1 min-w-0">
                      <h3 className="text-sm font-medium text-gray-900 truncate">
                        {item.name}
                      </h3>
                      <p className="text-sm text-gray-500">
                        ${item.price.toFixed(2)} each
                      </p>
                      <p className="text-sm font-medium text-gray-900">
                        ${(item.price * item.quantity).toFixed(2)}
                      </p>
                    </div>

                    {/* Quantity Controls */}
                    <div className="flex items-center space-x-2">
                      <button
                        onClick={() => updateQuantity(item.id, item.quantity - 1)}
                        className={`
                          w-8 h-8 rounded-full border border-gray-300
                          flex items-center justify-center
                          hover:bg-gray-50 transition-colors
                          focus:outline-none focus:ring-2 focus:ring-blue-500
                        `}
                        aria-label="Decrease quantity"
                      >
                        <svg className="w-4 h-4" fill="currentColor" viewBox="0 0 20 20">
                          <path
                            fillRule="evenodd"
                            d="M3 10a1 1 0 011-1h12a1 1 0 110 2H4a1 1 0 01-1-1z"
                            clipRule="evenodd"
                          />
                        </svg>
                      </button>

                      <span className="w-8 text-center text-sm font-medium">
                        {item.quantity}
                      </span>

                      <button
                        onClick={() => updateQuantity(item.id, item.quantity + 1)}
                        className={`
                          w-8 h-8 rounded-full border border-gray-300
                          flex items-center justify-center
                          hover:bg-gray-50 transition-colors
                          focus:outline-none focus:ring-2 focus:ring-blue-500
                        `}
                        aria-label="Increase quantity"
                      >
                        <svg className="w-4 h-4" fill="currentColor" viewBox="0 0 20 20">
                          <path
                            fillRule="evenodd"
                            d="M10 3a1 1 0 011 1v5h5a1 1 0 110 2h-5v5a1 1 0 11-2 0v-5H4a1 1 0 110-2h5V4a1 1 0 011-1z"
                            clipRule="evenodd"
                          />
                        </svg>
                      </button>

                      <button
                        onClick={() => removeItem(item.id)}
                        className={`
                          ml-2 p-1 text-red-500 hover:text-red-700
                          rounded transition-colors
                          focus:outline-none focus:ring-2 focus:ring-red-500
                        `}
                        aria-label="Remove item"
                      >
                        <svg className="w-4 h-4" fill="currentColor" viewBox="0 0 20 20">
                          <path
                            fillRule="evenodd"
                            d="M9 2a1 1 0 000 2h2a1 1 0 100-2H9z"
                            clipRule="evenodd"
                          />
                          <path
                            fillRule="evenodd"
                            d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z"
                            clipRule="evenodd"
                          />
                        </svg>
                      </button>
                    </div>
                  </div>
                ))}

                {/* Clear Cart Button */}
                {!isEmpty && (
                  <button
                    onClick={clearCart}
                    className={`
                      w-full mt-4 py-2 px-4
                      text-sm text-red-600 border border-red-200
                      rounded-lg hover:bg-red-50
                      transition-colors duration-200
                      focus:outline-none focus:ring-2 focus:ring-red-500
                    `}
                  >
                    Clear Cart
                  </button>
                )}
              </div>
            )}
          </div>

          {/* Footer */}
          {!isEmpty && (
            <div className="border-t bg-gray-50 px-4 py-4">
              <div className="flex justify-between items-center mb-4">
                <span className="text-base font-medium text-gray-900">
                  Subtotal:
                </span>
                <span className="text-lg font-bold text-gray-900">
                  {formattedSubtotal}
                </span>
              </div>

              <button
                className={`
                  w-full bg-blue-600 hover:bg-blue-700
                  text-white font-medium py-3 px-4 rounded-lg
                  transition-colors duration-200
                  focus:outline-none focus:ring-4 focus:ring-blue-300
                  disabled:opacity-50 disabled:cursor-not-allowed
                `}
                onClick={() => {
                  // Placeholder for checkout functionality
                  alert('Checkout functionality would be implemented here');
                }}
              >
                Checkout ({totalQuantity} items)
              </button>
            </div>
          )}
        </div>
      </div>
    </div>
  );
};
