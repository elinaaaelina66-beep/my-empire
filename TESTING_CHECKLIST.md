# MY EMPIRE Testing Checklist

## 1. Functional Testing — CRUD Operations

### Section 01: Dashboard
- [ ] Dashboard renders with all widgets (Today overview, top 3 priorities, schedule, tasks, goals, habits, projects, business performance, income/expenses, learning progress, language progress, health overview, appointments, reminders, weekly summary, motivational message)
- [ ] Widgets are addable, removable, rearrangeable
- [ ] Dashboard configuration persists (save layout, reload, check)
- [ ] Links to relevant sections work

### Section 02: AI Assistant
- [ ] AI chat interface shows
- [ ] AI role selector works (Personal Assistant, Life Strategist, etc.)
- [ ] Message sends and simulated response appears
- [ ] Permission check blocks AI access if not granted for the section
- [ ] AI availability indicator displays (connected / unavailable / quota exhausted)

### Section 03: Goals & Vision
- [ ] Goal creation (title, description, level, category) works
- [ ] Goal editing (progress %, status change) works
- [ ] Goal deletion works
- [ ] Progress percentage updates correctly
- [ ] Goal persists after refresh (IndexedDB)

### Section 04: Daily Planner
- [ ] Default schedule 08:00–23:00
- [ ] Time blocks can be added
- [ ] Tasks can be assigned to time blocks
- [ ] Three most important daily priorities are computed
- [ ] Rescheduling requires user approval (by design)

### Section 05: Tasks & Habits
- [ ] Task creation (title, priority, category, due date, goal link)
- [ ] Task toggle (pending ↔ completed) works
- [ ] Task deletion works
- [ ] Task persists after refresh
- [ ] Habit tracking (add daily habit, check off)
- [ ] Habit streak tracking (manual check)

### Section 06: Projects & Business
- [ ] Project creation (title, category, description)
- [ ] Project status changes (idea → research → planning → execution → launch → completed)
- [ ] Project budget/revenue/profit display
- [ ] Project kanban column update (simulate)

### Section 07: Finance
- [ ] Financial account creation (name, currency, balance)
- [ ] Transaction creation (amount, type, category, description)
- [ ] Account balance updates after transaction
- [ ] Budget creation (category, amount, period)

### Section 08: Career & Opportunities
- [ ] Opportunity entry (title, organization, category, country, deadline)
- [ ] Opportunity status transitions (saved → researching → submitted → etc.)
- [ ] Eligibility filters (Algeria acceptance)

### Section 09: Education & Learning
- [ ] Course creation (title, provider, progress)
- [ ] Progress update

### Section 10: Languages
- [ ] Language track configuration (language, target level)
- [ ] Weekly routine display (English Mon/Wed/Fri, Spanish Tue/Thu/Sat, Review Sunday)

### Section 11: Health & Fitness
- [ ] Workout creation (routine name, duration)
- [ ] Exercise logging (sets, reps, weight)

### Section 12: Nutrition
- [ ] Meal logging (name, calories)
- [ ] Shopping list display

### Section 13: Personal Growth
- [ ] Growth goal creation and toggle (completed)

### Section 14: Mental Wellness
- [ ] Journal entry save (text + mood)
- [ ] Mood selection works

### Section 15: Social Life
- [ ] Contact creation (name, role)

### Section 16: Hobbies & Lifestyle
- [ ] Hobby goal creation

### Section 17: Travel & Experiences
- [ ] Travel destination addition

### Section 18: Reports & Analytics
- [ ] Period switching (weekly/monthly/quarterly) updates metrics
- [ ] AI analysis text displays (estimates labeled)

### Section 19: Calendar
- [ ] Calendar event addition
- [ ] Event list display

### Section 20: Settings & Profile
- [ ] Theme selection (dark/light)
- [ ] Language selection (en/ar)
- [ ] AI permission toggles (Read/Write per section)
- [ ] Export Data button triggers download
- [ ] Sign out works

## 2. Persistence Testing
- [ ] Data survives page refresh (all sections)
- [ ] Data survives browser restart
- [ ] Data survives device restart (IndexedDB persistence verified)
- [ ] Export Data (JSON) downloads a file containing settings
- [ ] Export Database produces a file (database export placeholder)

## 3. Offline Testing
- [ ] App loads offline (after initial online visit)
- [ ] Local data creation works offline (e.g., add a goal)
- [ ] Local data editing works offline
- [ ] Offline state display (if implemented)
- [ ] Service worker registers (check Application tab → Service Workers)

## 4. Security Testing
- [ ] Authentication required for protected routes (redirect to /login)
- [ ] Email/password sign-in works
- [ ] Sign-up works
- [ ] Passwords are handled by Supabase (not stored plaintext)
- [ ] API keys not exposed in frontend code (check network tab / source)
- [ ] AI permission denial returns an error message when AI is used without permission
- [ ] No secrets in exported files

## 5. Responsive Testing
- [ ] Android phone (Chrome emulator, small width) — bottom navigation appears
- [ ] Desktop browser — sidebar visible
- [ ] Tablet view — navigation adapts
- [ ] All pages usable on small screens

## 6. Performance Testing
- [ ] Initial load < 2s on 3G
- [ ] Navigation between sections is smooth
- [ ] No console errors

## 7. Acceptance Criteria
A feature is complete only when:
- Interface exists
- Actual functionality exists
- Data persists correctly
- Errors are handled
- It has been tested
- It works on supported screen sizes
- It does not misrepresent unavailable functionality

---

*End of TESTING_CHECKLIST.md*