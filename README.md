# 🚀 Aayush Panthi - Premium Portfolio Website

> **A futuristic, secure, admin-controlled personal brand platform**

Built with Next.js, Supabase, Framer Motion, and premium animations.

---

## ✨ Features

### 🎬 **Cinematic Experience**
- **Intro Screen**: Full-screen animated background with glowing text reveal, animated loader bar, and smooth zoom transition (3-4 seconds, skippable)
- **Welcome Screen**: Animated gradient background with particle effects, ripple animations, and auto-redirect after 5 seconds

### 🔐 **Secure Authentication**
- Supabase Auth with email & password
- Session persistence with JWT tokens
- Role-based access control (USER/ADMIN)
- **Admin Email**: `panthisushil2035@gmail.com` (hardcoded in database trigger)

### 👑 **Admin-Only Control Panel**
- **Content Management**: Add/Edit/Delete projects and skills
- **Website Controls**: 
  - Toggle intro/welcome screens
  - Change theme color
  - Enable/disable animations
  - Upload resume URL
- **Access Control**: Only `panthisushil2035@gmail.com` can access admin panel

### 🎨 **Premium Design**
- Dark gradient theme with glassmorphism
- Google Fonts: Inter & Outfit
- Smooth animations with Framer Motion
- Custom scrollbar and glow effects
- Responsive mobile-first design
- 60 FPS animations

### 🗄️ **Database (Supabase PostgreSQL)**
- `profiles` - User data and roles
- `projects` - Portfolio projects
- `skills` - Skills with percentage ratings
- `blogs` - Blog posts (ready for future use)
- `site_settings` - Admin-controlled settings

### 🛡️ **Row Level Security (RLS)**
- Public read access for projects & skills
- Only ADMIN can insert/update/delete content
- Users can only update their own profile
- Automatic role assignment on signup

---

## 🏗️ Project Structure

```
d:\Portfolio/
├── src/
│   ├── app/
│   │   ├── admin/
│   │   │   └── page.tsx          # Admin Panel (ADMIN only)
│   │   ├── auth/
│   │   │   └── page.tsx          # Login/Signup Page
│   │   ├── portfolio/
│   │   │   └── page.tsx          # Main Portfolio Page
│   │   ├── layout.tsx            # Root Layout
│   │   ├── page.tsx              # Home (Intro/Welcome orchestrator)
│   │   └── globals.css           # Global Styles
│   ├── components/
│   │   ├── IntroScreen.tsx       # Cinematic Intro
│   │   ├── WelcomeScreen.tsx     # Welcome Screen
│   │   └── Navbar.tsx            # Navigation Bar
│   └── lib/
│       ├── supabase.ts           # Supabase Client & Types
│       └── auth.ts               # Auth Utilities
├── .env.local                     # Environment Variables
├── package.json
├── tailwind.config.ts
├── tsconfig.json
└── next.config.mjs
```

---

## 🚀 Getting Started

### Prerequisites
- Node.js 18+ (or use manual setup)
- Supabase account (already configured)

### Installation

**Note**: If you encounter PowerShell execution policy errors, you can:
1. Open PowerShell as Administrator
2. Run: `Set-ExecutionPolicy RemoteSigned -Scope CurrentUser`

OR manually install by copying the `node_modules` from another Next.js project.

```powershell
# Navigate to project directory
cd d:\Portfolio

# Install dependencies (if npm works)
npm install

# Run development server
npm run dev
```

### Alternative: Manual Setup

If npm commands don't work due to execution policies, you can:

1. Download and extract a Next.js starter with the required dependencies
2. Copy the `node_modules` folder to this project
3. Or use `cmd` instead of PowerShell:
   ```cmd
   npm install
   npm run dev
   ```

---

## 🌐 Environment Variables

Already configured in `.env.local`:

```env
NEXT_PUBLIC_SUPABASE_URL=https://hcczhjcmqzyifxgpcros.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=eyJhbGci...
NEXT_PUBLIC_ADMIN_EMAIL=panthisushil2035@gmail.com
```

⚠️ **Never commit `.env.local` to git!** (Already in `.gitignore`)

---

## 📊 Database Schema

### Supabase Tables

#### 1. **profiles**
```sql
- id (uuid, primary key, references auth.users)
- full_name (text)
- email (text, unique)
- role (text: 'USER' or 'ADMIN')
- created_at (timestamp)
```

#### 2. **projects**
```sql
- id (uuid, primary key)
- title (text, required)
- description (text)
- image_url (text)
- github_url (text)
- demo_url (text)
- created_at (timestamp)
```

#### 3. **skills**
```sql
- id (uuid, primary key)
- skill_name (text, required)
- percentage (integer, 0-100)
- icon (text, emoji)
- created_at (timestamp)
```

#### 4. **site_settings**
```sql
- id (uuid, primary key)
- intro_enabled (boolean, default: true)
- welcome_enabled (boolean, default: true)
- theme_color (text, default: '#6366f1')
- animations_enabled (boolean, default: true)
- resume_url (text)
- updated_at (timestamp)
```

