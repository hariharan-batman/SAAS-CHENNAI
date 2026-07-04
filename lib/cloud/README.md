# Cloud Module - SysInd/Newcloud

A comprehensive social networking module for Flutter with Instagram/LinkedIn style UI.

## 📱 Features

The Cloud module contains 4 main pages with full functionality:

### 1. **Home Page (Feed)**
- Horizontal scrollable story/company list
- Social feed with post cards
- Like, comment, share, and bookmark functionality
- Pull-to-refresh support
- Interactive engagement actions

### 2. **Explore Page**
- Pinterest/Instagram style grid layout
- Masonry-style content display
- Search bar with filter options
- Trending images and projects

### 3. **Notifications Page**
- Two tabs: Messages and Activity
- Real-time notification list
- Unread indicators with badges
- Company/user avatars with details

### 4. **Profile Page**
- User profile header with avatar
- Stats display (Posts, Saved, Tagged, Direction)
- Four tabs for content organization
- Edit profile and follow actions
- Empty state with call-to-action

### 5. **Chat Page**
- Placeholder for messaging functionality
- Ready for future implementation

## 🗂️ Project Structure

```
lib/cloud/
├── cloud_module.dart              # Main module with bottom navigation
├── components/
│   ├── story_list.dart           # Horizontal scrollable stories
│   ├── post_card.dart            # Social post card with actions
│   ├── explore_grid.dart         # Masonry grid for explore page
│   ├── notification_list.dart    # Notification items list
│   ├── profile_header.dart       # Profile info section
│   └── profile_tabs.dart         # Profile content tabs
└── pages/
    ├── cloud_home_page.dart      # Feed/Home page
    ├── cloud_explore_page.dart   # Discovery page
    ├── cloud_notifications_page.dart  # Notifications
    └── cloud_profile_page.dart   # User profile
```

## 🎨 Design System

### Colors
- **Primary**: Blue (`#0066FF`)
- **Background**: White
- **Card Shadow**: Soft grey shadow
- **Accent**: Light blue for interactions

### UI Components
- Rounded cards (12px border radius)
- Clean Material Design principles
- Smooth scrolling and animations
- Responsive layouts

### Navigation
Bottom navigation bar with 5 sections:
- 🏠 Home
- 🔍 Explore
- 💬 Chat
- 🔔 Notifications (with badge)
- 👤 Profile

## 🚀 Usage

### Integration

The Cloud module is already integrated into the main app. To navigate to it:

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => const CloudModule(),
  ),
);
```

Or simply tap the **Cloud** service card from the home page.

### Running the App

```bash
flutter pub get
flutter run
```

## 🔧 Customization

### Adding New Posts

Edit `_samplePosts` in [cloud_home_page.dart](lib/cloud/pages/cloud_home_page.dart):

```dart
{
  'company': 'Company Name',
  'location': 'Location',
  'image': 'https://example.com/image.jpg',
  'likes': '100',
  'caption': 'Your caption here',
  'comment': 'View all X comments',
}
```

### Modifying Companies in Stories

Edit the `companies` list in [story_list.dart](lib/cloud/components/story_list.dart):

```dart
{'name': 'Company Name', 'logo': 'assets/logo.png'}
```

### Styling

All colors and styles can be customized in individual component files. Main color scheme is defined consistently across components using:
- `Colors.blue` for primary actions
- `Colors.grey.shade` for secondary elements
- `Colors.white` for backgrounds

## 📱 Screenshots Reference

The UI matches the provided design with:
- Instagram-style feed layout
- LinkedIn-inspired profile page
- Modern bottom navigation
- Material Design principles

## 🛠️ Future Enhancements

- [ ] Real backend integration
- [ ] Image upload functionality
- [ ] Comment threads
- [ ] Direct messaging (Chat page)
- [ ] Push notifications
- [ ] User authentication
- [ ] Video post support
- [ ] Stories feature
- [ ] Search functionality

## 📝 Notes

- All images use placeholders currently (picsum.photos)
- Sample data is hardcoded for demonstration
- Profile shows "Archana Kannan" as default user
- Notification badge shows "2" unread notifications

## 🤝 Contributing

When adding new features:
1. Follow the existing component structure
2. Maintain consistent styling
3. Keep components reusable
4. Update this README

---

**Module**: Cloud  
**Platform**: Flutter  
**Style**: Material Design  
**Theme**: Social Networking
