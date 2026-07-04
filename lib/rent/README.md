# RENT Module - SysInd Rent INHouse

## Overview

**SysInd Rent INHouse** is a comprehensive rental marketplace platform that connects users with equipment, furniture, electronics, and infrastructure items available for rent based on their location and category preferences.

## Purpose

The platform serves:
- **Businesses** - Access equipment without large capital investments
- **Offices** - Rent furniture and infrastructure on-demand
- **Individuals** - Affordable access to short-term equipment needs
- **Event Organizers** - Rent event equipment and supplies

## Main Features

### 🌍 Location-Based Search
- Search by pincode and location
- City-specific rental offerings
- Current location detection

### 📦 Product Categories
- Office Equipment (chairs, desks, printers)
- Electronics (laptops, monitors, projectors)
- Furniture (indoor and outdoor)
- Industrial Equipment & Machinery
- Camera and AV Equipment
- Power & Energy solutions
- Vehicles
- Cold Storage
- Commercial Building spaces
- Cloud Services
- And many more...

### 🏙️ City-Based Recommendations
Top cities covered:
- Coimbatore
- Chennai
- Bangalore
- Hyderabad
- Mumbai

### 🎯 User Features
- Browse top offers by city
- Category-wise product browsing
- Search and filter capabilities
- Product availability status
- Easy navigation between categories

## Module Structure

```
lib/rent/
├── rent_module.dart          # Main module entry with navigation
├── rent_home_page.dart       # Top Offers page (Page 1)
├── rent_category_page.dart   # Categories browsing page (Page 2)
└── README.md                 # This file
```

## Pages

### Page 1: Top Offers Page (Home)
**File:** `rent_home_page.dart`

#### Features:
- **Header Navigation**
  - SysInd Rent INHouse branding
  - Log In / Create Account options
  
- **Search Section**
  - Pincode input
  - Location input
  - Search button
  
- **Top Cities Selection**
  - Horizontal scrollable city pills
  - Active city highlighting
  - Dynamic offer updates based on selection
  
- **Product Categories Display**
  - Office Chairs showcase
  - Printers for Rent
  - Laptops for Rent
  - Office Equipment
  - Horizontal scrollable product cards
  - Product images with hover effects

#### User Flow:
1. User lands on home page
2. Enters location or selects a city
3. Views top offers in that location
4. Scrolls through product categories
5. Clicks on a product to view details

---

### Page 2: Category Page
**File:** `rent_category_page.dart`

#### Features:
- **Search Bar**
  - Real-time category search
  - Filter categories as you type
  
- **Location Options**
  - "Use my current location" toggle
  - City selection dropdown
  
- **Category Grid**
  - 2-column responsive grid layout
  - 16+ rental categories
  - Icon-based visual representation
  - "View Templates" call-to-action
  
#### Available Categories:
1. 💡 **Lighting**
2. ⚡ **Power & Energy**
3. 📷 **Camera and AV Equipment**
4. ⚙️ **Equipment & Machinery**
5. 💻 **Office Equipment**
6. 🏠 **House**
7. 🛋️ **Furniture**
8. ❄️ **Cold Storage**
9. 🚗 **Vehicle**
10. 🔧 **Tools**
11. 🏢 **Commercial Building**
12. ☁️ **Cloud Service**
13. 🌿 **Indoor / Outdoor Plants**
14. 🏊 **Water Sports**
15. 👔 **Suits and Wedding Dress**
16. 💻 **Laptop**

#### User Flow:
1. User navigates to Categories tab
2. Can search for specific category
3. Selects location preference
4. Browses category grid
5. Clicks category to view available items

---

## Design System

### Colors
- **Primary Blue:** `#2196F3` - Main brand color
- **Background:** `#FFFFFF` - Clean white background
- **Secondary Background:** `#F5F5F5` - Input fields and cards
- **Text Primary:** `#000000` (87% opacity)
- **Text Secondary:** Gray variants

### Typography
- **Title:** 24px, Bold
- **Heading:** 18-20px, Semi-bold
- **Body:** 14-15px, Regular
- **Caption:** 12-13px, Regular

### Components
- **Cards:** Rounded (16px), with subtle shadows
- **Buttons:** Rounded (12px), Blue primary color
- **Input Fields:** Rounded (12px), Light gray background
- **Navigation:** Bottom tab bar with icon + label

### Layout
- **Card-based design** for products
- **Grid layout** for categories (2 columns)
- **Horizontal scrolling** for product listings
- **Responsive** padding and spacing

---

## Navigation

The module uses a bottom navigation bar with 3 tabs:
1. **Home** 🏠 - Top offers and featured products
2. **Categories** 📋 - Browse all categories
3. **Settings** ⚙️ - User preferences (placeholder)

---

## Key Functionality

### Search & Filter
```dart
// Search by location
- Enter pincode
- Enter location name
- Click Search button
```

### City Selection
```dart
// Select from top cities
- Tap on city pill
- View offers for that city
- Dynamic content loading
```

### Category Navigation
```dart
// Browse categories
- Search categories by name
- Filter in real-time
- Click to view category items
```

---

## Future Enhancements

### Planned Features:
- [ ] Product detail pages
- [ ] Booking and rental request system
- [ ] User authentication and profiles
- [ ] Wishlist and favorites
- [ ] Rental history tracking
- [ ] Payment integration
- [ ] Review and rating system
- [ ] Real-time availability updates
- [ ] Advanced filters (price, duration, brand)
- [ ] Chat with sellers
- [ ] Image gallery for products
- [ ] Map view of available items
- [ ] Push notifications for offers

---

## Integration Points

### External Services (Future):
- Payment Gateway (Stripe/Razorpay)
- Location Services (Google Maps API)
- Authentication (Firebase Auth)
- Cloud Storage (Firebase Storage)
- Push Notifications (FCM)
- Analytics (Firebase Analytics)

---

## Development Notes

### State Management
Currently using `StatefulWidget` with `setState()`. For scaling:
- Consider Provider/Riverpod for state management
- Implement repository pattern for data layer
- Add caching for frequently accessed data

### API Integration
Placeholder for future backend integration:
```dart
// Example API endpoints
GET /api/products?city={city}&category={category}
GET /api/categories
POST /api/rentals
GET /api/user/bookings
```

### Testing
- Unit tests for business logic
- Widget tests for UI components
- Integration tests for user flows
- Performance testing for large lists

---

## Usage

To use the RENT module in your app:

```dart
import 'package:yourapp/rent/rent_module.dart';

// Navigate to RENT module
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => const RentModule(),
  ),
);
```

---

## Dependencies

Current Flutter dependencies used:
- `flutter/material.dart` - Material Design components

No external packages required for basic functionality.

---

## Support

For issues, feature requests, or contributions, please contact the SysInd development team.

---

**Version:** 1.0.0  
**Last Updated:** March 11, 2026  
**Status:** Active Development  
**Platform:** Flutter (Cross-platform)
