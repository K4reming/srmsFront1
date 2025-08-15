/**
 * Example Integration - Product Card Component
 * 
 * Demonstrates how to integrate the cart functionality into existing components.
 * Shows proper usage of the useCart hook and addItem action.
 */

import React from 'react';
import { useCart } from '../hooks/useCart';
import type { AddCartItem } from '../types/cart';

interface ProductCardProps {
  product: {
    id: string;
    name: string;
    price: number;
    imageUrl: string;
    description?: string;
  };
}

/**
 * Example product card showing cart integration
 * 
 * Demonstrates proper usage of the cart system with a realistic product card.
 * Includes add to cart functionality and loading states.
 */
export const ProductCard: React.FC<ProductCardProps> = ({ product }) => {
  const { addItem, items } = useCart();
  const [isAdding, setIsAdding] = React.useState(false);

  // Check if product is already in cart
  const cartItem = items.find(item => item.id === product.id);
  const isInCart = Boolean(cartItem);

  const handleAddToCart = async () => {
    setIsAdding(true);

    // Simulate async operation (e.g., API call)
    await new Promise(resolve => setTimeout(resolve, 300));

    const cartItem: AddCartItem = {
      id: product.id,
      name: product.name,
      price: product.price,
      imageUrl: product.imageUrl,
    };

    addItem(cartItem);
    setIsAdding(false);
  };

  return (
    <div className="bg-white rounded-lg shadow-md overflow-hidden hover:shadow-lg transition-shadow">
      {/* Product Image */}
      <div className="aspect-w-1 aspect-h-1 w-full overflow-hidden bg-gray-200">
        <img
          src={product.imageUrl}
          alt={product.name}
          className="h-48 w-full object-cover object-center group-hover:opacity-75"
          onError={(e) => {
            const target = e.target as HTMLImageElement;
            target.src = 'data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgdmlld0JveD0iMCAwIDIwMCAyMDAiIGZpbGw9Im5vbmUiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyI+CjxyZWN0IHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIiBmaWxsPSIjRjNGNEY2Ii8+CjxwYXRoIGQ9Ik02MCA2MEgxNDBWMTQwSDYwVjYwWiIgZmlsbD0iI0QxRDVEQiIvPgo8L3N2Zz4=';
          }}
        />
      </div>

      {/* Product Info */}
      <div className="p-4">
        <h3 className="text-lg font-semibold text-gray-900 mb-1">
          {product.name}
        </h3>
        
        {product.description && (
          <p className="text-sm text-gray-600 mb-2 line-clamp-2">
            {product.description}
          </p>
        )}

        <div className="flex items-center justify-between">
          <span className="text-xl font-bold text-gray-900">
            ${product.price.toFixed(2)}
          </span>

          {isInCart && (
            <span className="text-sm text-green-600 font-medium">
              In cart ({cartItem?.quantity})
            </span>
          )}
        </div>

        {/* Add to Cart Button */}
        <button
          onClick={handleAddToCart}
          disabled={isAdding}
          className={`
            mt-3 w-full py-2 px-4 rounded-lg font-medium
            transition-all duration-200
            focus:outline-none focus:ring-4 focus:ring-blue-300
            disabled:opacity-50 disabled:cursor-not-allowed
            ${isInCart 
              ? 'bg-green-100 text-green-800 hover:bg-green-200' 
              : 'bg-blue-600 text-white hover:bg-blue-700'
            }
          `}
        >
          {isAdding ? (
            <div className="flex items-center justify-center">
              <svg 
                className="animate-spin -ml-1 mr-2 h-4 w-4" 
                fill="none" 
                viewBox="0 0 24 24"
              >
                <circle 
                  className="opacity-25" 
                  cx="12" 
                  cy="12" 
                  r="10" 
                  stroke="currentColor" 
                  strokeWidth="4"
                />
                <path 
                  className="opacity-75" 
                  fill="currentColor" 
                  d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"
                />
              </svg>
              Adding...
            </div>
          ) : isInCart ? (
            'Add Another'
          ) : (
            'Add to Cart'
          )}
        </button>
      </div>
    </div>
  );
};

/**
 * Example App Component showing complete integration
 */
export const ExampleApp: React.FC = () => {
  // Sample products for demonstration
  const sampleProducts = [
    {
      id: 'product-1',
      name: 'Premium Widget',
      price: 29.99,
      imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30',
      description: 'High-quality widget with premium materials and excellent craftsmanship.',
    },
    {
      id: 'product-2',
      name: 'Deluxe Gadget',
      price: 49.99,
      imageUrl: 'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f',
      description: 'Advanced gadget with cutting-edge technology and sleek design.',
    },
    {
      id: 'product-3',
      name: 'Essential Tool',
      price: 19.99,
      imageUrl: 'https://images.unsplash.com/photo-1560472355-536de3962603',
      description: 'Must-have tool for everyday use with durable construction.',
    },
  ];

  return (
    <div className="min-h-screen bg-gray-100">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <h1 className="text-3xl font-bold text-gray-900 mb-8">
          Shopping Cart Demo
        </h1>
        
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          {sampleProducts.map((product) => (
            <ProductCard key={product.id} product={product} />
          ))}
        </div>
      </div>
    </div>
  );
};
