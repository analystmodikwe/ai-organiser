# PRD: Organize It

| Field | Value |
|---|---|
| Author | Lesedi Modikwe |
| Repository | https://github.com/analystmodikwe/ai-organiser |
| Version / status | v0.1, Draft |
| Reviewer | None (solo project) |

## Change log
| Version | Date | Sections | Change | Regenerated? |
|---|---|---|---|---|
| v0.1 | 23 Dec 2026 | All | First draft | None |

## 1. Overview
**Pitch:** Organize It helps busy people turn messy notes into dated tasks so that nothing gets forgotten.

**Problem:** Tasks and meetings get buried in meeting notes, voice-note transcripts and messages. One page of notes can hide 5 or more actions, some with no owner or date. Copying them into a list by hand is slow, so things get missed.

**Solution:** The user pastes notes and gets a summary, tasks and meetings. Everything is saved to one dashboard. Items with missing details are flagged for the user to complete, never guessed.

**Platform:** Web app, run locally. Desktop first, usable from 360px wide.

| Term | Meaning |
|---|---|
| Note | Text the user pastes in |
| Item | A task or a meeting found in a note |
| Task | Something a person must do |
| Meeting | An event at a date and time |
| Needs your input | A task missing an owner or date, or a meeting missing a date or time |
| Project | A label that groups items |

## 2. User
**Primary user:** Me, a junior developer in Johannesburg managing job applications, studies and side projects. High tech comfort, uses a laptop.

**Persona:** Lesedi, developer and part-time student. Frustration: actions get lost in long notes. Quote: "Just tell me what I must do today."

**Secondary users and admin:** None in v1.

## 3. Goals and non-goals
| ID | Goal | Target | How to check |
|---|---|---|---|
| G1 | Find the actions | At least 90% of expected items | 3 sample notes |
| G2 | Never invent details | 0 made-up owners or dates | 3 sample notes |
| G3 | Fast results | Under 15 seconds for 2,000 characters | Stopwatch |

**Non-goals:** accounts (single local user), reminders (due items show on opening), calendar sync (extra setup), audio upload (paste transcripts instead), public hosting (no accounts to protect the data).

## 4. Features and rules
| ID | Feature | User can | Priority | Goals |
|---|---|---|---|---|
| F1 | Organise notes | Paste text, get a summary and items | Must | G1, G3 |
| F2 | Dashboard | View, filter by project, mark done | Must | G1 |
| F3 | Needs your input | Complete, edit or delete items | Must | G2 |

**MVP:** Paste notes, see every action on one dashboard and fill in what is missing.

| ID | Business rule |
|---|---|
| BR1 | Notes are 20 to 5,000 characters |
| BR2 | Owner and date come only from the text. "I" or "me" means owner "Me". "Someone" means missing |
| BR3 | "Today", "tomorrow" and weekday names are worked out from today in SAST. A weekday means the next one after today |
| BR4 | Vague times such as "soon", "next week" or "ASAP" leave the date empty |
| BR5 | A task needs an owner and a date. A meeting needs a date and a time. Otherwise it goes to Needs your input |
| BR6 | Each open item appears in one section only, checked in this order: Needs your input, Overdue, Today, Coming up |
| BR7 | "Urgent", "ASAP" or "important" sets priority to High. Others are Normal |
| BR8 | Within a section, High comes first, then the earliest date and time |
| BR9 | A meeting moves to Done once its date and time pass |
| BR10 | With no project in the text, the project is "No project" |

**Notifications:** None in v1.

## 5. Accounts
No accounts: the app runs on the user's own computer.

## 6. User stories
| Story | Feature | As the user, I want to... | Tests |
|---|---|---|---|
| US1 | F1 | paste notes so that I get my actions | T-US1-1: Given valid notes, when I click "Organise", then S3 shows a summary and items. T-US1-2 (unhappy): Given under 20 characters, then "Paste at least 20 characters." |
| US2 | F2 | see what is due so that I know what to do first | T-US2-1: Given a task due today, then it is under Today. T-US2-2: When I tick it, then it moves to Done. T-US2-3 (unhappy): Given no items, then "Nothing here yet. Add your first note." |
| US3 | F3 | fill in missing details so that nothing is guessed | T-US3-1: Given a task with no owner, then it is under Needs your input. T-US3-2: When I save an owner and date, then it moves to the right section. T-US3-3 (unhappy): Given an empty title, then "Enter a title." |

### Edge cases
| Situation | Message | App does |
|---|---|---|
| No actions in the note | "No actions found." | Saves the summary only |
| AI fails or limit reached | "Couldn't organise your notes. Try again in a minute." | Keeps the pasted text |
| Database unreachable | "Couldn't reach the database. Try again." | Keeps the form as it is |
| AI returns a badly formed reply | Same as AI fails | Saves nothing |
| Over 5,000 characters | "Notes can be up to 5,000 characters." | Blocks sending |
| Same note pasted twice | "You've already added this note." | Saves nothing |

## 7. Flows
1. **Organise:** S1 "Add note" → S2 "Organise" → S3. On error, stay on S2.
2. **Review:** S1 → tick a task → it moves to Done.
3. **Complete:** S1 "Needs your input" → M1 → "Save" → S1.

