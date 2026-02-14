# ⚡ Quick Start Guide

Get your premium portfolio running in **5 minutes**!

---

## 🎯 Goal

Run the portfolio locally and add your first project.

---

## 🚀 Step-by-Step

### Step 1: Fix PowerShell Execution Policy (Windows)

If you're on Windows, you might need to allow scripts to run:

**Option A: Use Command Prompt instead**
```cmd
# Open Command Prompt (cmd.exe) and navigate to project
cd d:\Portfolio
```

**Option B: Fix PowerShell**
```powershell
# Open PowerShell as Administrator and run:
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Step 2: Install Dependencies

```bash
# Navigate to project directory
cd d:\Portfolio

# Install all packages (this will take 2-3 minutes)
npm install
```

**Note**: If you see warnings, that's normal! Just wait for it to complete.

### Step 3: Start Development Server

```bash
npm run dev
```

You should see:
```
✓ Ready in 2.5s
➜ Local:   http://localhost:3000
```

### Step 4: Open in Browser

1. Open your browser (Chrome recommended)
2. Visit: `http://localhost:3000`
3. **Enjoy the cinematic intro!** 🎬

---

## 🎭 First Impressions

When you visit `http://localhost:3000`, you'll see:

1. **Intro Screen** (3-4 seconds)
   - Animated name reveal
   - Glowing text effects
   - Progress bar
   - *You can skip by clicking "Skip Intro"*

2. **Welcome Screen** (5 seconds)
   - "Welcome to My Digital World"
   - Animated particles
   - Ripple effects
   - *Auto-redirects or click "Enter Portfolio"*

3. **Portfolio Page**
   - Main portfolio with hero section
   - Projects section (empty for now)
   - Skills section (empty for now)

---

## 👤 Create Admin Account

### Sign Up as Admin

1. **Click "Sign In"** in the navbar
2. **Click "Don't have an account? Sign Up"**
3. **Fill in the form**:
   - **Full Name**: `Aayush Panthi`
   - **Email**: `panthisushil2035@gmail.com` ⚠️ **IMPORTANT!**
   - **Password**: Choose a strong password
4. **Click "Sign Up"**

✅ You'll be automatically assigned **ADMIN** role because of the email!

### Sign In

1. Use the same email and password
2. You should now see **"Admin Panel"** in the navbar
3. Click it to access the control panel! 👑

---

## 🎨 Add Your First Project

1. **Click "Admin Panel"** in navbar
2. **Select "Projects" tab** (should be selected by default)
3. **Click "+ Add Project"**
4. **Fill in the form**:
   ```
   Title: My Awesome Project
   Description: This is my first portfolio project!
   Image URL: https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=800
   GitHub URL: https://github.com/yourusername/project
   Live Demo URL: https://yourproject.com
   ```
5. **Click "Add Project"**
6. **Go back to Portfolio** → You'll see your project! 🎉

---

## ⚡ Add Your First Skill

1. **In Admin Panel**, click **"Skills" tab**
2. **Click "+ Add Skill"**
3. **Fill in the form**:
   ```
   Skill Name: JavaScript
   Percentage: 85
   Icon: ⚡ (copy this lightning emoji)
   ```
4. **Click "Add Skill"**
5. **Go to Portfolio** → Scroll down to see your skill with animated progress bar! 📊

---

## ⚙️ Customize Site Settings

1. **In Admin Panel**, click **"Settings" tab**
2. **Try these options**:
   - **Toggle Intro Screen** → Disable to skip intro next time
   - **Toggle Welcome Screen** → Disable to go straight to portfolio
   - **Change Theme Color** → Pick your favorite color!
   - **Add Resume URL** → Link to your resume PDF
3. **Click "Save Settings"**
4. **Refresh homepage** to see changes!

---

## 🎯 What's Next?

### Add More Content

- ✅ Add 3-5 projects to showcase your work
- ✅ Add 5-10 skills with realistic percentages
- ✅ Upload your resume and add the URL in settings
- ⏳ Write blog posts (feature ready, coming soon!)

### Customize Design

Want to change colors or fonts?
- **Colors**: Edit `src/app/globals.css` (`:root` variables)
- **Fonts**: Change in `tailwind.config.ts`
- **Animations**: Adjust in component files

### Test Everything

- [ ] Test on mobile (open http://localhost:3000 on your phone)
- [ ] Try different browsers
- [ ] Test login/logout
- [ ] Add/delete projects and skills
- [ ] Toggle intro/welcome screens

---

## 🐛 Common Issues

### 1. "Cannot find module 'next'"

**Problem**: Dependencies not installed

**Solution**:
```bash
npm install
```

### 2. "Port 3000 is already in use"

**Problem**: Another app is using port 3000

**Solution**:
```bash
# Kill the process or use different port
npm run dev -- -p 3001
# Then visit http://localhost:3001
```

### 3. "Database error" or Authentication fails

**Problem**: Environment variables not loaded

**Solution**:
1. Check `.env.local` file exists in `d:\Portfolio`
2. Restart development server (Ctrl+C, then `npm run dev`)
3. Clear browser cache

### 4. PowerShell won't run npm

**Problem**: Execution policy restriction

**Solution**: Use Command Prompt (cmd.exe) instead of PowerShell

---

## 📱 Test on Mobile

1. **Find your local IP**:
   ```bash
   ipconfig
   # Look for "IPv4 Address" (usually 192.168.x.x)
   ```

2. **Make sure your phone is on same WiFi**

3. **Visit on phone**:
   ```
   http://YOUR_IP:3000
   # Example: http://192.168.1.100:3000
   ```

---

## 🎊 You're All Set!

Your portfolio is now running locally! Here's what you have:

✅ Cinematic intro experience  
✅ Premium animations  
✅ Admin control panel  
✅ Secure authentication  
✅ Database integration  
✅ Responsive design  

### Need to Stop the Server?

Press `Ctrl + C` in the terminal

### Need to Start Again?

```bash
cd d:\Portfolio
npm run dev
```

---

## 🚀 Ready to Deploy?

When you're happy with your portfolio:

1. Read `DEPLOYMENT.md` for deployment guide
2. Deploy to Vercel (recommended - it's free!)
3. Share your portfolio with the world! 🌍

---

## 💡 Pro Tips

- **Update Regularly**: Add new projects as you complete them
- **Keep Skills Current**: Update percentages as you improve
- **Use Good Images**: High-quality project screenshots look professional
- **Write Descriptions**: Explain what you built and why it's cool
- **Test on Different Devices**: Ensure it looks great everywhere

---

## 🆘 Need Help?

Check these files:
- `README.md` - Full documentation
- `DEPLOYMENT.md` - Deployment guide
- Supabase Dashboard - Database management

---

**Have fun building your digital presence! 🎨✨**

**— Aayush Panthi**  
*Student | Class 10 | Designer & Future Developer*
