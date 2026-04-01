---
name: tytos-standards
description: Tytos team development standards reference. Activate when starting features, reviewing code, or making tech decisions. Covers approved tech stack, anti-patterns with BAD/GOOD examples, Supabase Auth patterns, HeroUI components, Docker setup, and Prisma conventions.
---

# Tytos Development Standards

## Approved Tech Stack

| Layer | Technology | Package |
|-------|-----------|---------|
| Runtime | Bun | `bun` |
| Framework | Next.js (App Router) | `next` |
| Auth | Supabase Auth | `@supabase/ssr`, `@supabase/supabase-js` |
| Database | Supabase PostgreSQL | `@prisma/client` |
| UI | HeroUI v3 (preferred) | `@heroui/react` |
| UI (alt) | shadcn/ui | `shadcn` |
| Styling | Tailwind CSS v4 | `tailwindcss` |
| Server State | TanStack Query | `@tanstack/react-query` |
| Client State | Zustand | `zustand` |
| Validation | Zod v4 | `zod` |

## Anti-Pattern: Mock Data

```typescript
// BAD
catch (error) {
  return [{ id: 1, name: "Mock Item" }]
}

// GOOD
catch (error) {
  console.error("Failed:", error)
  throw error
}
```

## Anti-Pattern: Custom Auth

```typescript
// BAD
import NextAuth from "next-auth"

// GOOD
import { createClient } from "@/lib/supabase/server"
const supabase = await createClient()
const { data: { user } } = await supabase.auth.getUser()
```

## Anti-Pattern: Custom UI

```tsx
// BAD — building from scratch
export function Button({ children, onClick }) {
  return <button onClick={onClick} className="px-4 py-2 rounded bg-blue-500">{children}</button>
}

// GOOD — using HeroUI
import { Button } from "@heroui/react"
<Button color="primary" onPress={handleClick}>Click me</Button>
```

## API Response Envelope

```typescript
// All API routes use this format
{ success: boolean, data: T | null, error: string | null }
```

## Supabase Auth Patterns

```typescript
// Browser client (src/lib/supabase/client.ts)
import { createBrowserClient } from "@supabase/ssr"
export function createClient() {
  return createBrowserClient(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!
  )
}

// Server client (src/lib/supabase/server.ts)
import { createServerClient } from "@supabase/ssr"
import { cookies } from "next/headers"
export async function createClient() {
  const cookieStore = await cookies()
  return createServerClient(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!,
    { cookies: { getAll: () => cookieStore.getAll(), setAll: (c) => { try { c.forEach(({ name, value, options }) => cookieStore.set(name, value, options)) } catch {} } } }
  )
}
```

## Docker Pattern

```dockerfile
FROM node:20-alpine AS base
RUN npm install -g bun
FROM base AS deps
WORKDIR /app
COPY package.json bun.lock* ./
RUN bun install --frozen-lockfile
FROM base AS builder
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .
RUN bun run build
FROM base AS runner
WORKDIR /app
ENV NODE_ENV=production
COPY --from=builder /app/public ./public
COPY --from=builder /app/.next/standalone ./
COPY --from=builder /app/.next/static ./.next/static
EXPOSE 3000
CMD ["node", "server.js"]
```
