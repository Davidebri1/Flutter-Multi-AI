# AI Collider - Quick Reference Card

## 🎯 Core Screens (7)

| Screen | File | Purpose | Key Features |
|--------|------|---------|--------------|
| **Main Grid** | `grid_view.dart` | Central hub | Columns, tabs, models, cards, message input |
| **Card Detail** | `card_detail_view.dart` | Model interaction | Full chat, message history, options |
| **Settings** | `settings_screen.dart` | Preferences | Theme gallery, API config, account |
| **Upgrade** | `upgrade_page.dart` | Pricing | 3 tiers, features, enterprise form |
| **History** | `history_screen.dart` | Conversations | Date-organized, searchable, filterable |
| **Memory** | `memory_manager_screen.dart` | Context mgmt | Add/edit/delete memories, multi-select |
| **Files** | `file_manager_screen.dart` | Document mgmt | Upload/download, organize by model |

---

## 🎨 Theme System (20 Total)

### Scene Images (16)
```
🏙️ Urban: alley3, alley4, blade, transit
🏠 Architecture: cabin, deck, dunehall, observatory  
🌳 Nature: garden, ocean, rainfall, sanctuary
🌌 Sci-Fi: neoncity, starbridge, twilight, twinsuns
```

### Premium Themes (4)
```
🌌 Cosmic Midnight  |  🤖 Titanium
🖤 Obsidian  |  🤍 Pearl
```

---

## 🎮 Model Tiers & Colors

| Tier | Color | Limit | Models |
|------|-------|-------|--------|
| **Free** | 🟢 Green | Lowest | Llama 2, Mixtral |
| **Pro** | 🟣 Purple | Medium | ChatGPT, Claude, Gemini, Grok |
| **Elite** | 🔴 Red | Unlimited | Perplexity + OpenRouter premium |

---

## 🗂️ Provider Structure

```
ThemeProvider
├─ currentTheme → All screens subscribe
├─ setTheme(id) → Instant app-wide update
└─ 20 available themes

GridProvider
├─ columnCount (1/2/3)
├─ currentTab (General/Image/Video/Music/Coding)
└─ Preserves state per tab

ModelProvider
├─ allModels list
├─ selectedModels per tab
└─ toggleModel(id) → Toggle selection

ConversationProvider
├─ conversations[modelId]
├─ addMessage(modelId, msg)
└─ clearConversation(modelId)
```

---

## 🧩 Component Structure

### BackgroundWidget
```
├─ Displays theme background
├─ BoxFit.contain (full image visible)
├─ Centered alignment
└─ Transparent overlay ready
```

### GlassmorphicContainer
```
├─ Semi-transparent background (0.05 opacity)
├─ Subtle white border (0.1 opacity)
├─ Rounded corners
└─ Elegant glass effect
```

### ModelCardButton
```
├─ Color-coded by tier
├─ Shows selection indicator
├─ 2px border changes on select
└─ Clickable toggle
```

### StyledButton
```
├─ Icon + label
├─ Glassmorphic styling
├─ Touch feedback
└─ Reusable everywhere
```

---

## 📱 Navigation Flow

```
Main Grid
│
├─ Click Card ──→ Card Detail View
├─ Settings ──→ Settings Screen
│              └─ Click theme ──→ Back to main (theme applied)
├─ History ──→ History Screen
├─ Memory ──→ Memory Manager
├─ Files ──→ File Manager
├─ New Chat ──→ Clear conversations
├─ Locked Model ──→ Upgrade Page
└─ Tab Switch ──→ Same screen, different models
```

---

## 🎨 Color Palette

```
Background:  #1a1a1a (main), #0d0d0d (darker)
Text Primary: #FFFFFF (white)
Text 50%: White.withOpacity(0.5)
Text 40%: White.withOpacity(0.4)
Border: White.withOpacity(0.1-0.2)
Glass: White.withOpacity(0.05-0.15)

Free Tier:   #10B981 (Green)
Pro Tier:    #8B5CF6 (Purple)
Elite Tier:  #DC2626 (Red)
```

---

## 📐 Spacing System

```
8px   → Icon spacing, small gaps
12px  → Medium padding, gaps between elements
16px  → Large padding, screen margins
24px  → Section separation
32px  → Major section breaks
```

---

## 🔤 Typography

```
Headings (16-18pt)  → Bold, white
Body (12-13pt)      → Regular, white
Labels (11-12pt)    → Medium weight
Timestamps (10-11pt) → Light, 0.4 opacity
```

---

## 📊 Grid Layouts

```
3 Columns (3x3)      2 Columns (2x2)      1 Column
┌──┬──┬──┐          ┌────┬────┐         ┌──────┐
├──┼──┼──┤          ├────┼────┤         ├──────┤
├──┼──┼──┤          ├────┼────┤         ├──────┤
└──┴──┴──┘          └────┴────┘         ├──────┤
9 cards max         4 cards max         Single stack
All visible         All visible          Scrollable
```

