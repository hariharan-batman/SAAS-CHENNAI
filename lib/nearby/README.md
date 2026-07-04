# Nearby Module

## Overview
The **Nearby** module is a location-based discovery platform that helps users find local services, businesses, offers, and places around their location. It combines local discovery, deals, and a service directory.

## Features

### 🏠 Home Page
- Search functionality for nearby businesses
- Location selector dropdown
- Category navigation tabs (Top Offers, Restaurant, Hotels, Spa, etc.)
- Promotional offer banners (Haircuts, Buffets, etc.)
- Featured companies section with discount labels
- Quick access to different service categories

### 🍽️ Restaurants Page
- Filtered restaurant listings
- Category filters (Health, Hospitals, Farmers)
- Restaurant cards with:
  - Images
  - Star ratings
  - Offers and discounts
  - Location information
  - Tags (Cafe, Rustic, etc.)
- "Buy Now" action buttons

### 📱 Categories Page
- Grid layout of all service categories
- Icon-based category cards
- Categories include:
  - Restaurant
  - Hotel
  - Spa
  - Activities
  - Salon
  - Tourism
- Additional category filters section

### 🎁 Offers Page
- List of promotional offers and deals
- Offer cards with:
  - Business name
  - Offer title
  - Discount percentage
  - Star ratings
  - Time posted
  - "Buy Now" buttons
- Visual gradient backgrounds

### 🛍️ Purchased Page
- List of user purchases
- Purchase details:
  - Service/package name
  - Purchase date
  - Price
  - Status (Active/Used)
- Empty state for no purchases

### 💾 Saved Page
- User's saved offers and deals
- Bookmark functionality
- Empty state with helpful message

### 👤 Member Page
- User profile section
- Membership points card
- Category quick access grid
- Menu options:
  - Order History
  - Favorites
  - Rewards
  - Help & Support
- Settings access

### 🎫 Promocode Page
- List of available promo codes
- Promo card details:
  - Code
  - Discount percentage
  - Description
  - Validity period
  - Apply button
- Color-coded by type

## Navigation

### Bottom Navigation Bar
The module includes a bottom navigation bar with 5 tabs:

1. **Home** - Main discovery page
2. **Purchases** - User's purchase history
3. **Categories** - All service categories
4. **Member** - User profile and membership
5. **Promocode** - Available promo codes

## Design Guidelines

### Color Scheme
- **Primary Color**: Blue (#0066FF)
- **Background**: White
- **Accent**: Yellow (#FFC107) for CTA buttons
- **Text**: Black87 for primary, Grey600 for secondary

### UI Style
- Card-based layout
- Rounded corners (12px radius)
- Subtle shadows for depth
- Gradient backgrounds for premium elements
- Icon-based navigation
- Horizontal scrolling categories

## File Structure

```
lib/nearby/
├── nearby_module.dart          # Main module with bottom navigation
├── nearby_home_page.dart       # Home page with offers and companies
├── restaurants_page.dart       # Restaurant listings
├── categories_page.dart        # Category grid view
├── offers_page.dart            # Promotional offers
├── purchased_page.dart         # Purchase history
├── saved_page.dart             # Saved offers
├── member_page.dart            # Member profile
├── promocode_page.dart         # Promo codes
└── README.md                   # This file
```

## Usage

To use the Nearby module in your app:

```dart
import 'package:your_app/lib/nearby/nearby_module.dart';

// Navigate to Nearby module
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const NearbyModule()),
);
```

## Key Features Implementation

### Location-Based Discovery
- Current location detection
- Location selector dropdown
- Search functionality

### Service Categories
- Multiple categories (Restaurant, Hotel, Spa, etc.)
- Horizontal tab navigation
- Category filtering

### Offers & Deals
- Promotional banners
- Discount labels
- Time-based validity
- "Buy Now" call-to-action

### User Account
- Profile management
- Membership points system
- Purchase history
- Saved offers
- Promo codes

## Future Enhancements

- [ ] Real location API integration
- [ ] Map view for nearby services
- [ ] Real-time offer updates
- [ ] Push notifications for new deals
- [ ] Review and rating system
- [ ] Payment gateway integration
- [ ] Social sharing of offers
- [ ] Favorites synchronization
- [ ] Advanced search filters

## Dependencies

This module uses standard Flutter widgets and Material Design components. No external packages are required for the basic implementation.

## Notes

- Images are referenced but need to be added to `assets/` folder
- Location services need to be implemented
- Backend API integration required for live data
- Authentication required for user-specific features
