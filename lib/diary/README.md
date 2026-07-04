# SysInd Diary Module

A comprehensive business CRM mobile application module for managing Sales, Supporting, and Decision teams.

## Overview

**SysInd Diary** is a professional business diary application that helps companies manage their business activities across three main categories: Sales, Supporting Teams, and Decision Teams.

## Features

### 📊 Dashboard (Home Page)
- Clean, professional interface with blue and white theme
- Three main sections: Sales, Supporting, and Decision
- Bottom navigation for quick access to each category
- Direct navigation to all sub-modules

### 💼 Sales Module

#### 1. **Presales**
Manage customer quotes, leads, and follow-ups with comprehensive tracking:
- Customer information management
- Quote status tracking
- Purchase order management
- Invoice and delivery tracking
- Data table with search and filtering

#### 2. **Marketing**
Track marketing campaigns and lead sources:
- Campaign management
- Customer segment tracking
- Marketing channel selection
- Budget and timeline management
- Campaign list with status tracking

### 🛠️ Supporting Module

#### 3. **Costing Team**
Handle pricing, quotations, and financial calculations:
- Quote status management
- Vendor rate tracking
- Customer pricing
- Profit calculation
- Advanced filtering and reporting

#### 4. **Vendor Management**
Comprehensive vendor database and tracking:
- Vendor contact information
- Product and HSN code management
- Pricing and payment terms
- Active/Inactive status
- Product image upload
- Credit days tracking

#### 5. **Finance Management**
Project finance and pricing analysis:
- Project-based financial tracking
- Multi-level pricing (L1, L2, L3)
- Technical and commercial qualification
- GST difference calculation
- Profit/Loss analysis
- Approval and verification tracking

### ✅ Decision Module

#### 6. **Decision Maker**
Approve or reject business decisions:
- Company evaluation
- Technical and commercial verification
- Approval status tracking
- Feedback management
- Profit analysis

#### 7. **Decision Supporter**
Support the decision-making process:
- Same features as Decision Maker
- Supporting role in verification
- Collaborative decision tracking

## UI Design

- **Material Design 3** principles
- **Blue primary color** (#0066FF and #009688 for Decision)
- **White background** with subtle shadows
- **Rounded cards** for content sections
- **Professional typography** and spacing
- **Responsive layout** for mobile devices
- **Search bars** and **advanced filters** on all pages
- **Data tables** with horizontal scrolling
- **Action buttons**: Save, Edit, Back, Home

## Navigation

### Bottom Navigation Bar
- **Sales**: Access Presales and Marketing
- **Supporting**: Access Costing Team, Vendor Management, and Finance
- **Decision**: Access Decision Maker and Decision Supporter

### Action Buttons
All pages include:
- **Save**: Save form data
- **Edit**: Edit existing records
- **Back**: Return to previous page
- **Home**: Return to dashboard

## File Structure

```
lib/diary/
├── diary_module.dart          # Module exports
├── diary_dashboard.dart       # Main dashboard
├── presales_page.dart        # Presales module
├── marketing_page.dart       # Marketing module
├── costing_team_page.dart    # Costing team module
├── vendor_management_page.dart # Vendor management module
├── finance_management_page.dart # Finance module
└── decision_page.dart        # Decision maker/supporter module
```

## Usage

### Import the module
```dart
import 'diary/diary_module.dart';
```

### Navigate to Diary Dashboard
```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => const DiaryDashboard(),
  ),
);
```

### Navigate to specific pages
```dart
// Presales
Navigator.push(context, MaterialPageRoute(
  builder: (context) => const PresalesPage(),
));

// Decision Maker
Navigator.push(context, MaterialPageRoute(
  builder: (context) => const DecisionPage(isDM: true),
));

// Decision Supporter
Navigator.push(context, MaterialPageRoute(
  builder: (context) => const DecisionPage(isDM: false),
));
```

## Module Integration

The Diary module is integrated into the main SysInd app through the home page. Users can access it by tapping on the "Diary" service card in the "What we offer" section.

## Future Enhancements

- Backend integration for data persistence
- User authentication and role-based access
- Real-time data synchronization
- Export functionality (PDF, Excel)
- Analytics and reporting dashboard
- Notification system
- Multi-language support
- Dark mode theme

## Technical Stack

- **Framework**: Flutter
- **Language**: Dart
- **UI**: Material Design 3
- **State Management**: StatefulWidget (can be upgraded to Provider/Riverpod)

---

**Version**: 1.0.0  
**Last Updated**: March 6, 2026  
**Module**: SysInd Diary - Business CRM  