---

## 🔌 API Configuration

```
Groq API
├─ Key 1: kgsk_pMUYdUxJOBYnLPR5gtx1WGdyb3FYBBGkdmBofvWrB5cde97zWyWS
├─ Key 2: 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
└─ Base URL: https://api.groq.com/openai/v1

OpenRouter API
├─ Base URL: https://openrouter.ai/api/v1
└─ Config in services/api_config.dart
```

---

## 🚀 Getting Started Commands

```bash
# Navigate to project
cd multi_ai_flutter

# Get dependencies
flutter pub get

# Run app
flutter run

# Run on specific device
flutter run -d chrome              # Web
flutter run -d emulator-5554       # Android emulator
flutter devices                    # List devices

# Build for release
flutter build apk                  # Android
flutter build ios                  # iOS
flutter build web                  # Web
```

---

## ✅ Functionality Matrix

| Feature | Main | Detail | Settings | Upgrade | History | Memory | Files |
|---------|------|--------|----------|---------|---------|--------|-------|
| Theme Switch | - | ✅ | ✅ | - | - | - | - |
| Model Select | ✅ | ✅ | - | - | - | - | - |
| Messaging | ✅ | ✅ | - | - | - | - | - |
| History | - | ✅ | - | - | ✅ | - | - |
| Memory | - | ✅ | - | - | - | ✅ | - |
| Files | - | ✅ | - | - | - | - | ✅ |
| Categories | ✅ | - | - | - | - | - | - |
| Search | - | - | - | - | ✅ | ✅ | ✅ |
| Enterprise | - | - | - | ✅ | - | - | - |

---

## 🎯 Requirements Coverage

| Requirement | Status | File |
|-------------|--------|------|
| Column Customization | ✅ | grid_view.dart |
| Category Tabs | ✅ | grid_view.dart |
| Model Selector | ✅ | grid_view.dart |
| Model Cards | ✅ | grid_view.dart |
| Card Expansion | ✅ | card_detail_view.dart |
| Theme Switcher | ✅ | settings_screen.dart |
| 16 Scene Images | ✅ | assets/scenes/ |
| 4 Premium Themes | ✅ | theme_model.dart |
| Upgrade Page | ✅ | upgrade_page.dart |
| History Manager | ✅ | history_screen.dart |
| Memory Manager | ✅ | memory_manager_screen.dart |
| File Manager | ✅ | file_manager_screen.dart |
| Glassmorphism | ✅ | common_widgets.dart |
| Color Coding | ✅ | app_providers.dart |
| BoxFit.contain | ✅ | common_widgets.dart |

---

## 📋 File Quick Reference

**Main Entry**
- `main.dart` - App initialization, Provider setup

**State Management**
- `app_providers.dart` - 4 providers (Theme, Grid, Model, Conversation)

**UI Components**
- `common_widgets.dart` - 4 reusable widgets

**Screens**
- `grid_view.dart` - Main interface
- `card_detail_view.dart` - Model detail
- `settings_screen.dart` - Settings & theme
- `upgrade_page.dart` - Pricing
- `history_screen.dart` - Conversation history
- `memory_manager_screen.dart` - Memory management
- `file_manager_screen.dart` - File management

**Data & Config**
- `theme_model.dart` - 20 theme definitions
- `api_config.dart` - API keys & endpoints

---

## 🎓 Key Concepts

**Provider Pattern**: Reactive state management
**Glassmorphism**: Transparent, modern UI style
**BoxFit.contain**: Image fitting preserving aspect ratio
**Tab State**: Independent data per category
**Color Coding**: Visual tier differentiation
**Responsive Design**: Adapts to 1/2/3 columns

---

## ⚡ Performance Tips

✅ Provider listeners only on needed widgets
✅ Image caching automatic
✅ Message pagination ready
✅ API response structure prepared
✅ Smooth animations throughout
✅ Efficient state updates

---

## 🔐 Security Notes

⚠️ API keys currently in app (development only)
→ Move to environment variables before production
→ Use secure key management system
→ Never commit sensitive data

---

## 📞 Documentation Index

| Doc | Purpose |
|-----|---------|
| PROJECT_SUMMARY.md | Overview & getting started |
| QUICK_START.md | Step-by-step guide |
| IMPLEMENTATION_COMPLETE.md | What was built |
| FLUTTER_IMPLEMENTATION.md | Technical details |
| UI_UX_SPECIFICATION.md | Design specs |
| REQUIREMENTS_FULFILLMENT.md | Requirement checklist |

---

**Ready to launch?** 🚀 Run `flutter pub get && flutter run`
