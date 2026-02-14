# 🚀 Netlify Deployment Checklist

## ✅ Pre-Deployment (Completed)
- [x] Separated Supabase clients (client-side vs server-side)
- [x] Removed module-scope initialization
- [x] Updated all component imports
- [x] Updated all API route imports
- [x] Updated middleware
- [x] Local build test passed (`npm run build` - Exit code: 0)

---

## 📋 Netlify Setup Steps

### Step 1: Configure Environment Variables
**Location:** Netlify Dashboard → Site Settings → Environment Variables

Copy and paste these variables (update values as needed):

```env
NEXT_PUBLIC_SUPABASE_URL=https://hcczhjcmqzyifxgpcros.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhjY3poamNtcXp5aWZ4Z3Bjcm9zIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzA4OTc0MDUsImV4cCI6MjA4NjQ3MzQwNX0.d7NhYV0666Rg92U3XDtzDbEogP9RiIIuHSX3u3g0JLo
NEXT_PUBLIC_SITE_URL=https://your-site-name.netlify.app
NEXT_PUBLIC_ADMIN_EMAIL=panthisushil2035@gmail.com
SUPABASE_URL=https://hcczhjcmqzyifxgpcros.supabase.co
SUPABASE_SERVICE_ROLE_KEY=YOUR_SERVICE_ROLE_KEY_HERE
```

**⚠️ Action Required:**
1. Replace `your-site-name` with your actual Netlify site name
2. Get `SUPABASE_SERVICE_ROLE_KEY`:
   - Go to: https://supabase.com/dashboard/project/hcczhjcmqzyifxgpcros/settings/api
   - Copy the "service_role" key (NOT the anon key)
   - Paste it as the value for `SUPABASE_SERVICE_ROLE_KEY`

---

### Step 2: Update Supabase OAuth Configuration
**Location:** Supabase Dashboard → Authentication → URL Configuration

1. Go to: https://supabase.com/dashboard/project/hcczhjcmqzyifxgpcros/auth/url-configuration

2. Add to **Redirect URLs**:
   ```
   https://your-site-name.netlify.app/auth/callback
   ```

3. Update **Site URL**:
   ```
   https://your-site-name.netlify.app
   ```

4. Click **Save**

---

### Step 3: Deploy to Netlify (Recommended)

Since local deployment experienced Windows permission issues with Edge Functions, the **best method** is to push to GitHub. Netlify will build and deploy correctly in its cloud environment.

#### Option A: Push to GitHub (Best)
1. Initialize Git (if not already done):
   ```bash
   git init
   git add .
   git commit -m "Fix: Separate Supabase clients for Netlify build"
   ```
2. Link to your GitHub repository:
   ```bash
   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
   git push -u origin main
   ```
   *(Netlify will detect the push and auto-deploy)*

#### Option B: Manual Drag & Drop (Alternative)
1. Run `npm run build` locally
2. Go to Netlify Dashboard
3. Drag the `.next` folder to the "Deploys" tab

---

### Step 4: Verify Deployment

---

### Step 4: Verify Deployment

After deployment completes, check:

1. **Build Logs** (Netlify → Deploys → [Latest Deploy] → Deploy log)
   - [ ] No "supabaseUrl is required" error
   - [ ] Build completes with "Exit code: 0"
   - [ ] All pages generated successfully

2. **Live Site** (Visit your Netlify URL)
   - [ ] Home page loads
   - [ ] Portfolio page loads
   - [ ] Login page loads

3. **Google OAuth** (Test login flow)
   - [ ] Click "Sign in with Google"
   - [ ] Google login popup appears
   - [ ] After login, redirects to `/admin/dashboard`
   - [ ] No console errors

4. **Admin Dashboard** (If you're admin)
   - [ ] Dashboard loads correctly
   - [ ] Can view requests
   - [ ] Can upload files
   - [ ] API routes work

---

## 🐛 Troubleshooting

### Build fails with "supabaseUrl is required"
**Solution:**
1. Clear build cache: Deploys → Trigger deploy → Clear cache and deploy
2. Verify all environment variables are set in Netlify
3. Check for typos in variable names

### Google OAuth not working
**Solution:**
1. Verify redirect URL in Supabase matches your Netlify URL exactly
2. Check `NEXT_PUBLIC_SITE_URL` is set correctly
3. Look for errors in browser console (F12)

### API routes returning errors
**Solution:**
1. Check `SUPABASE_SERVICE_ROLE_KEY` is set in Netlify
2. View function logs: Netlify → Functions → [function name] → Logs
3. Verify Supabase project is active

### Middleware errors
**Solution:**
1. Check Netlify function logs
2. Verify `SUPABASE_URL` is set (not just `NEXT_PUBLIC_SUPABASE_URL`)

---

## 📞 Support Resources

- **Netlify Build Logs:** Netlify Dashboard → Deploys → [Deploy] → Deploy log
- **Netlify Function Logs:** Netlify Dashboard → Functions → [Function] → Logs
- **Supabase Dashboard:** https://supabase.com/dashboard/project/hcczhjcmqzyifxgpcros
- **Documentation:** See `NETLIFY_FIX.md` and `BUILD_FIX_SUMMARY.md`

---

## ✅ Final Checklist

Before marking as complete:

- [ ] All environment variables set in Netlify
- [ ] Supabase OAuth redirect URL updated
- [ ] Code pushed to Git
- [ ] Netlify build successful
- [ ] Live site loads correctly
- [ ] Google OAuth login works
- [ ] Admin dashboard accessible
- [ ] No console errors

---

## 🎉 Success!

Once all items are checked, your portfolio is live on Netlify! 🚀

**Your site:** `https://your-site-name.netlify.app`
