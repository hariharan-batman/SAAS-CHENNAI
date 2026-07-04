# Magazine Module

Magazine is a digital reading platform where users can discover magazines, read stories, explore categories, and interact with experts or authors. It works like a magazine library + knowledge platform.

## Features

### 1. Home Page (`magazine_home_page.dart`)
- **Header**: 
  - Logo: SysInd Magazine+
  - Search bar: Search magazine
  - Search button
- **Left Sidebar Navigation**:
  - Top Books
  - Categories
  - Stories
  - News
  - Business
  - Discuss with Expert
  - NFT Support
  - Uploads
- **Main Content Area**:
  - **For You Section**: Personalized magazine recommendations with horizontal scroll
  - **Top Books Section**: Popular magazines and newspapers (The Hindu, State Times, Economic Times)
  - **Stories Section**: Short article collections (Teen Stories, Business Stories, Knowledge Stories)
- **Right Panel**: Subscription options (Free/Premium)

### 2. Expert / Author Page (`magazine_expert_page.dart`)
- **Grid of Author Cards** showing experts and influencers
- **Each Card Contains**:
  - Author photo
  - Name
  - Title/Description
  - Short biography
  - Contact button
- **Example authors**: Jayadev, Virsena, Kalhana
- **Contact Button**: Ask questions, start discussion, request consultation

### 3. Categories Page (`magazine_categories_page.dart`)
- Browse magazines by topic
- **Categories**: News, Business, Technology, Entertainment, Sports, Lifestyle, Travel
- Each category shows:
  - Magazine covers
  - Article previews
  - Category description

### 4. Magazine Reader Page (`magazine_reader_page.dart`)
- **Top Section**:
  - Magazine cover
  - Title
  - Author
  - Publish date
- **Reading Area**:
  - Article content
  - Images
  - Page navigation
- **Features**: Bookmark, Share, Like

### 5. Stories Page (`magazine_stories_page.dart`)
- Short-form magazine stories
- **Card Layout** with:
  - Story image
  - Title
  - Short description
  - Read button
- **Examples**: 108 Stories, Ancient Stories, Teen Age Stories

### 6. Upload Page (`magazine_upload_page.dart`)
- **Upload Form Fields**:
  - Magazine Title
  - Category
  - Author Name
  - Description
  - Upload PDF
  - Upload Cover Image
- **Buttons**: Upload, Save Draft

### 7. NFT Support Page (`magazine_nft_page.dart`) - Optional
- Digital ownership of magazine content
- **Actions**:
  - Mint article as NFT
  - View owned NFTs
  - Buy premium magazine NFTs

## Navigation Flow

```
Home
 ↓
Browse Categories
 ↓
Open Magazine
 ↓
Read Story
 ↓
Discuss with Expert
```

## UI Style
- **Colors**: Primary Blue, White Background, Light gray cards
- **Layout**: Card based, Grid layout, Large cover images
- **Navigation**: Left sidebar + main content layout

## Key Features
- Search magazines
- Explore categories
- Expert discussion
- Story reading
- Magazine uploads
- Premium subscription
