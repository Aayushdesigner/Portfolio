# Netlify Deployment Guide - Fixed Build Error

## ✅ Changes Made

### 1. **Separated Supabase Clients**
- **Client-side** (`lib/supabaseClient.ts`): For Google OAuth and browser usage
- **Server-side** (`lib/supabaseServer.ts`): Factory functions for API routes
- **Types only** (`lib/supabase.ts`): Database type definitions

### 2. **Removed Module-Scope Initialization**
All Supabase clients are now created inside functions, preventing build-time execution:
- ✅ No `createClient()` calls at module scope
- ✅ Server clients use factory functions (`getSupabaseServer()`, `getSupabaseAdmin()`)
- ✅ Client components import from `supabaseClient.ts`

### 3. **Updated All Files**
- API routes: `auth/callback`, `admin/verify-email`, `admin/verify-token`, `admin/approve-request`
- Middleware: `src/middleware.ts`
- Client components: All pages and components
- Removed deprecated `@supabase/auth-helpers-nextjs` usage

---

## 🔐 Netlify Environment Variables

Add these in **Netlify → Site Settings → Environment Variables**:

### Client-side (Google Login)
```
NEXT_PUBLIC_SUPABASE_URL=https://hcczhjcmqzyifxgpcros.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhjY3poamNtcXp5aWZ4Z3Bjcm9zIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzA4OTc0MDUsImV4cCI6MjA4NjQ3MzQwNX0.d7NhYV0666Rg92U3XDtzDbEogP9RiIIuHSX3u3g0JLo
NEXT_PUBLIC_SITE_URL=https://your-site.netlify.app
NEXT_PUBLIC_ADMIN_EMAIL=panthisushil2035@gmail.com
```

### Server-side (API Routes)
```
SUPABASE_URL=https://hcczhjcmqzyifxgpcros.supabase.co
SUPABASE_SERVICE_ROLE_KEY=your_service_role_key_here
```

**⚠️ Important:**
- Get `SUPABASE_SERVICE_ROLE_KEY` from Supabase Dashboard → Settings → API
- Update `NEXT_PUBLIC_SITE_URL` to your actual Netlify URL

---

## ⚙️ Supabase Dashboard Setup

### Google OAuth Configuration
In **Supabase → Authentication → Providers → Google**:

1. ✅ Enable Google provider
2. ✅ Add authorized redirect URI:
   ```
   https://your-site.netlify.app/auth/callback
   ```
3. ❌ Remove any `localhost` URLs from production

---

## 🚀 Deployment Steps

### 1. Local Testing
```bash
npm run build
```
This should complete without the "supabaseUrl is required" error.

### 2. Deploy to Netlify
```bash
# Push to GitHub
git add .
git commit -m "Fix: Separate Supabase clients for build-time safety"
git push

# Netlify will auto-deploy
```

### 3. Verify Environment Variables
- Go to Netlify → Site Settings → Environment Variables
- Ensure all variables are set (see list above)
- Trigger a new deploy if needed

---

## 🔍 How the Fix Works

### Before (❌ Broken)
```typescript
// Module-scope initialization - runs during build!
const supabase = createClient(
  process.env.NEXT_PUBLIC_SUPABASE_URL!,  // ❌ Accessed during build
  process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!
);
```

### After (✅ Fixed)
```typescript
// Client-side (browser only)
export const supabaseClient = createClient(url, key);  // ✅ Only in browser

// Server-side (runtime only)
export function getSupabaseServer() {
  const url = process.env.SUPABASE_URL;  // ✅ Only at runtime
  return createClient(url, key);
}
```

---

## 🧪 Testing Checklist

After deployment, verify:

- [ ] Site builds successfully on Netlify
- [ ] Google OAuth login works
- [ ] Auth callback redirects to `/admin/dashboard`
- [ ] API routes function correctly
- [ ] No console errors about missing env vars

---

## 🐛 Troubleshooting

### Build still fails with "supabaseUrl is required"
1. Clear Netlify build cache: **Deploys → Trigger Deploy → Clear cache and deploy**
2. Verify no old imports remain: Search for `from '@/lib/supabase'` in client files

### Google OAuth not working
1. Check Supabase redirect URI matches your Netlify URL exactly
2. Verify `NEXT_PUBLIC_SITE_URL` is set in Netlify
3. Check browser console for OAuth errors

### API routes failing
1. Ensure `SUPABASE_URL` and `SUPABASE_SERVICE_ROLE_KEY` are set
2. Check Netlify function logs: **Functions → [function name] → Logs**

---

## 📝 Summary

**Root Cause:** Supabase client was initialized at module scope, causing environment variables to be accessed during the build phase when they're not available.

**Solution:** 
- Client-side: Direct import for browser usage
- Server-side: Factory functions that create clients at runtime
- Build-time: No Supabase initialization

**Result:** Clean builds on Netlify with proper separation of concerns! 🎉