---

## 🔑 Admin Access

**Only this email can be ADMIN:**
```
panthisushil2035@gmail.com
```

This is enforced by a database trigger (`handle_new_user`) that automatically assigns the ADMIN role when this email signs up.

#### Admin Panel Features:
- **URL**: `/admin`
- **Access**: Redirects to portfolio with "Access Denied" if not admin
- **Capabilities**:
  - ✅ Manage Projects (Add/Delete)
  - ✅ Manage Skills (Add/Delete)
  - ✅ Configure Site Settings
  - ✅ Toggle Intro/Welcome Screens
  - ✅ Change Theme Colors

---

## 🎯 User Flow

1. **First Visit** → Intro Screen (3-4s) → Welcome Screen (5s) → Portfolio
2. **Subsequent Visits**: Can skip intro or disable via admin settings
3. **Authentication**: Click "Sign In" → Auth Page → Login/Signup
4. **Admin**: Sign in with admin email → Access Admin Panel via navbar

---

## 🎨 Design Highlights

### Color Palette
- **Primary**: `#6366f1` (Indigo)
- **Secondary**: `#8b5cf6` (Purple)
- **Accent**: `#ec4899` (Pink)
- **Gradients**: Multiple premium gradients for different sections

### Animations
- ✅ Intro screen: Name reveal, progress bar, zoom transition
- ✅ Welcome screen: Floating particles, ripple effects
- ✅ Portfolio: Scroll animations, hover effects, smooth transitions
- ✅ Admin panel: Modal animations, tab transitions

### Typography
- **Display**: Outfit (Headings)
- **Body**: Inter (Paragraphs, UI)

---

## 🛠️ Tech Stack

### Frontend
- **Next.js 14** (App Router)
- **React 18**
- **TypeScript**
- **Tailwind CSS**
- **Framer Motion** (Animations)
- **GSAP** (Advanced animations, optional)
- **Three.js** (3D backgrounds, optional)

### Backend
- **Supabase**
  - PostgreSQL Database
  - Authentication
  - Row Level Security
  - Storage (for future file uploads)

---

## 📱 Pages Overview

### 1. **Home (`/`)**
- Orchestrates intro and welcome screens
- Fetches site settings from database
- Redirects based on enabled screens

### 2. **Auth (`/auth`)**
- Login/Signup form
- Email & password authentication
- Automatic role assignment
- Guest access option

### 3. **Portfolio (`/portfolio`)**
- Hero section with animated background
- Projects grid with hover effects
- Skills section with animated progress bars
- Responsive navbar

### 4. **Admin (`/admin`)**
- Protected route (ADMIN only)
- Tabs: Projects, Skills, Settings
- CRUD operations for content
- Site configuration controls

---

## 🔒 Security Features

✅ **Row Level Security (RLS)** enabled on all tables  
✅ **JWT-based authentication** with Supabase  
✅ **Role-based authorization** (USER/ADMIN)  
✅ **Environment variables** for sensitive data  
✅ **No hardcoded credentials** in frontend  
✅ **Admin-only mutations** enforced by RLS  

---

## 🎓 For Presentation

This portfolio was built for:
- **Owner**: Aayush Panthi
- **Student**: Class 10, Age 16
- **Goal**: Professional portfolio that feels like it was built by a startup founder

### Key Talking Points:
1. ✨ **Premium Design**: Cinematic intro, glassmorphism, smooth animations
2. 🔐 **Security**: Supabase auth, RLS policies, role-based access
3. 👑 **Admin Control**: Full content management system
4. 📱 **Responsive**: Works beautifully on all devices
5. ⚡ **Performance**: Optimized for 60 FPS, fast load times

---

## 📝 License

Built by Aayush Panthi © 2026  
All rights reserved.

---

## 🙏 Credits

- **Design Inspiration**: Modern premium portfolios
- **Backend**: Supabase (PostgreSQL, Auth, Storage)
- **Frontend Framework**: Next.js
- **Animations**: Framer Motion, GSAP
- **Fonts**: Google Fonts (Inter, Outfit)

---

## 🐛 Troubleshooting

### PowerShell Execution Policy Error
If you get "cannot be loaded because running scripts is disabled":

**Solution 1** (Recommended):
```powershell
# Open PowerShell as Administrator
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
```

**Solution 2** (Use CMD instead):
```cmd
# Open Command Prompt (cmd.exe)
cd d:\Portfolio
npm install
npm run dev
```

**Solution 3** (Manual):
- Copy `node_modules` from another Next.js project
- Or install dependencies one by one

### Database Issues
- Check `.env.local` has correct Supabase credentials
- Verify tables are created in Supabase dashboard
- Check RLS policies are enabled

---

## 🎉 Next Steps

1. Install dependencies (see Installation section)
2. Run `npm run dev` to start the development server
3. Open `http://localhost:3000` in your browser
4. Sign up with `panthisushil2035@gmail.com` to get admin access
5. Add your projects and skills via Admin Panel
6. Customize colors and settings

**Enjoy your premium portfolio! 🚀✨**
