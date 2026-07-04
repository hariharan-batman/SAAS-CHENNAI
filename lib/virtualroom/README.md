# Virtual Room Module

## Overview

The **Virtual Room** is a digital showroom platform where companies can showcase their products, brands, and demos in an interactive environment. It functions as a virtual exhibition hall combined with a product showroom and brand discovery platform.

## Purpose

The Virtual Room works like a virtual exhibition hall + product showroom + brand discovery platform where users can:

- 🏢 Explore brands
- 🛍️ Discover products
- 📺 Watch product demos
- 🎥 Attend live video sessions
- 🏛️ Join conference rooms
- 📱 View social media promotions

## Features

### 1. **Virtual Room Home Page** (`virtualroom_home_page.dart`)

The main landing page featuring:

- **Header**: SysInd Virtual Room branding with search icon
- **Search Bar**: Search for brands, products, companies, and categories
- **Navigation Tabs**: 
  - For You
  - Top Brands
  - Top Products
  - Categories
  - Social Media
- **Promotional Banner**: Large banner highlighting featured product promotions (e.g., car launches, special editions)
- **Featured Brands Section**: "Brands To Look Out For" showcasing popular brand logos (KIA, TATA, NISSAN, MAHINDRA, VOLKSWAGEN, etc.)
- **Bottom Navigation**: Quick access to Home, Brands, Products, Categories, and Social

### 2. **Top Brands Page** (`top_brands_page.dart`)

A comprehensive grid view of all available automobile brands:

- Grid layout displaying brand logos and names
- Brands include: KIA, Volkswagen, Mahindra, Suzuki, Tata, Nissan, Audi, Bentley, BMW, Bugatti, BYD, Ferrari, Toyota
- Each brand card is clickable to open the brand's showroom
- Search functionality to find specific brands
- Consistent bottom navigation

### 3. **Categories Page** (`categories_page.dart`)

Browse products by category with:

- Large centered "SysInd Virtual Room" title
- Prominent search bar for category exploration
- Category chips for quick access:
  - Cars
  - Bikes
  - Accessories
  - Electronics
  - Fashion
  - Technology
- Clean, minimalist design focused on search and discovery

### 4. **Social Media Page** (`social_media_page.dart`)

A brand media feed showing promotional content:

- **Media Cards**: Large, colorful cards displaying:
  - Product videos
  - Promotional posts
  - Brand announcements
  - Video metadata (views, time posted, duration)
  
- **Example Content**:
  - Nissan Magnite SUV promotion
  - Skateboard tips videos
  - Brand creator content

- **Left Sidebar Menu**:
  - Home
  - Company
  - Accessories
  - Customize
  - Upload Video
  - Profile
  - Settings
  - Awards & Reviews

- **Right Sidebar (Quick Actions)**:
  - 🔴 Live Video
  - ▶️ Product Demo
  - 🏛️ Conference Room

## UI Design Guidelines

### Color Scheme
- **Primary Color**: Blue (#2E5090 - Blue 900, #1976D2 - Blue 700)
- **Background**: White / Light Gray (#F5F5F5)
- **Accent Colors**: Teal, Orange, Purple (for media cards)

### Layout Style
- Card-based UI design
- Grid layouts for brand displays
- Large promotional banners
- Bottom navigation for consistent access
- Horizontal scrolling tabs

### Typography
- **Headers**: Bold, 18-24pt
- **Body Text**: Regular, 14-16pt
- **Labels**: Medium weight, 11-13pt

## Navigation Flow

```
Virtual Room Home
    ↓
├── Top Brands → Brand Showroom
├── Categories → Product Listings
├── Social Media → Media Feed
    ├── Live Video
    ├── Product Demo
    └── Conference Room
```

## Integration

To use the Virtual Room module in your app:

```dart
import 'package:your_app/virtualroom/virtualroom_module.dart';

// Navigate to Virtual Room
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => const VirtualRoomModule(),
  ),
);
```

## Files Structure

```
lib/virtualroom/
├── virtualroom_module.dart          # Main module entry point
├── virtualroom_home_page.dart       # Home page with banners and brands
├── top_brands_page.dart             # Grid of all brands
├── categories_page.dart             # Category browsing
├── social_media_page.dart           # Media feed with side menus
└── README.md                        # This file
```

## Key Interactions

1. **Search**: Users can search across all pages for brands, products, or categories
2. **Tab Navigation**: Horizontal tabs allow quick switching between content types
3. **Bottom Navigation**: Persistent bottom bar for core sections
4. **Side Drawers**: 
   - Left drawer for main menu navigation
   - Right drawer for quick actions (Live Video, Demo, Conference)
5. **Card Interaction**: Tap on brand/product cards to view details

## Future Enhancements

- [ ] Add brand detail pages with full product catalogs
- [ ] Implement live video streaming functionality
- [ ] Add product demo video player
- [ ] Create conference room video chat
- [ ] Implement user authentication and profiles
- [ ] Add favorites/wishlist functionality
- [ ] Integrate real-time notifications
- [ ] Add AR/VR product viewing
- [ ] Implement booking and scheduling system

## Technical Notes

- All pages use consistent Material Design widgets
- Responsive layouts adapt to different screen sizes
- Smooth animations for tab switching and navigation
- Optimized for both iOS and Android platforms
- Uses Flutter's navigation system for page transitions

---

**Module Version**: 1.0.0  
**Last Updated**: March 10, 2026  
**Maintainer**: SysInd Development Team
