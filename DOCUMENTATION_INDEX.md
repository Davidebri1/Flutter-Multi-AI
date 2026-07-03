# AI Collider - Complete Documentation Index

**⚠️ CRITICAL**: This document is your map. Bookmark it. These documents will never be lost again.

---

## 🔴 REQUIREMENTS (READ FIRST)

**Before any development, read these in order:**

1. **MASTER_IMPLEMENTATION_BLUEPRINT.md** ← START HERE
   - Official specification (the "ultimate truth")
   - What the app must look like and how it works
   - 6 major sections: Grid View, Cards, Card Detail, Theme, Consensus, Upgrade

2. **INFORMAL_REQUIREMENTS.md**
   - User requirements and acceptance criteria
   - Implementation checklist
   - Quality standards and benchmarking guidelines

3. **PROJECT_BRIEF.md**
   - Project vision and scope
   - Tech stack and architecture
   - Phase breakdown and current status
   - Definition of done criteria

---

## 📱 PHASE 1: UI FOUNDATION (✅ COMPLETE)

**Status**: All screens implemented and working

### Reference Docs
- `IMPLEMENTATION_COMPLETE.md` - What was built
- `FLUTTER_IMPLEMENTATION.md` - Technical details
- `UI_UX_SPECIFICATION.md` - Visual specifications
- `REQUIREMENTS_FULFILLMENT.md` - Requirement checklist

### Quick Reference
- `QUICK_START.md` - Getting started
- `QUICK_REFERENCE.md` - Handy reference card

---

## 🔧 PHASE 2: API INTEGRATION (IN PROGRESS)

**Status**: Sprint planning complete, ready to start

### Sprint Planning
- `docs/sprint-2/plan.md` - Detailed sprint plan
  - 5 user stories
  - Task breakdown
  - Risk assessment
  - Definition of done

- `docs/sprint-2/progress.md` - Daily standup log
  - Story-by-story progress
  - Daily updates
  - Blocker tracking
  - Decision log

### What We're Building
1. **Groq API client** - Connect to Groq for General models
2. **OpenRouter API client** - Fallback for specialized models
3. **Message streaming** - Real-time response display
4. **Error handling** - Graceful failure recovery
5. **Local persistence** - SQLite message storage

---

## 🎯 HOW TO USE THIS PROJECT

### For Starting a Work Session
1. Open `MASTER_IMPLEMENTATION_BLUEPRINT.md`
2. Skim the section relevant to your task
3. Open `docs/sprint-2/plan.md` for current tasks
4. Check `docs/sprint-2/progress.md` for blockers
5. Start coding

### For Making Design Decisions
1. Check `MASTER_IMPLEMENTATION_BLUEPRINT.md` section 1-6
2. Verify against `INFORMAL_REQUIREMENTS.md` checklist
3. Benchmark against competitors if unsure
4. Document decision in `docs/sprint-2/progress.md`

### For Code Review
1. Verify against `UI_UX_SPECIFICATION.md` for UI
2. Check `REQUIREMENTS_FULFILLMENT.md` for completeness
3. Ensure visual quality matches `INFORMAL_REQUIREMENTS.md` standards

### For Questions
1. Check `MASTER_IMPLEMENTATION_BLUEPRINT.md` - answers there 99% of the time
2. Check `INFORMAL_REQUIREMENTS.md` - details and acceptance criteria
3. Check `docs/sprint-2/progress.md` - previous decisions made

---

## 📚 DOCUMENT PURPOSES

| Document | Purpose | Read When |
|----------|---------|-----------|
| MASTER_IMPLEMENTATION_BLUEPRINT.md | Official spec | Before any dev, design decisions |
| INFORMAL_REQUIREMENTS.md | User requirements | Planning features, writing tests |
| PROJECT_BRIEF.md | Project status | Starting sprint, reporting progress |
| FLUTTER_IMPLEMENTATION.md | Technical architecture | Understanding code structure |
| UI_UX_SPECIFICATION.md | Design specs | Building UI, visual polish |
| REQUIREMENTS_FULFILLMENT.md | Requirement tracking | Verification, acceptance |
| QUICK_START.md | Getting started | First time running app |
| QUICK_REFERENCE.md | Quick lookup | Quick facts, shortcuts |
| docs/sprint-2/plan.md | Sprint tasks | Starting sprint, daily work |
| docs/sprint-2/progress.md | Daily tracking | Daily standups, blocker updates |

---

## 🏗️ PROJECT STRUCTURE

```
multi_ai_flutter/
├── 📌 MASTER_IMPLEMENTATION_BLUEPRINT.md   ← SPECIFICATION
├── 📌 INFORMAL_REQUIREMENTS.md              ← REQUIREMENTS
├── 📌 PROJECT_BRIEF.md                      ← PROJECT STATUS
│
├── lib/                                      ← SOURCE CODE (Phase 1 ✅)
│   ├── main.dart
│   ├── models/
│   ├── providers/
│   ├── screens/
│   ├── widgets/
│   └── services/
│
├── assets/scenes/                            ← 16 BACKGROUND IMAGES
│   ├── alley3.jpg
│   ├── ... (14 more)
│   └── twinsuns.jpg
│
├── docs/sprint-2/                            ← CURRENT SPRINT
│   ├── plan.md
│   └── progress.md
│
├── pubspec.yaml                              ← DEPENDENCIES
│
└── README.md
```

---

## 🚀 SPRINT 2 QUICK START

### Day 1: Setup
```bash
cd multi_ai_flutter
git pull origin develop
git checkout -b feature/phase-2-api
```

### Day 1-2: Planning Review
1. Read `MASTER_IMPLEMENTATION_BLUEPRINT.md` (sections 3 & 4)
2. Read `docs/sprint-2/plan.md`
3. Read `docs/sprint-2/progress.md`

