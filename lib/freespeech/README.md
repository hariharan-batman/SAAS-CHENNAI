# FreeSpeech Module

FreeSpeech is a complete video sharing and discovery platform integrated into the SysInd system.

## Features

### 1. Home Page (`freespeech_home_page.dart`)
- **Search Bar**: Search for videos, creators, or topics
- **For You Section**: Personalized video recommendations
- **Live Videos Section**: Currently streaming live videos
- **Video Cards**: Each card displays thumbnail, creator info, and view count
- **Bottom Navigation**: Navigate between Home, Explore, Music, Library, and Upload
- **AI Support Button**: Floating action button for AI assistance

### 2. Video Player Page (`video_player_page.dart`)
- Full-featured video player interface
- Video information (title, creator, views)
- User interactions:
  - Like/Unlike videos
  - Comment on videos
  - Share videos
  - Save to Watch Later
- Comments section with ability to add new comments
- Subscribe button for creators

### 3. Live Streaming Page (`live_streaming_page.dart`)
- Live video player with real-time streaming
- Live chat feature with message input
- Viewer count display
- Interactive controls (Like, Share, Chat toggle)
- Live badge indicator
- Chat can be shown/hidden

### 4. Library Page (`library_page.dart`)
- **History Tab**: Previously watched videos
- **Watch Later Tab**: Saved videos for later viewing
- **Liked Videos Tab**: All liked videos
- Video management options:
  - Share videos
  - Add to playlist
  - Download videos
  - Remove from library

### 5. Upload Page (`upload_page.dart`)
- Video file upload section
- Thumbnail image upload
- Video title input
- Video description input
- Category selection dropdown
- **Publish Button**: Upload video to platform
- **Save Draft Button**: Save without publishing
- Upload validation and progress indication

### 6. Profile Page (`profile_page.dart`)
- User profile information:
  - Profile picture
  - Username
  - Statistics (Videos, Followers, Following)
- **Uploaded Tab**: Grid view of user's uploaded videos
- **Saved Tab**: User's saved videos collection
- Edit profile functionality
- Settings menu:
  - Account Settings
  - Notifications
  - Privacy
  - Help & Support
  - Logout

## Navigation

Users can access FreeSpeech from the main SysInd home page by tapping the "Freespeech" service card.

The module uses bottom navigation to switch between:
- Home
- Explore
- Music
- Library (navigates to Library page)
- Upload (navigates to Upload page)

## Integration

The FreeSpeech module is integrated into the SysInd app through:
- Import in `lib/home_page.dart`
- Navigation from the services grid
- Consistent UI/UX with other SysInd modules

## Design

- Modern, clean interface matching the SysInd design system
- Color scheme: Blue (#0066FF) primary color
- Material Design components
- Smooth transitions and animations
- Responsive layouts

## Future Enhancements

Potential improvements:
- Video playback functionality with actual video player package
- Real backend integration for video storage
- User authentication and profiles
- Push notifications for new content
- Video recommendations algorithm
- Comments and likes persistence
- Search functionality implementation
- Playlist creation and management
- Video editing features
- Analytics dashboard for creators
