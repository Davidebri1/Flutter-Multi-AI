# AI Collider - Master Implementation Blueprint (Final Specification)

This specification acts as the ultimate truth for the AI Collider cross-platform application architecture. All design, logic, and functional components must strictly adhere to these parameters to ensure absolute elegance and market dominance.

## 1. The Main Grid View (Global Workspace)

The main grid view is the central hub, providing simultaneous access to multiple AI models with deep customization.

* **Dynamic Column Customization**: 
  * A small, sleek graphical icon in the main view opens a 3-option tray to toggle between **1, 2, or 3 columns**. 
  * 3 columns yield a 3x3 layout (9 cards visible). Horizontal scrolling is enabled but physical scrolling yields nothing if all cards fit.
  * 2 columns yield a 2x2 layout (4 cards). 1 column yields a single card stack.
* **The Model Selector Tray**:
  * Located in the UI, this is a single, horizontally scrolling row with no truncation and no overlap.
  * Models are represented by elegant color-coded buttons with abbreviated names. Toggling a button turns the model on/off (indicated by a clear light indicator inside the button).
  * **Category Tabs**: The tray is divided into independent tabs: `General`, `Image`, `Video`, `Music`, `Coding`. Switching tabs completely changes the grid to show models for that category. Conversations and selected cards persist independently per tab.
  * **Tier Organization (Left to Right)**: Inside each tab, model buttons are ordered by tier:
    * **Free**: Base models (if available for that category without API cost).
    * **Pro ($19.99)**: Premium models (e.g., ChatGPT, Claude, Gemini, Grok for General; low-cost OpenRouter API models for other categories).
    * **Elite ($49.99)**: The highest-tier/most expensive OpenRouter models per category.
  * *Clicking a locked model instantly routes the user to the Upgrade Page.*

### Main View UI & Features
* **Premium Message Box**: Located at the bottom. Features a premium send button, markdown rendering, voice input, upload button, and a private mode toggle. Includes style/type toggles (e.g., "Deep Research", "Internet Search" like Claude) representing the union of all top competitor options.
* **Global Navigation & Management**: Accessible via sleek, glassmorphic buttons from the grid view:
  * **New Conversation**: Archives the current conversation for all selected models and starts a new one with functional placeholder text.
  * **Projects & Tasks**: Global workspaces where tasks can be assigned.
  * **Global Search**: Search all conversations with real-time streaming results.
  * **Global History**: Broken down by timestamp and model (organized via tabs/columns).
  * **Global Memory Manager**: Access local memories per model. Fully editable, multi-selectable (move, add custom field [up to 4 string fields], edit, delete). Memories auto-populate from conversation cues (filling description/model fields).
  * **Global File Manager**: Upload/view all incoming/outgoing files grouped by model with a search bar.
  * **Comprehensive Settings & Account**: Industry-leading settings menu matching/exceeding competitors. Includes the **Theme Switcher**.

## 2. Model Cards (Grid View Previews)

Cards in the grid must balance high data density with breathtaking elegance.
* **Header & Identity**: 
  * A compact header area featuring the model title in a stunning, custom-branded font (not plain white). 
  * A tiny, non-truncated, one-line autoscrolling ticker box underneath the title displaying the model's description/strength.
* **Color Integration**: The color coding from the selector tray dictates the card's theme. Integrated intuitively (e.g., header text color, soft shadow, subtle tint to maintain glass transparency, or corner selector light).
* **Content Preview**: A scrollable text field focusing on the start of the latest message.
* **Interaction**: Clicking the card opens its Exploded (Card) View. Passive, ambient animations (looped video backgrounds or shimmering glass effects) make the cards feel alive without distracting the user.

## 3. Exploded Card View (Native Parity)

Tapping a card expands it to full screen. This view is a 1:1 functional recreation of the model's native application, carrying over the global background and translucency but color-coding user messages.
* **Full Feature Access**:
  * **OpenAI Suite**: Sandboxed Python execution, custom GPT profile lookups, memory hub.
  * **Anthropic Suite**: Interactive Canvas panel for real-time frontend code execution, artifact tracking.
  * **Gemini Suite**: Deep Research multi-step paths, live Workspace extensions (Docs/Drive/Gmail mock lookups).
  * **xAI Suite**: Live Twitter search index simulation, image pipelines.
  * **Extended**: Academic citation graphs, complex math invariant checking.
* **Local Controls**:
  * Local Premium Message Box (same features as global).
  * Local New Conversation (archives current, resets with placeholder).
  * Model-Specific Projects, Tasks, Search, History, Memory Manager, and File Manager.

## 4. Theme Switcher & Background Rules

* **Available Themes**: 5 attached user-provided images + 4 original premium themes (Cosmic Midnight, Titanium, Obsidian, Pearl) + a simple theme set.
* **Strict Display Rules**: The background image must be completely displayed, automatically fitting the exact screen size. **No pinning, no aggressive cropping.** The UI elements must utilize heavy glassmorphism to allow the background image to shine through vividly.

## 5. The Persistent Consensus Drawer

* **Trigger Location**: A visually sharp, demure button in a logical location.
* **Aesthetics**: Colored orange, yellow, or gold, featuring a subtle, ambient "surging potential" animation. Not tethered to the text bar.
* **Mechanics**: Computes the mathematical agreement fraction across selected models. Displays the metric (e.g., "9 / 12") in ultra-vibrant emerald green at the top of a spring-animated overlay. Includes a synthesized summary and "Dissenters & Deviations".
* **History Routing**: Upon closing, the overlay resets and the consensus result is automatically archived into a dedicated Consensus History tab. Users can click historical entries to view the prompt, consensus output, and attachments.

## 6. Upgrade & Enterprise Page

* **Standard SaaS Layout**: Clearly defines Free, Pro, and Elite limits and unlocked models.
* **Enterprise Contact**: Features a quick "Contact Us" form. Submitting triggers an automated workflow sending a confirmation email (with the original inquiry) to the user and a copy to the app owner.

---

> [!IMPORTANT]
> ### Execution Sign-off
> Every detail from the updated layout specs, model tray tiering, global/local managers, to the golden consensus drawer has been integrated.
> 
> **Are you ready to approve this blueprint?** Once approved, we will lock this specification and begin initializing the React Native / Expo codebase.
