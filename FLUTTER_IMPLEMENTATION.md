# AI Collider - Flutter Implementation

A sophisticated multi-AI model interface for interacting with various AI services through a beautifully designed glassmorphic UI.

## Project Structure

```
lib/
├── main.dart                    # App entry point with MultiProvider setup
├── models/
│   └── theme_model.dart         # Theme definitions (16 image-based + 4 premium themes)
├── providers/
│   └── app_providers.dart       # Provider classes for state management
│       ├── ThemeProvider        # Theme switching logic
│       ├── GridProvider         # Grid column count & tab management
│       ├── ModelProvider        # AI model management & selection
│       └── ConversationProvider # Conversation history per model
├── screens/
│   ├── grid_view.dart           # Main grid interface with model cards
│   ├── card_detail_view.dart    # Expanded model interaction view
│   ├── settings_screen.dart     # Settings & theme switcher
│   ├── upgrade_page.dart        # Pricing & tier information
│   ├── history_screen.dart      # Conversation history management
│   ├── memory_manager_screen.dart # Memory/context management
│   └── file_manager_screen.dart  # File upload/management
├── widgets/
│   └── common_widgets.dart      # Reusable UI components
│       ├── BackgroundWidget     # Handles background image with BoxFit.contain
│       ├── GlassmorphicContainer # Glassmorphic UI element
│       ├── StyledButton          # Styled interactive button
│       └── ModelCardButton       # Model selection button
├── services/
│   └── api_config.dart          # Groq & OpenRouter API configuration
└── utils/                       # Utility functions (reserved for future use)

assets/
└── scenes/                      # 16 scene images for themes
    ├── alley3.jpg
    ├── alley4.jpg
    ├── blade.jpg
    ├── cabin.jpg
    ├── deck.jpg
    ├── dunehall.jpg
    ├── garden.jpg
    ├── neoncity.jpg
    ├── observatory.jpg
    ├── ocean.jpg
    ├── rainfall.jpg
    ├── sanctuary.jpg
    ├── starbridge.jpg
    ├── transit.jpg
    ├── twilight.jpg
    └── twinsuns.jpg
```

## Features Implemented

### Core Features
- ✅ **Multi-column grid layout** (1, 2, or 3 columns)
- ✅ **Category tabs** (General, Image, Video, Music, Coding)
- ✅ **Model selection with color-coded buttons**
- ✅ **Glassmorphic UI** for elegant transparency
- ✅ **Theme switcher** with 16 image-based + 4 premium themes
- ✅ **Conversation history** per model
- ✅ **Memory manager** for context management
- ✅ **File manager** for document/file management
- ✅ **Pricing & upgrade page** with tier information
- ✅ **Model cards** with conversation previews

### Screens
1. **Grid View** - Main interface with:
   - Column customization
   - Category tabs
   - Model selector tray
   - Card grid with conversation previews
   - Premium message box (placeholder)

2. **Card Detail View** - Full model interaction with:
   - Message area with markdown rendering (ready)
   - Message input with attachments
   - Model-specific options (Deep Research, Web Search)
   - Message history

3. **Settings Screen**:
   - Theme selection gallery
   - General preferences
   - API configuration
   - Account management link

4. **Upgrade Page**:
   - Free tier info
   - Pro tier ($19.99/month)
   - Elite tier ($49.99/month)
   - Enterprise contact form

5. **History Screen**:
   - Conversations grouped by date
   - Model-based filtering
   - Search functionality
   - Edit/delete options

6. **Memory Manager**:
   - View/edit saved memories
   - Multi-select operations
   - Add custom fields
   - Category organization

7. **File Manager**:
   - File upload & download
   - Search functionality
   - Model-based organization
   - File type indicators

## Theme System

### Image-Based Themes (16)
- Alley 3, Alley 4, Blade, Cabin
- Deck, Dunehall, Garden, Neon City
- Observatory, Ocean, Rainfall, Sanctuary
- Starbridge, Transit, Twilight, Twin Suns

### Premium Themes (4)
- Cosmic Midnight
- Titanium
- Obsidian
- Pearl

**Note**: All image backgrounds use `BoxFit.contain` to ensure the entire image is visible without cropping or pinning to corners.

## State Management

Using Provider pattern with ChangeNotifier:
- **ThemeProvider**: Manages current theme selection
- **GridProvider**: Controls column count and active tab
- **ModelProvider**: Manages model selection and availability
- **ConversationProvider**: Stores conversation history per model

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  provider: ^6.0.0
  google_fonts: ^6.0.0
  http: ^1.1.0
  markdown: ^7.0.0
  flutter_markdown: ^0.6.14
```

## AI Model Tiers

### General Tab
- **Free**: Llama 2 70B, Mixtral 8x7B
- **Pro**: ChatGPT, Claude, Gemini, Grok
- **Elite**: Perplexity

### Other Tabs (Image, Video, Music, Coding)
- **Free**: None (placeholder)
- **Pro**: OpenRouter low-cost models
- **Elite**: OpenRouter premium models

## API Integration

### Groq API
- Primary service for General models
- Handles message processing
- API Keys configured in `api_config.dart`

### OpenRouter API
- Fallback service
- Image, Video, Music, Coding models
- Multi-model support

## Color Coding System

Models are organized with visual differentiation:
- **Free models**: Green (0xFF10B981)
- **Pro models**: Purple (0xFF8B5CF6)
- **Elite models**: Red (0xFFDC2626)

Color integration in cards includes header text color, soft shadows, subtle tints, and corner selector lights.

## Running the App

```bash
# Get dependencies
flutter pub get

# Run on device/emulator
flutter run

# Build for release
flutter build apk      # Android
flutter build ios      # iOS
flutter build web      # Web
```

## UI/UX Philosophy

- **Glassmorphism**: Transparent, layered UI elements allowing background images to shine through
- **Elegance**: Form-function connection drives design decisions
- **No Generics**: Every element is thoughtfully designed, not templated
- **Accessibility**: Proper contrast, readable text, intuitive interactions
- **Performance**: Smooth animations, efficient rendering, streaming responses

## Future Enhancements

- [ ] API integration for actual AI responses
- [ ] Voice input/output functionality
- [ ] Real markdown rendering in messages
- [ ] Consensus drawer with agreement metrics
- [ ] Advanced memory auto-population
- [ ] File attachment processing
- [ ] Email notifications
- [ ] Deep Research mode implementation
- [ ] Canvas/Code execution sandbox
- [ ] Real-time collaboration features
- [ ] Advanced search with filters
- [ ] Conversation export/sharing
- [ ] Custom model fine-tuning

## Notes

- All images must fit screen size completely with `BoxFit.contain`
- Glassmorphic UI ensures images remain visible
- Model availability locked behind upgrade page
- Conversation state persists per tab
- All visual elements follow competitor benchmarking standards

## Version History

- **1.0.0** - Initial Flutter implementation with core features and UI

---

**Theme Requirement**: The entire background image must be visible, automatically fitting to screen size without pinning, cropping, or aggressive resizing. UI elements use heavy glassmorphism to maintain image visibility while providing interactive elements.
