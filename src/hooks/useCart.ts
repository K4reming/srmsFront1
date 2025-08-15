/**
 * Custom Cart Hook
 * 
 * Provides a clean API for components to interact with the cart store.
 * Includes computed values for total quantity and subtotal.
 */

import { useMemo } from 'react';
import { useCartStore } from '../stores/useCartStore';

/**
 * Custom hook that exposes cart state and actions with computed values
 * 
 * @returns Cart state, actions, and computed totals
 */
export const useCart = () => {
  const store = useCartStore();

  // Computed values for better performance
  const totalQuantity = useMemo(
    () => store.items.reduce((total, item) => total + item.quantity, 0),
    [store.items]
  );

  const subtotal = useMemo(
    () => store.items.reduce(
      (total, item) => total + item.price * item.quantity, 
      0
    ),
    [store.items]
  );

  // Format subtotal as currency
  const formattedSubtotal = useMemo(
    () => new Intl.NumberFormat('en-US', {
      style: 'currency',
      currency: 'USD',
    }).format(subtotal),
    [subtotal]
  );

  return {
    // State
    items: store.items,
    isOpen: store.isOpen,
    
    // Computed values
    totalQuantity,
    subtotal,
    formattedSubtotal,
    isEmpty: store.items.length === 0,
    
    // Actions
    addItem: store.addItem,
    removeItem: store.removeItem,
    updateQuantity: store.updateQuantity,
    toggleCart: store.toggleCart,
    closeCart: store.closeCart,
    clearCart: store.clearCart,
  };
};
