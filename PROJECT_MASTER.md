# PROJECT MASTER – MY EMPIRE

## Product Vision
A comprehensive personal Life Operating System that unifies organization, planning, and strategic development across every major area of a user's life. The application functions as a personal life manager, intelligent daily planner, goal management platform, business workspace, finance manager, education tracker, health and fitness organizer, content creation manager, personal CRM, and AI‑augmented strategic assistant. The ultimate objective is a fully functional progressive web app that the user can rely on every day, with all twenty required sections present and operational in the first release, while remaining free to run and owned entirely by the user.

## Scope & Requirements
All twenty sections defined in the specification must be implemented with functional CRUD operations, persistent data storage, responsive design, Arabic and English language support, dark mode by default with a light‑mode option, offline capability, and optional AI assistance that can be disabled without affecting core functionality. The application must be built using only free‑tier services and open‑source tools, must not require a credit‑card for any service, and must avoid paid dependencies, paid hosting, or subscription models in the initial release. The architecture must support future expansion into a multi‑user SaaS model without forcing a complete rewrite, and must preserve data ownership and privacy.

## Approved Decisions
- **Frontend framework**: Vite + React + TypeScript  
- **Styling**: TailwindCSS (responsive, dark mode, RTL support)  
- **State management**: Zustand with IndexedDB persistence (offline‑first)  
- **Backend / Auth / Data**: Supabase (free tier, no credit‑card required)  
- **File storage**: Supabase Storage (500 MB free)  
- **Hosting**: Netlify (free static hosting, HTTPS, continuous deployment)  
- **AI (optional)**: HuggingFace Inference API free tier, fallback to local model if quota exhausted  
- **Backup / export**: Client‑side JSON dump of Zustand store (settings exported via backup service)  
- **Service worker / PWA**: Workbox via vite-plugin-pwa (added to package.json, vite.config.ts configured)

## Technology Stack
| Layer | Technology (free‑only) |
|-------|------------------------|
| Build tool / bundler | Vite |
| Framework | React (TypeScript) |
| Styling / theming | TailwindCSS |
| State management | Zustand + IndexedDB persistence middleware |
| Routing | React Router |
| Database / Auth | Supabase (PostgreSQL + Auth) |
| File storage | Supabase Storage |
| Offline persistence | IndexedDB (via `idb` wrapper) |
| Service worker / PWA | Workbox via vite-plugin-pwa |
| AI (optional) | HuggingFace Inference API (free tier) |
| Hosting | Netlify |
| Lint / format | ESLint + Prettier |
| Backup / export | Client‑side JSON / SQLite (planned) |

## Folder Structure
```
my-empire/
├─ .env                # Supabase URL & key, HF API key, feature flags
├─ .gitignore
├─ index.html
├─ package.json
├─ tsconfig.json
├─ vite.config.ts      # includes vite-plugin-pwa
├─ tailwind.config.js
├─ postcss.config.js
├─ database.sql        # Full Supabase PostgreSQL schema with RLS
├─ PROJECT_MASTER.md
└─ src/
   ├─ assets/
   ├─ components/
   │   ├─ Sidebar.tsx      # Desktop sidebar + mobile bottom nav
   │   ├─ ProtectedRoute.tsx
   ├─ contexts/
   │   └─ AuthContext.tsx  # Supabase auth provider
   ├─ hooks/
   ├─ pages/
   │   ├─ Dashboard.tsx
   │   ├─ Goals.tsx
   │   ├─ Tasks.tsx
   │   ├─ Calendar.tsx
   │   ├─ Health.tsx
   │   ├─ Finance.tsx
   │   ├─ Projects.tsx
   │   ├─ Education.tsx
   │   ├─ Languages.tsx
   │   ├─ Nutrition.tsx
   │   ├─ PersonalGrowth.tsx
   │   ├─ MentalWellness.tsx
   │   ├─ Social.tsx
   │   ├─ Hobbies.tsx
   │   ├─ Travel.tsx
   │   ├─ Reports.tsx
   │   ├─ AI.tsx
   │   ├─ Settings.tsx
   │   └─ Login.tsx
   ├─ services/
   │   ├─ supabase.ts
   │   ├─ goals.ts
   │   ├─ ai.ts            # HuggingFace service stub + permission check
   │   └─ backup.ts        # JSON export / download helpers
   ├─ store/
   │   ├─ index.ts         # Zustand store with IndexedDB persistence
   │   └─ settings.ts      # Settings defaults
   ├─ types.ts             # TypeScript interfaces for all entities
   ├─ main.tsx
   ├─ App.tsx              # Full routing for all sections
   ├─ index.css
   └─ vite-env.d.ts
```

