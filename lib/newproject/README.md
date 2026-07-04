# NEW PROJECT Module

## Overview
The New Project tool is a comprehensive project intelligence platform that enables users to discover, track, and explore infrastructure, industrial, and corporate projects across India and internationally.

## Features

### 1. Project Discovery
- **Indian Projects**: Track domestic infrastructure and industrial projects
- **International Projects**: Monitor global project developments
- **Government Projects**: Follow government-funded initiatives
- **Private Projects**: Stay updated on private sector investments

### 2. Search & Filter
- Search projects by name
- Filter by state (Indian projects)
- Filter by district (Indian projects)
- Real-time search functionality available on all tabs

### 3. Project Categories

#### Indian Projects
- Green energy initiatives
- Infrastructure development
- Manufacturing expansions
- Technology investments
- State-wise project tracking

#### International Projects
- Cross-border industrial ventures
- International collaborations
- Global infrastructure projects
- Country-specific developments

#### Government Projects
- Ministry-led initiatives
- Public infrastructure
- Budget allocations
- National programs
- Department-wise tracking

#### Private Projects
- Corporate investments
- Industrial expansions
- Sector-wise categorization
- Investment values
- Company-specific projects

## User Interface

### Navigation Structure
```
Home (Main Dashboard)
├── Indian Tab
├── International Tab
├── Government Tab
└── Private Tab
```

### Components

#### Header
- Logo: SysInd NewProject
- Search icon
- Clean white theme

#### Search Section
- Main search bar with "Search Projects" input
- State dropdown filter
- District dropdown filter
- Blue action button

#### Navigation Tabs
- Home
- Indian
- International
- Government
- Private

#### Project Cards
Each project card displays:
- Company/Organization logo (icon-based)
- Company/Department name
- Project description
- Additional metadata (budget/investment/location)

#### Bottom Navigation
- Home
- Indian
- International
- Government
- Private

## Design Guidelines

### Colors
- **Primary**: Blue (#0066FF)
- **Background**: White / Light Gray (#F5F5F5)
- **Cards**: White with subtle shadows
- **Text**: Black, Gray variants

### Layout
- Card-based design
- Consistent padding (16px)
- Rounded corners (12px for cards)
- Icon size: 50x50px for logos
- Shadow: Subtle elevation for cards

### Typography
- Title: 20-22px, Bold
- Company Name: 16px, Bold
- Description: 14px, Regular
- Tags: 12px, Semi-bold

## Files Structure

```
lib/newproject/
├── newproject_module.dart          # Main module entry point
├── newproject_home_page.dart       # Home page with tabs and search
├── indian_projects_page.dart       # Indian projects listing
├── international_projects_page.dart # International projects listing
├── government_projects_page.dart   # Government projects listing
├── private_projects_page.dart      # Private projects listing
└── README.md                       # This file
```

## Usage

To navigate to the New Project module:
```dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const NewProjectModule()),
);
```

## Key Functionalities

### Search Integration
The search functionality is integrated across all tabs, allowing users to:
- Search by project name
- Filter by location (state/district)
- Get instant results

### Tab Navigation
Users can switch between different project categories using:
- Top horizontal tabs
- Bottom navigation bar

### Project Cards
Clickable cards that can be extended to show:
- Full project details
- Contact information
- Timeline
- Investment breakdown

## Future Enhancements
- Project detail pages
- Bookmark/favorite functionality
- Share project information
- Filter by investment range
- Sort by date/investment
- Export project lists
- Notification for new projects
- Advanced search with multiple filters

## Sample Data
Currently using sample data for demonstration. Connect to a backend API for real-time project data.

## Dependencies
- flutter/material.dart

## Notes
- All search parameters are passed to individual pages
- State management can be improved with Provider/Bloc
- Icon-based logos used for demonstration (replace with actual company logos)
- Responsive design for different screen sizes
