/**
 * Shopping Cart Feature - TypeScript Interfaces
 * 
 * Core type definitions for the shopping cart functionality.
 * Ensures type safety across all cart operations.
 */

/** Represents a single item in the shopping cart */
export interface CartItem {
  /** Unique identifier for the product */
  id: string;
  /** Display name of the product */
  name: string;
  /** Price per unit in dollars */
  price: number;
  /** Product image URL */
  imageUrl: string;
  /** Quantity of this item in cart */
  quantity: number;
}

/** Input type for adding new items to cart (without quantity) */
export interface AddCartItem {
  id: string;
  name: string;
  price: number;
  imageUrl: string;
}

/** Complete cart state structure */
export interface CartState {
  /** Array of all items currently in the cart */
  items: CartItem[];
  /** Flag indicating if cart drawer is open */
  isOpen: boolean;
}

/** Available cart actions for state management */
export interface CartActions {
  /** Add a new item to cart or increase quantity if exists */
  addItem: (item: AddCartItem) => void;
  /** Remove item completely from cart */
  removeItem: (id: string) => void;
  /** Update quantity of existing item */
  updateQuantity: (id: string, quantity: number) => void;
  /** Toggle cart drawer visibility */
  toggleCart: () => void;
  /** Close cart drawer */
  closeCart: () => void;
  /** Clear entire cart */
  clearCart: () => void;
}

/** Combined cart store interface */
export interface CartStore extends CartState, CartActions {}
