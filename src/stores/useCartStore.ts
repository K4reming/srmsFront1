/**
 * Shopping Cart Store - Zustand Implementation
 * 
 * Centralized state management for shopping cart functionality.
 * Uses Zustand for optimal performance and localStorage persistence.
 */

import { create } from 'zustand';
import { persist } from 'zustand/middleware';
import type { CartStore, AddCartItem, CartItem } from '../types/cart';

/** Local storage key for cart persistence */
const CART_STORAGE_KEY = 'shopping-cart';

/**
 * Creates the cart store with persistent localStorage sync
 * 
 * Features:
 * - Automatic localStorage synchronization
 * - Type-safe operations
 * - Optimistic updates
 * - Quantity management
 */
export const useCartStore = create<CartStore>()(
  persist(
    (set, get) => ({
      // Initial state
      items: [],
      isOpen: false,

      // Actions
      addItem: (newItem: AddCartItem) => {
        set((state) => {
          const existingItem = state.items.find(
            (item) => item.id === newItem.id
          );

          if (existingItem) {
            // Increase quantity if item already exists
            return {
              items: state.items.map((item) =>
                item.id === newItem.id
                  ? { ...item, quantity: item.quantity + 1 }
                  : item
              ),
            };
          }

          // Add new item with quantity 1
          const cartItem: CartItem = { ...newItem, quantity: 1 };
          return {
            items: [...state.items, cartItem],
          };
        });
      },

      removeItem: (id: string) => {
        set((state) => ({
          items: state.items.filter((item) => item.id !== id),
        }));
      },

      updateQuantity: (id: string, quantity: number) => {
        if (quantity <= 0) {
          get().removeItem(id);
          return;
        }

        set((state) => ({
          items: state.items.map((item) =>
            item.id === id ? { ...item, quantity } : item
          ),
        }));
      },

      toggleCart: () => {
        set((state) => ({ isOpen: !state.isOpen }));
      },

      closeCart: () => {
        set({ isOpen: false });
      },

      clearCart: () => {
        set({ items: [] });
      },
    }),
    {
      name: CART_STORAGE_KEY,
      // Only persist cart items, not UI state like isOpen
      partialize: (state) => ({ items: state.items }),
    }
  )
);