```mermaid
flowchart TD
  S1["S1 Dashboard"] -->|Add note| S2["S2 Add note"]
  S2 -->|Organise| S3["S3 Results"]
  S3 -->|Go to dashboard| S1
  S1 -->|Edit item| M1["M1 Edit item"]
  M1 -->|Save or Delete| S1
```

## 8. Screens
Only 3 screens and 1 pop-up, to fit a 6 to 8 hour build. No welcome or log-in screens because there are no accounts.

| ID | Screen | Contents, top to bottom | States |
|---|---|---|---|
| S1 | Dashboard | Header with "Add note"; project filter (default "All"); sections Needs your input, Overdue, Today, Coming up, Done | Empty, loading, error |
| S2 | Add note | Back link; text area "Paste your notes here"; character count; privacy line; "Organise" button | Normal, loading "Organising...", error |
| S3 | Results | Summary; items found; "Go to dashboard" | Normal, no actions |
| M1 | Edit item | Title, type, owner, date, time, project, priority; "Save", "Delete" | Normal, field error |

**Item card:** tick box (tasks), title, type, owner, date and time, project, "High" label, edit button.

**Sample data:** "Send the budget", Thabo, 30 Dec 2026, Project Gala. "Team meeting", 28 Dec 2026 10:00, Project Gala. "Book the venue", no owner or date.

## 9. Design
| Item | Choice |
|---|---|
| Look | Calm, clear, focused |
| Primary | #1D4ED8 |
| Background / card | #F9FAFB / #FFFFFF |
| Text / secondary text | #111827 / #4B5563 |
| Error / success / warning | #B91C1C / #15803D / #B45309 |
| Font | Inter: title 24px bold, heading 18px bold, body 16px, small 14px |
| Spacing and shape | 8px unit, 16px margins, 8px corners, soft shadows |
| Buttons and icons | 44px high, Lucide outline |
| Dark mode | No |

**Tone:** short and friendly, for example "Nothing due today."

**Accessibility:** contrast of at least 4.5:1, visible keyboard focus, labels on icon buttons, meaning never shown by colour alone.

## 10. Data
**Note:** one pasted text.

| Field | Type | Required | Rules |
|---|---|---|---|
| id | ID | Yes | Auto |
| content | Long text (5,000) | Yes | Unique |
| summary | Long text (600) | Yes | From the AI |
| created_at | Date-time | Yes | Auto |

**Item:** one task or meeting. One Note has many Items. Deleting a Note deletes its Items.

| Field | Type | Required | Rules |
|---|---|---|---|
| id | ID | Yes | Auto |
| note_id | Link to Note | Yes | |
| kind | Choice: task, meeting | Yes | |
| title | Text (120) | Yes | |
| owner | Text (60) | No | BR2 |
| due_date | Date | No | BR3, BR4 |
| due_time | Time | No | |
| project | Text (60) | Yes | BR10 |
| priority | Choice: normal, high | Yes | BR7 |
| done | Yes/No | Yes | Default no |
| created_at | Date-time | Yes | Auto |

"Needs your input" and the sections are calculated, not stored.

## 11. Tech
| Layer | Choice | Why |
|---|---|---|
| Frontend | React 19, Vite, TypeScript, Tailwind CSS 4 | Familiar |
| Backend | Node.js 24 | Keeps keys off the browser |
| Database | Neon Postgres | Free |
| AI | Gemini API, gemini-3.5-flash-lite | Free tier |
| Testing | Vitest for BR3 to BR9, manual for stories | Tests the risky logic |

The browser calls the Node API, which calls Gemini and Neon. Only the server touches the database, and it listens on 127.0.0.1.

| Secret | Purpose |
|---|---|
| GEMINI_API_KEY | AI requests |
| DATABASE_URL | Database connection |

**Folders:** `src/` (React), `server/` (API), `shared/` (types and rules), `samples/` (test notes), `docs/`. One `package.json` at the root.

**Demo:** paste a sample note, show the results, complete a missing item, tick a task, filter by project.

## 12. Quality and privacy
- Latest Chrome and Edge. No offline mode.
- English (South Africa), dates like 30 Dec 2026, 24-hour time, SAST.
- No raw error codes shown.
- Keys stay in `.env`, with a `.env.example` committed.
- **POPIA:** notes may contain names. They are stored in Neon outside South Africa, until deleted. Gemini's free tier may use submitted text to improve Google's products.
- S2 shows: "Don't paste private information. Notes are sent to Google's AI."
- Sample notes use made-up people only.

## 13. Risks and milestones
| Risk | Plan |
|---|---|
| AI invents details | Strict instructions, validate replies, test samples |
| Free limit reached | Friendly error, keep the text |
| Wrong dates | Unit tests for date rules |

**Assumption:** Gemini can return reliable structured data. Check with the 3 samples first.

**Open questions:** None.

| Milestone | Date |
|---|---|
| PRD approved | 24 Dec 2026 |
| Implementation plan | 27 Dec 2026 |
| Designs | 29 Dec 2026 |
| Build and tests | 3 Jan 2027 |
| Submitted | 5 Jan 2027 |