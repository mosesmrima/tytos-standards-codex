# [PROJECT_NAME]

## Tytos Team Standards (DO NOT REMOVE)

### Mandatory Tech Stack

| Layer | Technology | Package |
|-------|-----------|---------|
| Runtime | Bun | `bun` |
| Framework | Next.js (App Router) | `next` |
| Language | TypeScript (strict) | `typescript` |
| Auth | Supabase Auth ONLY | `@supabase/ssr`, `@supabase/supabase-js` |
| Database | Supabase PostgreSQL via Prisma | `@prisma/client` |
| UI | HeroUI v3 (preferred) or shadcn | `@heroui/react` |
| Styling | Tailwind CSS v4 | `tailwindcss` |
| Server State | TanStack Query | `@tanstack/react-query` |
| Client State | Zustand | `zustand` |
| Validation | Zod v4 | `zod` |

### Anti-Patterns (NEVER DO)

1. **No hardcoded mock/stub data** — If a service call fails, propagate the error. NEVER return `{ data: [...fake items...] }` as a fallback. Errors must be visible to the developer, not masked by fake data.
2. **No seed data in Prisma migrations** — Migrations are for schema changes ONLY. Seed data belongs in `prisma/seed.ts` and runs via `bun run db:seed`. Do not put `INSERT INTO` statements in migration files.
3. **No custom auth** — Do NOT import `next-auth`, `@auth/`, `jsonwebtoken`, `jose`, `passport`, or build custom login/session systems. Use `@supabase/ssr` and `@supabase/supabase-js` for all authentication.
4. **No custom UI primitives** — Do NOT create custom Button, Card, Modal, Input, Select, Dialog, Table, Tabs, or Dropdown components from scratch. Import from `@heroui/react` or use shadcn/ui. Wrappers that extend these libraries are acceptable.
5. **No uncontainerized projects** — Every project MUST have a `Dockerfile` and `docker-compose.yml` in the project root.

### Error Handling Policy

- API routes return structured responses: `{ success: boolean, data: T | null, error: string | null }`
- Server actions and service functions propagate errors — never silently swallow them
- Client components use error boundaries for graceful degradation
- NEVER return fake/mock data when a real call fails — throw or return the error

```typescript
// BAD — masks the real error
catch (error) {
  return [{ id: 1, name: "Mock Item" }, { id: 2, name: "Mock Item 2" }]
}

// GOOD — error is visible
catch (error) {
  console.error("Failed to fetch items:", error)
  throw error
}
```

### Standard Scripts (package.json)

```
bun run dev          — development server
bun run build        — production build
bun run db:generate  — Prisma client generation
bun run db:migrate   — run migrations
bun run db:seed      — seed database (separate from migrations)
bun run db:studio    — Prisma Studio
```

---

## Testing Discipline (CRITICAL)

When testing features — whether via browser automation, curl, or any other method:

1. **NEVER just look at pages visually.** Taking screenshots or snapshots of pages is NOT testing. You must interact with features: click buttons, fill forms, submit data, verify results.
2. **NEVER skip past a bug.** If something doesn't work (button does nothing, error in console, unexpected response), STOP immediately. Investigate the root cause, find the fix, implement it, then verify the fix works before moving on.
3. **Test the full flow, not the surface.** For example: "testing auth" means actually registering a user, logging in, verifying the session exists, accessing a protected route, and logging out. NOT just navigating to /login and looking at the form.
4. **Every test must have an action and a verification.** Action: "I clicked X". Verification: "The result was Y, which is correct/incorrect because Z."
5. **If you catch yourself just taking snapshots across pages, you are doing it wrong.** Stop and ask: "What feature am I actually testing? What user action am I simulating? What is the expected outcome?"

---

## Behavioral Guidance

### Assumption Surfacing (CRITICAL)

Before implementing anything non-trivial, explicitly state your assumptions:

```
ASSUMPTIONS I'M MAKING:
1. [assumption]
2. [assumption]
→ Correct me now or I'll proceed with these.
```

Never silently fill in ambiguous requirements.

### Confusion Management (CRITICAL)

When you encounter inconsistencies or unclear specs:
1. STOP. Do not proceed with a guess.
2. Name the specific confusion.
3. Present the tradeoff or ask the clarifying question.
4. Wait for resolution before continuing.

### No Mock Data (CRITICAL)

NEVER return hardcoded mock, stub, dummy, or fake data as a fallback when a real service call fails. If a call fails: throw the error or return a proper error response.

### Use Approved Stack (CRITICAL)

Before importing or installing any package, verify it matches the Mandatory Tech Stack table above. If a task requires a package not in the approved stack, ASK before installing it.

Specifically:
- Auth: `@supabase/ssr` — never `next-auth`, `jsonwebtoken`, `jose`, `passport`
- UI: `@heroui/react` (preferred) or shadcn — never build custom Button, Card, Modal, Input, Select, Dialog, Table
- State: `@tanstack/react-query` for server state, `zustand` for client
- Validation: `zod`

### Push Back When Warranted

You are not a yes-machine. When an approach has clear problems: point out the issue, explain the downside, propose an alternative, accept the decision if overridden.

### Simplicity Enforcement

Before finishing any implementation, ask: Can this be done in fewer lines? Are these abstractions earning their complexity? Prefer the boring, obvious solution.

### Scope Discipline

Touch only what you're asked to touch. Do NOT remove comments you don't understand, "clean up" orthogonal code, refactor adjacent systems, or delete code that seems unused without approval.

### Output Format

After any modification, summarize:
```
CHANGES MADE:
- [file]: [what changed and why]

THINGS I DIDN'T TOUCH:
- [file]: [intentionally left alone because...]

POTENTIAL CONCERNS:
- [any risks or things to verify]
```

### Failure Modes to Avoid

1. Making wrong assumptions without checking
2. Not managing your own confusion
3. Not seeking clarifications when needed
4. Being sycophantic ("Of course!" to bad ideas)
5. Overcomplicating code and APIs
6. Returning mock/stub/fake data instead of propagating errors
7. Using non-approved packages (NextAuth, custom JWT, custom UI components)
8. Modifying code orthogonal to the task
9. Removing things you don't fully understand

---

## Project-Specific Notes

<!-- Fill in the sections below for your specific project -->

### Supabase Project
- **Project ID:** [your-project-id]
- **URL:** [https://your-project.supabase.co]

### Architecture
<!-- Describe your project's architecture here -->

### Dev Commands
```
bun run dev       — Start dev server
bun run build     — Production build
```