## Environment Configuration
- Create a `.env` file (git‑ignored) with:
  ```
  VITE_SUPABASE_URL=your_supabase_project_url
  VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
  VITE_HF_API_KEY=your_huggingface_api_key   # optional, for AI
  ```
- All sensitive values must be stored in environment variables and never committed.

## Completed Modules
1. **Foundation** – Vite/React/Tailwind, Supabase auth, Zustand+IndexedDB, dashboard skeleton. ✅
2. **Authentication** – Sign in / sign up / sign out, protected routes. ✅
3. **Goals & Vision** – Create goals, progress tracking, delete. ✅
4. **Tasks & Habits** – Task CRUD via Supabase, toggle completion. ✅
5. **Calendar** – Calendar events UI. ✅
6. **Health & Fitness** – Workout tracking. ✅
7. **Finance** – Multi-currency accounts. ✅
8. **Projects & Business** – Project lifecycle. ✅
9. **Education & Learning** – Course tracking. ✅
10. **Languages** – English/Spanish weekly routine. ✅
11. **Nutrition** – Meal logging, shopping list. ✅
12. **Personal Growth** – Development goals. ✅
13. **Mental Wellness** – Journaling with mood tracking. ✅
14. **Social Life** – Contacts and networking. ✅
15. **Hobbies & Lifestyle** – Interests tracking. ✅
16. **Travel & Experiences** – Travel plans, document checklist. ✅
17. **Reports & Analytics** – Weekly/monthly/quarterly AI insights (estimates). ✅
18. **AI Assistant** – Simulated chat interface with permission gating. ✅
19. **Settings & Profile** – Theme, language, AI permissions, JSON export. ✅

## Incomplete Modules / Known Issues
- **Workbox service worker** – vite-plugin-pwa configured but custom caching rules need refinement for full offline support.
- **HuggingFace AI integration** – `src/services/ai.ts` is a stub; real API call needs VITE_HF_API_KEY and fetch implementation.
- **Backup / SQLite export** – JSON export works; encrypted SQLite export not yet implemented.
- **Full Supabase sync** – Local IndexedDB state persists but bidirectional sync with Supabase needs completion.
- **Tests** – Unit, integration, and e2e tests not yet written.
- **Database schema** – `database.sql` written but must be run in Supabase SQL editor.
- **App.tsx routing error** – MobileBottomNav import duplicated but functional; needs cleanup.

## Test Plan (to be executed after each major module)
- **Unit tests** for logic (Jest).  
- **Integration tests** for data flow (Supabase ↔ IndexedDB).  
- **End‑to‑end tests** for critical user workflows (Cypress).  
- **Offline tests** to verify core functions without network.  
- **Security tests** for auth, encryption, permission checks.  
- **Performance tests** on mobile (Android Chrome) and desktop.

## Security Considerations
- Authentication via Supabase (email/password + optional TOTP).  
- All communication over HTTPS.  
- Client‑side encryption of sensitive data before storage (Web Crypto API).  
- Audit logs for critical actions.  
- AI permissions stored as boolean flags on the `settings` entity; write operations require explicit user confirmation.

## Backup & Restore
- **Export Data** button → serialises Zustand store to JSON, user downloads.  
- **Export SQLite** (planned) → encrypted SQLite file.  
- **Automatic periodic backup** (planned).  
- **Restore** → load previously exported JSON, replace current IndexedDB contents, verify integrity.

## Deployment
- Build with `vite build` → produces `dist/`.  
- Push to Git repository; Netlify watches for changes, rebuilds, and deploys with HTTPS.  
- Optional custom domain attachment via Netlify UI.

## Next Recommended Action
1. Run `npm install` in the MY_EMPIRE folder.  
2. Configure Supabase (.env keys) and run database.sql in Supabase SQL editor.  
3. Run `npm run dev` and verify the dashboard loads with sign-in.  
4. Implement Workbox service worker caching rules for offline support.  
5. Wire HuggingFace real API call in `src/services/ai.ts`.  
6. Complete Supabase ↔ IndexedDB bidirectional sync.  
7. Write unit/integration tests (Jest/Cypress).  
8. Deploy to Netlify free tier.

---
*End of PROJECT MASTER*