### Day 2-14: Development
1. Pick user story from `docs/sprint-2/plan.md`
2. Create subtask commits
3. Update `docs/sprint-2/progress.md` daily
4. Reference design specs in `UI_UX_SPECIFICATION.md`
5. Verify against `REQUIREMENTS_FULFILLMENT.md`

### Day 14: Sprint End
1. Write `docs/sprint-2/done.md`
2. Create PR with all changes
3. Update `PROJECT_BRIEF.md` sections 7-8

---

## 🎨 KEY DESIGN PRINCIPLES

**From MASTER_IMPLEMENTATION_BLUEPRINT.md**:
- Elegance: Every detail matters
- Glassmorphism: Transparent, layered UI
- Dark theme with vibrant accents
- Images fully visible (BoxFit.contain)
- Color-coded tiers (Green/Purple/Red)
- Smooth animations, responsive layouts

**From INFORMAL_REQUIREMENTS.md**:
- No blurriness anywhere
- Premium quality (AAA standard)
- Every button/word thought through
- Benchmark against competitors
- Form-function connection drives design

---

## 🔒 CRITICAL REQUIREMENTS TO NEVER FORGET

1. **Theme Images**: Must display completely, no cropping, no pinning
2. **Grid Layout**: 1/2/3 column customization working perfectly
3. **Tab State**: Each category tab maintains independent conversation state
4. **Model Tiers**: Free/Pro/Elite color-coded and organized left-to-right
5. **Glassmorphism**: Heavy transparency throughout, images shine through
6. **Message Flow**: Send → API → Stream → Display → Persist
7. **Error Handling**: Graceful degradation, retry available
8. **Visual Quality**: No generic graphics, every element thoughtfully designed

---

## 📞 IF YOU GET STUCK

### "Which models go in which tier?"
→ See INFORMAL_REQUIREMENTS.md section 1

### "How should the consensus drawer work?"
→ See MASTER_IMPLEMENTATION_BLUEPRINT.md section 5

### "What are the usage limits?"
→ See INFORMAL_REQUIREMENTS.md section 6

### "What's the current sprint task?"
→ See docs/sprint-2/plan.md

### "What blockers are there?"
→ See docs/sprint-2/progress.md

### "What design benchmarks should I follow?"
→ See INFORMAL_REQUIREMENTS.md section 11

---

## ✅ CHECKLIST FOR THIS SESSION

- [ ] Read MASTER_IMPLEMENTATION_BLUEPRINT.md
- [ ] Read INFORMAL_REQUIREMENTS.md
- [ ] Read docs/sprint-2/plan.md
- [ ] Check docs/sprint-2/progress.md for blockers
- [ ] Pull latest from develop
- [ ] Create feature branch: `git checkout -b feature/phase-2-api`
- [ ] Start first user story
- [ ] Update progress.md with daily standup
- [ ] Commit with proper format: `type: description (Fixes #N)`

---

## 📋 DOCUMENT VERSIONS

| Document | Version | Last Updated | Status |
|----------|---------|--------------|--------|
| MASTER_IMPLEMENTATION_BLUEPRINT.md | 1.0 | 2026-06-14 | LOCKED ✅ |
| INFORMAL_REQUIREMENTS.md | 1.0 | 2026-06-14 | LOCKED ✅ |
| PROJECT_BRIEF.md | 1.0 | 2026-06-14 | LIVING 📝 |
| docs/sprint-2/plan.md | 1.0 | 2026-06-14 | FROZEN ✅ |
| docs/sprint-2/progress.md | 1.0 | 2026-06-14 | DAILY 📊 |

**LOCKED** = Never change (specifications)
**LIVING** = Update as needed (status documents)
**FROZEN** = Don't change mid-sprint (plans)
**DAILY** = Update every standup (progress)

---

## 🎓 REFERENCE LINKS

**Spec Details**:
- Grid View: MASTER_IMPLEMENTATION_BLUEPRINT.md § 1
- Model Cards: MASTER_IMPLEMENTATION_BLUEPRINT.md § 2
- Card Detail: MASTER_IMPLEMENTATION_BLUEPRINT.md § 3
- Themes: MASTER_IMPLEMENTATION_BLUEPRINT.md § 4
- Consensus: MASTER_IMPLEMENTATION_BLUEPRINT.md § 5
- Upgrade: MASTER_IMPLEMENTATION_BLUEPRINT.md § 6

**Requirements**:
- Grid Customization: INFORMAL_REQUIREMENTS.md § 1
- Theme System: INFORMAL_REQUIREMENTS.md § 2
- Card Detail: INFORMAL_REQUIREMENTS.md § 3
- Consensus Drawer: INFORMAL_REQUIREMENTS.md § 4
- API & Backend: INFORMAL_REQUIREMENTS.md § 10

**Current Work**:
- Sprint Plan: docs/sprint-2/plan.md
- Daily Progress: docs/sprint-2/progress.md
- User Stories: docs/sprint-2/plan.md "User Stories" section

---

## 🔄 WORKFLOW REMINDER

**Always**:
1. Read the spec first (MASTER_IMPLEMENTATION_BLUEPRINT.md)
2. Check requirements (INFORMAL_REQUIREMENTS.md)
3. Review sprint plan (docs/sprint-2/plan.md)
4. Check for blockers (docs/sprint-2/progress.md)
5. Code
6. Test against spec
7. Commit with proper format
8. Update progress.md

**Never**:
- Skip the specification
- Skip testing against requirements
- Forget to update progress.md
- Lose the requirements documents
- Change the plan mid-sprint without approval
- Use generic/placeholder designs

---

**This is your guide. Refer to it constantly. Everything you need is here.**

Last updated: 2026-06-14T06:58:28Z
