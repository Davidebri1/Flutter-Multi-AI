# AI Collider - Informal Requirements Document

## Core Requirements

### 1. Grid View Customization & Model Selection

The grid view should be customizable by using a small button in the grid view (main view) that should be a small graphical icon that opens up a small tray of 3 options (representing 1, 2, 3 columns). Give users an option between 1, 2, and 3 columns of cards with horizontal scrolling:
- 3 columns = 3x3 layout (9 cards visible) - all cards fit in view, no scrolling needed
- 2 columns = 2x2 layout (4 cards)
- 1 column = single card stack

**Model Selector Tray**:
- One row, horizontal scrolling, no truncation/overlap
- Color-coded buttons for each model with abbreviated names
- Clear light toggle for on/off inside button
- Tabs: General, Image, Video, Music, Coding (completely independent)
- Each category can be clicked back and forth without losing conversations
- **Tier Organization (Left to Right)**:
  - Free (left) - base models without API cost
  - Pro ($19.99) - ChatGPT, Claude, Gemini, Grok for General; low-cost OpenRouter models for others
  - Elite ($49.99) - highest-tier/most expensive OpenRouter models per category

### 2. Theme Switcher (CRITICAL)

Implement theme switcher with provided background images (16 scene images) plus 4 premium themes:
- **Image-based themes**: Alley 3, Alley 4, Blade, Cabin, Deck, Dunehall, Garden, Neon City, Observatory, Ocean, Rainfall, Sanctuary, Starbridge, Transit, Twilight, Twin Suns
- **Premium themes**: Cosmic Midnight, Titanium, Obsidian, Pearl

**CRITICAL REQUIREMENT**: The image must be completely displayed and automatically fit to screen. **NO pinning. NO aggressive cropping.** Entire image must be visible. UI uses heavy glassmorphism so image shines through.

### 3. Grid View Features

Grid view should have:
- Premium message box (bottom) with: send button, markdown rendering, voice button, upload button, private mode toggle
- Style/type options: Research mode, Deep Research mode, Internet Search toggle (like Claude)
- New Conversation button (archives current convos of selected models, starts fresh with placeholder text)
- Projects/Workspaces
- Tasks (assignable to projects)
- Global Search (streaming results)
- Global Conversation History (by timestamp and model)
- Global Memory Manager:
  - Access local memories per model
  - Fully editable, multi-selectable
  - Interactions: move, add custom field (max 4 string fields), edit, delete
  - Auto-populate from conversation cues (description/model fields)
  - Sortable/filterable by any attribute
- Global File Manager:
  - Upload/view files
  - Group by model
  - Embedded search bar
- Settings (comprehensive, matching/exceeding competitors)
  - Theme switcher here
  - Account management

### 4. Model Cards

Cards should have:
- Model name (own line, stunning integration, not plain white)
- Description/strength in autoscroll ticker (one line, non-truncated)
- Current conversation preview (scrollable, focus on latest message start)
- Color-coded to match selector tray button (header text, shadow, tint, corner light)
- Placeholder text on new conversation
- Clickable to open Exploded View

### 5. Card Detail View (Exploded View)

When clicking card, expand to full screen with:
- Full message area with markdown rendering
- Premium message box (same features as global, color-coded user messages)
- New Conversation button (local, applies to current model only)
- Model-specific Projects
- Model-specific Tasks
- Model-specific Search
- Model-specific History (by timestamp)
- Local Memory Manager (model-specific memories)
- Local File Manager (all files for model, with search)
- Carries background image and translucency from main view

### 6. Tier System & Usage Limits

**Message Limits**:
- Free: Generous limits (10 messages/day) - enough for full app scope with General models
- Pro: 500 messages/day (multiply by 3 for estimated 3 models selected)
- Elite: Unlimited

**Model Access**:
- Free: Llama 2 70B, Mixtral 8x7B (General only)
- Pro: ChatGPT, Claude, Gemini, Grok, plus OpenRouter low-cost models
- Elite: Perplexity, premium OpenRouter models

Clicking locked model → routes to Upgrade Page

### 7. Upgrade Page

Standard SaaS layout:
- Free tier info
- Pro tier ($19.99/month)
- Elite tier ($49.99/month)
- Clear feature comparisons
- Enterprise section with "Contact Us" form
- Contact form should send confirmation email to user and copy to app owner

### 8. The Consensus Drawer

Visually sharp button (demure, elegant):
- Color: Orange, yellow, or gold
- Ambient "surging potential" animation
- NOT tethered to text bar (separate from message input)
- When clicked: computes agreement fraction across selected models
- Display: "9/12" in ultra-vibrant emerald green, top of spring-animated overlay
- Includes synthesized summary and "Dissenters & Deviations" section
- History: auto-archives into Consensus History tab with timestamp, editable name
- Click archived entry → shows prompt, consensus output, attachments

### 9. Message Interactions

Allow long-press options on messages (both card view and grid preview):
- Copy
- Retry
- Edit
- Delete
- Share
- Select
- Download as text file
- Other standard options (benchmark against competitors)

### 10. API & Backend

**Primary Service**: Groq API
- Key 1: `kgsk_pMUYdUxJOBYnLPR5gtx1WGdyb3FYBBGkdmBofvWrB5cde97zWyWS`
- Key 2: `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`

**Fallback Service**: OpenRouter (2 keys available)

### 11. General Requirements

1. **Optimize**: Streaming responses, markdown rendering, scrollable previews - benchmark against competitors
2. **Modernize**: Frictionless experience, no login screen (that's Phase 3)
3. **Follow specs**: URS + PRD exactly, benchmark visually/functionally against top competitors
4. **Visual Quality**: Every button, letter, word thought through. No generic graphics. Classy and superior (AAA quality)
5. **Convention**: Don't stray unless excellent reason. If ChatGPT has nice buttons, follow their pattern
6. **Fonts & Typography**: Not flat/plain. Match competitor elegance
7. **Form-Function**: Visual design drives intuition. Elegance is the core principle
8. **Validation**: Test every button, every visual. No shortcuts
9. **Gorgeous**: App must be better than competitors visually. No blurriness anywhere

---

## Implementation Checklist

- [ ] Column customization (1/2/3) working
- [ ] Category tabs (General, Image, Video, Music, Coding) independent
- [ ] Model selector with color-coded buttons
- [ ] Tier organization visible (Free/Pro/Elite left to right)
- [ ] Model cards with preview and color integration
- [ ] Card expand to full view
- [ ] Theme switcher with 16 images + 4 premium
- [ ] Images display completely (BoxFit.contain)
- [ ] Message box with all features
- [ ] New Chat clears conversations
- [ ] History manager working
- [ ] Memory manager with full CRUD
- [ ] File manager with upload/view
- [ ] Settings with theme switcher
- [ ] Upgrade page with 3 tiers
- [ ] Enterprise contact form
- [ ] Consensus drawer (structure ready)
- [ ] Long-press message options
- [ ] Groq/OpenRouter integration
- [ ] Error handling graceful
- [ ] All visual elements premium quality
- [ ] No blurriness anywhere
- [ ] App more beautiful than competitors

---

## Notes

- App is for users, not developers
- Full image must be visible in themes (no pinning/cropping)
- Each tab maintains independent state
- Conversations persist when switching tabs
- Visual consistency and elegance are non-negotiable
- All features must be accessible from grid and card views
