# SysInd Tender Module

A comprehensive Flutter-based tender management system for government and private sector opportunities.

## 📱 Features

### 1. Tender Dashboard
- Search functionality with filters
- Category tabs (For You, Government, Private, Export)
- Top Picks section with featured tenders
- Matched Tenders based on user preferences
- Bookmark/Save tenders for later review
- AI Support floating action button
- Real-time tender cards with:
  - Tender title and business value
  - Bid deadline and days remaining
  - Location information
  - Quick bookmark functionality

### 2. Registration Page
- Complete registration form with:
  - User Name
  - Email Address
  - Mobile Number
  - Company Name
  - GST Number
  - Tender Interest Category
- Pre-qualification process selection (Frontend/Backend)
- Form validation
- Success confirmation dialog

### 3. Process Page
- Step-by-step tender process with 4 stages:
  1. **Invitation** - Review tender requirements
  2. **Purchase** - Buy tender documents
  3. **Bid Submission** - Submit proposals
  4. **Review** - Track bid status
- Expandable/collapsible step cards
- Duration estimates for each step
- Process type badges (Frontend/Backend)
- Quick Support section with AI Bot and Call assistance
- Visual progress tracking with connector lines

### 4. Profile Page
- User profile with editable information:
  - Profile picture (with edit option)
  - Name and email
  - Mobile number
  - Company details
  - GST information
- Personal Information section
- Settings section with quick access to:
  - Email settings
  - Mobile settings
  - Company info
  - GST details
  - App preferences

### 5. Saved Tenders Page
- View all bookmarked tenders
- Saved tender counter
- Detailed tender cards with:
  - Business value and location
  - Bid deadline with countdown
  - Color-coded urgency indicators (red/orange/green)
  - View details button
  - Share functionality
- Remove individual tenders
- Clear all saved tenders option
- Empty state with call-to-action
- Tender details bottom sheet with full information

### 6. Settings/More Page
- **Account Section:**
  - Saved Tenders (with badge counter)
  - Push Notifications toggle
- **Preferences Section:**
  - Products catalog
  - Language selection (English, Hindi, Tamil, Telugu, Kannada)
- **Information Section:**
  - About SysInd Tender
  - Terms and Conditions
  - Privacy Policy
- **Authentication:**
  - Create Account button
  - Log In button

## 🎨 Design System

### Color Scheme
- **Primary Blue:** `#2F80ED`
- **Background:** `#F5F5F5` (Light Grey)
- **Card Background:** `#FFFFFF` (White)
- **Text Primary:** `#000000` (Black 87%)
- **Text Secondary:** `#757575` (Grey)
- **Success:** Green accents
- **Warning:** Orange accents
- **Error:** Red accents

### UI Components
- **Cards:** Rounded corners (12px radius) with subtle shadows
- **Buttons:** 
  - Primary: Blue background with white text
  - Secondary: White/outlined with blue text
  - Rounded corners (8-12px)
- **Icons:** Material Design icons with consistent sizing
- **Typography:**
  - Headings: Bold, 18-24px
  - Body: Regular, 14-16px
  - Captions: 12-13px
- **Spacing:** Consistent 8px grid system

### Navigation
- **Bottom Navigation Bar** with 5 tabs:
  1. Tenders (Dashboard)
  2. Registration
  3. Process
  4. Profile
  5. More (Settings)
- Persistent navigation across all pages
- Active tab highlighting with primary blue color

## 📂 File Structure

```
lib/tender/
├── tender_module.dart              # Module exports
├── tender_dashboard.dart           # Main dashboard with tender listings
├── tender_registration_page.dart   # Registration form
├── tender_process_page.dart        # Process tracking
├── tender_profile_page.dart        # User profile
├── tender_saved_page.dart          # Saved/bookmarked tenders
├── tender_settings_page.dart       # Settings and more options
└── README.md                       # This file
```

## 🚀 Usage

### Importing the Module
```dart
import 'package:sysind/tender/tender_module.dart';
```

### Launching Tender Dashboard
```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => const TenderDashboard(),
  ),
);
```

### Navigation Flow
The module uses a callback-based navigation system between pages:
- Each page receives an `onNavigate(int index)` callback
- Bottom navigation bar index determines the destination page
- Saved tenders list is passed between relevant pages for state management

## 🔧 Technical Details

### State Management
- Uses StatefulWidget for dynamic content
- Local state management with setState()
- Data passed through constructor parameters
- Callback functions for inter-page communication

### Key Features Implementation
- **Search:** TextField with search controller
- **Tabs:** TabController for category switching
- **Bookmarks:** List-based storage with add/remove functionality
- **Forms:** Form validation with TextFormField
- **Dialogs:** AlertDialog and BottomSheet for interactions
- **Animations:** Expandable cards with smooth transitions

### Mock Data
Currently uses mock data for demonstration:
- Sample tenders with realistic information
- Default user profile (Archana Kannan)
- Placeholder company details

### Future Enhancements
- Backend API integration
- Real-time tender updates
- Advanced search and filtering
- Document upload functionality
- AI chatbot implementation
- Push notification system
- Multi-language support completion
- Authentication system
- Payment gateway integration

## 📱 Screen Specifications

### Dashboard Screen
- AppBar with logo, search, and menu
- Search bar with button
- Horizontal category tabs
- Scrollable tender list with cards
- Floating AI Support button

### Registration Screen
- Form with 6 input fields
- Process type selection (2 buttons)
- Submit button
- Success dialog

### Process Screen
- Header with statistics
- 4 expandable process step cards
- Quick Support card at bottom

### Profile Screen
- Circular profile image with edit button
- Personal information card
- Settings card with 5 items

### Saved Tenders Screen
- Empty state or list view
- Counter badge
- Detailed tender cards
- Bottom sheet for tender details

### Settings Screen
- Grouped menu items
- Toggle switches for preferences
- Language selector dialog
- About dialog
- Auth buttons at bottom

## 🎯 Best Practices

1. **Responsive Design:** All layouts adapt to different screen sizes
2. **Material Design:** Follows Flutter Material Design guidelines
3. **Code Organization:** Separated concerns with multiple files
4. **Reusable Widgets:** Common patterns extracted into methods
5. **User Feedback:** SnackBars and dialogs for all actions
6. **Accessibility:** Clear labels and sufficient touch targets
7. **Performance:** Efficient list rendering with ListView.builder

## 📄 License

Part of the SysInd platform.
© 2025 SysInd InfoTech. All rights reserved.

---

**Version:** 1.0.0  
**Last Updated:** March 2026  
**Platform:** Flutter (Android & iOS)
