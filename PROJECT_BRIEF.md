# AI Collider - PROJECT BRIEF

**Last Updated**: 2026-06-14
**Project Status**: Phase 1 Complete (UI), Phase 2 Starting (API Integration)
**Team**: Nova (Frontend), Sage (Backend), Milo (Visual)

---

## 1. Project Vision

Build a sophisticated multi-AI model interface application that allows users to interact with multiple AI services simultaneously through a beautiful glassmorphic interface. The app features theme switching with 16 scene images, multi-column grid layout, category-based model organization, conversation management, and a tier-based pricing system.

---

## 2. Scope Definition

### In Scope
- ✅ Multi-column grid interface (1/2/3 columns)
- ✅ 5 category tabs with independent state
- ✅ Model selector with color-coded buttons
- ✅ Theme switcher (20 themes: 16 images + 4 premium)
- ✅ Conversation management
- ✅ Memory manager
- ✅ File manager
- ✅ Settings panel
- ✅ Pricing/upgrade page
- ⏳ **Groq API integration** (Phase 2)
- ⏳ **OpenRouter API integration** (Phase 2)
- ⏳ **Message streaming** (Phase 2)
- ⏳ **Voice features** (Phase 3)

### Out of Scope
- Video/audio recording (use browser APIs)
- Deep machine learning inference (use cloud APIs)
- Database server (local storage initially)
- User authentication (covered in Phase 3)

---

## 3. Tech Stack

**Frontend**: Flutter (Dart) with Provider state management
**Backend Services**: Groq API, OpenRouter API
**Database**: SQLite (local, Phase 3)
**Storage**: Device local storage (Phase 2)
**Testing**: Flutter testing framework

---

## 4. Architecture Overview

```
┌─────────────────────────────────────────┐
│         Flutter UI Layer                │
│  (Screens, Widgets, Theme System)       │
└──────────────┬──────────────────────────┘
               │
┌──────────────▼──────────────────────────┐
│      Provider State Management          │
│  (Theme, Grid, Model, Conversation)     │
└──────────────┬──────────────────────────┘
               │
┌──────────────▼──────────────────────────┐
│      Services Layer                      │
│  (API Client, Local Storage, Auth)      │
└──────────────┬──────────────────────────┘
               │
         ┌─────┴──────┐
         │            │
    ┌────▼──┐  ┌─────▼───┐
    │ Groq  │  │OpenRouter│
    │ API   │  │   API    │
    └───────┘  └──────────┘
```

---

## 5. Phase Breakdown

### Phase 1: UI Foundation ✅ COMPLETE
**Status**: Done
**Deliverables**:
- ✅ All 7 screens implemented
- ✅ Provider state management setup
- ✅ 20 themes with image assets
- ✅ Navigation between screens
- ✅ Glassmorphic UI components
- ✅ Model tier system

**Branch**: `feature/phase-1-ui`

---

### Phase 2: API Integration (CURRENT)
**Status**: Starting
**Sprint Duration**: 2 weeks
**Team Leads**: Sage (Backend), Nova (Frontend)

**Deliverables** (TBD in sprint plan):
- [ ] Groq API client implementation
- [ ] OpenRouter API client
- [ ] Message sending/receiving
- [ ] Response streaming
- [ ] Error handling & retry logic
- [ ] Message storage (local SQLite)
- [ ] Conversation persistence

**Branch**: `feature/phase-2-api`

---

### Phase 3: Advanced Features (Planned)
**Status**: Pending Phase 2 completion
**Estimated**: 2-3 weeks

**Features**:
- Voice input/output
- Deep Research mode
- Consensus drawer
- Memory auto-population
- User authentication
- Cloud backup
- Sharing & collaboration

---

## 6. Current Blockers / Open Questions

None. Phase 1 complete, proceeding to Phase 2.

---

## 7. Definition of Done (Phase 1) ✅

**Code Quality**:
- ✅ All Dart code follows best practices
- ✅ No linting errors
- ✅ Type-safe (no dynamic types)
- ✅ Comments on complex logic

