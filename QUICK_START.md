# AI Collider - Quick Start Guide

## Getting Started

### Prerequisites
- Flutter SDK (3.11.1 or later)
- Dart SDK (included with Flutter)
- Android Studio / Xcode (for development)

### Installation

1. **Navigate to project directory**
```bash
cd c:\Users\cleme\OneDrive\Desktop\flutter\multi_ai_flutter
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
# On connected device/emulator
flutter run

# With specific device
flutter run -d <device_id>

# Web (if enabled)
flutter run -d chrome

# Release build
flutter build apk  # Android
flutter build ios  # iOS
```

## What You'll See

### 🏠 Main Grid View (First Screen)
- Dark theme with beautiful background image (3 columns default)
- Header with column selector (1/2/3) 
- Quick access buttons: New Chat, History, Memory, Files, Settings
- 5 category tabs: General, Image, Video, Music, Coding
- Model selector tray with color-coded buttons (Free=Green, Pro=Purple, Elite=Red)
- Grid of model cards showing conversation previews
- Message input box at bottom

### 🎨 Features to Try

**1. Change Theme**
- Click "Settings" button
- Scroll through theme gallery
- Click any theme to apply instantly
- See background image change with glassmorphic effect

**2. Select Models**
- Click on colored model buttons in the selector tray
- Watch indicator light appear when selected
- Cards appear in grid only when selected
- Different colors show tier (Free/Pro/Elite)

**3. Switch Categories**
- Click category tabs (General, Image, Video, Music, Coding)
- Models change per category
- Your selections persist when switching back

**4. Customize Grid**
- Click column icon (⊟) in header
- Select 1, 2, or 3 columns
- Grid updates instantly

**5. View Conversation**
- Click any model card to open Card Detail View
- See full conversation history
- Type messages (UI ready, backend pending)
- Try Deep Research and Web Search buttons

**6. Access Other Features**
- **History** - See all conversations organized by date
- **Memory** - View and manage AI memory items
- **Files** - Upload and manage files
- **New Chat** - Clear conversations and start fresh

### 🔐 Try Unlock Feature
- Some Pro/Elite models are locked (grayed out)
- Click a locked model → Routes to Upgrade Page
- See pricing tiers and enterprise contact form

### 🎯 What's Working

✅ **Theme Switching** - All 20 themes instantly switchable
✅ **Model Selection** - Full tier system with color coding
✅ **Grid Customization** - 1/2/3 column layouts
✅ **Category Tabs** - Independent state per tab
✅ **Navigation** - All screens accessible and functional
✅ **Glassmorphism** - Transparent UI with visible backgrounds
✅ **Image Display** - Full scene images visible with BoxFit.contain

### ⚠️ Not Yet Implemented

The following require backend API integration:
- Actual AI responses (need Groq/OpenRouter API)
- Message sending/receiving
- Real markdown rendering
- Voice input/output
- File upload processing
- Email notifications

## Customization

### Change Initial Theme
Edit `lib/providers/app_providers.dart`:
```dart
ThemeOption _currentTheme = availableThemes[X]; // Change X to theme index
```

### Add New Model
Edit `lib/providers/app_providers.dart` in `ModelProvider._models`:
```dart
AIModel(
  id: 'model-id',
  name: 'Model Name',
  description: 'Description',
  category: 'General', // or Image, Video, etc.
  tier: 'Pro', // Free, Pro, or Elite
  color: Color(0xFF...), // Color code
  isLocked: false,
),
```

### Add New Theme
Edit `lib/models/theme_model.dart` in `availableThemes` list:
```dart
ThemeOption(
  id: 'theme-id',
  name: 'Theme Name',
  imagePath: 'assets/scenes/image.jpg', // or null for solid color
  primaryColor: Color(0xFF...),
  accentColor: Color(0xFF...),
  backgroundColor: Color(0xFF...),
  isImageTheme: true, // false for solid color themes
),
```

## File Structure Quick Reference

```
lib/
├── main.dart                      # Start here - app entry
├── models/theme_model.dart        # 20 themes defined
├── providers/app_providers.dart   # State management
├── screens/
│   ├── grid_view.dart            # Main interface ✨
│   ├── card_detail_view.dart     # Model detail view
│   ├── settings_screen.dart      # Theme switcher
│   ├── upgrade_page.dart         # Pricing
│   ├── history_screen.dart       # Conversation history
│   ├── memory_manager_screen.dart # Memory management
│   └── file_manager_screen.dart  # File management
├── widgets/common_widgets.dart   # Reusable UI components
└── services/api_config.dart      # API keys & config
```

## API Integration Next Steps

### To Add Real AI Responses

1. **Update Conversation Provider** (in `app_providers.dart`):
```dart
void sendMessage(String modelId, String content) async {
  // Call Groq/OpenRouter API
  // Receive response
  // Add to conversation with addMessage()
}
```

2. **Create API Service** (in `services/`):
```dart
class AIService {
  Future<String> sendRequest(String modelId, String message) async {
    // Call API
    // Return response
  }
}
```

3. **Update Card Detail View** (in `screens/card_detail_view.dart`):
```dart
// Connect send button to AIService
onPressed: () {
  final service = AIService();
  final response = await service.sendRequest(model.id, message);
  // Display response
}
```

## Troubleshooting

**Background image not showing?**
- Check that theme is image-based (has imagePath)
- Verify image file exists in assets/scenes/
- Ensure BoxFit.contain in BackgroundWidget

**Model not appearing in grid?**
- Make sure model is selected (click button in tray)
- Check category matches model's category field
- Verify isLocked is false for free models

**Theme not switching?**
- Check ThemeProvider is notifying listeners
- Ensure Consumer<ThemeProvider> wraps affected widgets
- Verify theme ID matches exactly

**Button styles not showing?**
- Check GlassmorphicContainer opacity levels
- Verify colors have proper alpha channels
- Ensure Material widget wraps InkWell

## Performance Tips

1. **Image Caching** - Images automatically cached by Flutter
2. **Provider Efficiency** - Only listen to needed providers
3. **Message History** - Consider pagination for very long conversations
4. **Theme Assets** - All images preloaded, consider lazy loading if needed

## Build for Production

```bash
# Android
flutter build apk --release
flutter build aab  # For Play Store

# iOS  
flutter build ios --release

# Web
flutter build web --release
```

## Support & Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Provider Package](https://pub.dev/packages/provider)
- [Material Design](https://material.io/design)
- Project documentation in `IMPLEMENTATION_COMPLETE.md`

## Key Architecture Decisions

1. **Provider Pattern** - Chosen for simplicity and scalability
2. **Glassmorphism** - For elegant transparency and modern aesthetics
3. **BoxFit.contain** - Ensures full image visibility without cropping
4. **Color Coding** - Visual tier differentiation for quick recognition
5. **Independent Tabs** - Each category tab maintains its own state

---

**Ready to build?** Run `flutter pub get` then `flutter run` to see AI Collider in action!
