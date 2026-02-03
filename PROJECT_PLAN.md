# Statify - Project Plan

> iOS app that generates receipt-style summaries of Spotify listening data

---

## Project Details

| Field | Value |
|-------|-------|
| **App Name** | Statify |
| **Bundle Identifier** | `com.statifyapp.Statify` |
| **Organization Identifier** | `com.statifyapp` |
| **Platform** | iOS 15.0+ |
| **UI Framework** | SwiftUI |
| **Language** | Swift |
| **Architecture** | MVVM |

---

## App Overview

Statify authenticates users via Spotify OAuth, fetches their listening data through the Spotify Web API, and generates shareable receipt-style images/PDFs summarizing their music stats.

### Core Features
- Spotify OAuth authentication (PKCE flow)
- Fetch recently played tracks (max 50)
- Fetch top tracks (short/medium/long term)
- Fetch top artists (short/medium/long term)
- Generate receipt-style image
- Export as PDF
- Share functionality

---

## Technical Architecture

### Authentication
- **Method**: Direct OAuth 2.0 with PKCE (not using Spotify iOS SDK)
- **Required Scopes**:
  - `user-read-recently-played`
  - `user-top-read`
  - `user-read-email`
- **Token Storage**: Keychain (secure)
- **Callback URL Scheme**: `statify://spotify-callback`

### Spotify Web API Endpoints

| Endpoint | Purpose | Limit |
|----------|---------|-------|
| `GET /me/player/recently-played` | Last played tracks | Max 50 |
| `GET /me/top/tracks` | User's top tracks | 50 per time range |
| `GET /me/top/artists` | User's top artists | 50 per time range |
| `GET /me` | User profile info | - |

**Time Ranges for Top Items:**
- `short_term` (~4 weeks)
- `medium_term` (~6 months)
- `long_term` (all time)

### Image/PDF Generation
- **Image**: `UIGraphicsImageRenderer` (Core Graphics)
- **PDF**: `PDFKit`
- Receipt design: Header, track list, artist list, summary, footer

---

## Project Structure

```
Statify/
├── App/
│   ├── StatifyApp.swift
│   └── ContentView.swift
├── Models/
│   ├── SpotifyUser.swift
│   ├── Track.swift
│   ├── Artist.swift
│   └── ListeningData.swift
├── Services/
│   ├── SpotifyAuthService.swift
│   ├── SpotifyAPIService.swift
│   ├── KeychainService.swift
│   └── ReceiptGenerationService.swift
├── Views/
│   ├── Authentication/
│   │   └── LoginView.swift
│   ├── Dashboard/
│   │   └── DashboardView.swift
│   ├── Receipt/
│   │   ├── ReceiptPreviewView.swift
│   │   └── ReceiptTemplateView.swift
│   └── Components/
│       ├── TrackRowView.swift
│       └── ArtistCardView.swift
├── Utilities/
│   ├── Config.swift          (gitignored - contains Client ID)
│   ├── Constants.swift
│   ├── NetworkError.swift
│   └── ImageCache.swift
└── Resources/
    ├── Assets.xcassets
    └── Fonts/
```

---

## Development Phases

### Phase 0: Foundation & Setup
- [x] Choose app name: Statify
- [x] Decide bundle identifier: `com.statifyapp.Statify`
- [ ] Register Spotify app at developer.spotify.com/dashboard
- [ ] Create Xcode project
- [ ] Initialize Git repository
- [ ] Set up project folder structure
- [ ] Configure URL scheme in Info.plist

### Phase 1: Authentication
- [ ] Implement PKCE OAuth flow
- [ ] Create SpotifyAuthService
- [ ] Implement KeychainService for token storage
- [ ] Handle deep link callbacks
- [ ] Test login/logout flow

### Phase 2: API Integration
- [ ] Create SpotifyAPIService
- [ ] Implement data models (Track, Artist, etc.)
- [ ] Fetch recently played tracks
- [ ] Fetch top tracks (all time ranges)
- [ ] Fetch top artists (all time ranges)
- [ ] Implement token refresh logic
- [ ] Add error handling

### Phase 3: Data Processing
- [ ] Create ListeningData aggregation model
- [ ] Calculate derived metrics (top genres, etc.)
- [ ] Implement album art caching

### Phase 4: Receipt Generation
- [ ] Design receipt layout
- [ ] Implement image generation with Core Graphics
- [ ] Implement PDF generation with PDFKit
- [ ] Test with various data scenarios

### Phase 5: UI Development
- [ ] Build LoginView
- [ ] Build DashboardView
- [ ] Build ReceiptPreviewView
- [ ] Implement navigation flow
- [ ] Add loading states
- [ ] Add error handling UI

### Phase 6: Sharing & Export
- [ ] Implement share sheet
- [ ] Add save to Photos functionality
- [ ] Request photo library permissions

### Phase 7: Polish
- [ ] Error handling improvements
- [ ] Accessibility (VoiceOver, Dynamic Type)
- [ ] Dark mode support
- [ ] Performance optimization

### Phase 8: Testing
- [ ] Unit tests for services
- [ ] UI tests for critical flows
- [ ] Beta testing via TestFlight

### Phase 9: App Store Submission
- [ ] Create privacy policy
- [ ] Prepare App Store assets (screenshots, icon)
- [ ] Apply for Spotify Extended Quota Mode (if >25 users)
- [ ] Submit for App Store review

---

## Key Challenges & Solutions

### 1. Spotify Quota Limitation
**Problem**: New apps limited to 25 users in Development Mode
**Solution**: Apply for Extended Quota Mode early; plan for approval delay

### 2. OAuth Callback Handling
**Problem**: Deep links can be tricky to debug
**Solution**: Test on physical devices; handle edge cases (user cancels, app not installed)

### 3. Token Expiration
**Problem**: Access tokens expire after 1 hour
**Solution**: Implement automatic refresh; store expiration time; refresh proactively

### 4. Users with Limited Data
**Problem**: New Spotify users may have no listening history
**Solution**: Check data before generating; show friendly message; set minimum threshold

### 5. Image Generation Performance
**Problem**: Large image generation can freeze UI
**Solution**: Run on background thread; show progress indicator; pre-cache album art

---

## Spotify Developer Setup

1. Go to https://developer.spotify.com/dashboard
2. Create new app
3. Note the **Client ID**
4. Add redirect URI: `statify://spotify-callback`
5. Save Client ID in `Config.swift` (gitignored)

```swift
// Config.swift (DO NOT COMMIT)
enum Config {
    static let spotifyClientID = "your_client_id_here"
    static let redirectURI = "statify://spotify-callback"
}
```

---

## Resources

- [Spotify Web API Docs](https://developer.spotify.com/documentation/web-api)
- [Spotify Authorization Guide](https://developer.spotify.com/documentation/web-api/concepts/authorization)
- [Apple SwiftUI Tutorials](https://developer.apple.com/tutorials/swiftui)
- [UIGraphicsImageRenderer Docs](https://developer.apple.com/documentation/uikit/uigraphicsimagerenderer)

---

## Notes

- Do NOT use "Spotify" in app name (trademark issues)
- Tokens stored in Keychain, never UserDefaults
- No backend server needed - all client-side
- Receipt design should use monospace font for authentic look

---

*Plan created: January 2026*