**Functionality**:
- ✅ All 7 screens navigate correctly
- ✅ Theme switching works instantly
- ✅ State persists across screen switches
- ✅ All buttons functional

**Visual Design**:
- ✅ Glassmorphic design consistent
- ✅ Color-coding working correctly
- ✅ Images display with BoxFit.contain
- ✅ Responsive layouts at 1/2/3 columns

**Documentation**:
- ✅ 6 documentation files created
- ✅ Code comments present
- ✅ Architecture documented
- ✅ Quick start guide available

---

## 8. Acceptance Criteria (Phase 2 - TBD)

**User Stories to Implement**:

1. **Send Message to AI**
   - User types message in text box
   - Presses send button
   - Message appears in conversation
   - Response streams in from API
   - Message saved to local database

2. **Switch Between Models**
   - Each model maintains its own conversation
   - Switching models shows different conversation
   - History preserved when switching back

3. **Persist Conversations**
   - Conversations survive app restart
   - Stored in SQLite locally
   - Searchable by content

4. **Handle Errors**
   - API errors shown gracefully
   - Retry available for failed requests
   - Offline mode graceful degradation

---

## Implementation Notes

**For Nova (Frontend)**:
- Focus on: Message input UX, real-time message display, streaming UI updates
- Key files: `lib/screens/card_detail_view.dart`, `lib/widgets/common_widgets.dart`
- Challenge: Smooth streaming of markdown content

**For Sage (Backend)**:
- Focus on: API clients, error handling, database schema, message queuing
- Key files: `lib/services/api_config.dart`, new: `lib/services/groq_service.dart`, new: `lib/services/openrouter_service.dart`
- Challenge: Handling multiple concurrent API requests per tab

**For Milo (Visual)**:
- Focus on: Loading states, error states, message animations, typing indicators
- Key files: `lib/widgets/common_widgets.dart`
- Challenge: Smooth animations while respecting `prefers-reduced-motion`

---

## Key Decisions Made

1. **Provider Pattern**: Chosen for simplicity and scalability over Riverpod
2. **Local-First**: Store conversations locally with cloud sync later
3. **Glassmorphism**: Aesthetic choice that differentiates from competitors
4. **BoxFit.contain**: Ensures full image visibility without cropping
5. **Tab State Isolation**: Each tab maintains independent conversation state

---

## Git Workflow

**Main branch**: `main` (production)
**Dev branch**: `develop` (staging)
**Sprint branches**: `feature/phase-2-api`, `feature/phase-3-voice`, etc.

**Commit format**:
```
type: description (Fixes #issue-number)

- Bullet point of changes
- Another change
```

**Types**: `feat`, `fix`, `refactor`, `docs`, `test`, `chore`

---

## Success Metrics

- ✅ UI complete and responsive
- ⏳ Messages send/receive successfully
- ⏳ Conversations persist across sessions
- ⏳ <200ms latency for theme switching
- ⏳ <2s first message response time
- ⏳ 95%+ test coverage on services
- ⏳ Zero security issues in code audit

---

## Next Steps

1. **Nova**: Start Phase 2 planning
   - Review message input flow
   - Plan state updates for streaming
   - Identify UI components needing refactor

2. **Sage**: Prepare API integrations
   - Design error handling strategy
   - Set up database schema
   - Create API service skeletons

3. **Milo**: Prepare visual polish
   - Design loading states
   - Plan message animations
   - Create error state visuals

---

**Project Owner**: @cleme
**Last Updated**: 2026-06-14T06:58:28Z
**Next Review**: End of Phase 2 sprint

---

## 📌 CRITICAL REFERENCE DOCUMENTS

⚠️ **DO NOT LOSE THESE** - Preserved in project root:
1. **MASTER_IMPLEMENTATION_BLUEPRINT.md** - Official specification (the "ultimate truth")
2. **INFORMAL_REQUIREMENTS.md** - User requirements and acceptance criteria

**These documents are preserved in the repository. Always refer to them before making design decisions.**
