# Push to GitHub & Connect Railway - Complete Guide

## Files Added to Your Project

I've added these helpful files:
- `railway.json` - Railway configuration
- `RAILWAY_DEPLOY.md` - Railway deployment guide
- `CUSTOM_DOMAIN_SETUP.md` - Custom domain setup
- `DEPLOYMENT_GUIDE.md` - General deployment options
- `GITHUB_RAILWAY_SETUP.md` - This file

## Step 1: Install Git (Choose One Option)

### Option A: Install Git for Windows (Recommended)
1. Download from: https://git-scm.com/download/win
2. Run the installer (use default options)
3. Restart your terminal/PowerShell

### Option B: Use GitHub Desktop (Easier GUI)
1. Download from: https://desktop.github.com/
2. Sign in with your GitHub account
3. Much easier for beginners!

## Step 2: Create GitHub Repository

1. Go to https://github.com and sign in
2. Click the **"+"** icon (top right) → **"New repository"**
3. Repository name: `holy-unblocker` (or any name you want)
4. Description: "Holy Unblocker LTS - Web Proxy Service"
5. Choose: **Public** or **Private**
6. **DO NOT** initialize with README, .gitignore, or license (we already have files)
7. Click **"Create repository"**

## Step 3: Push Your Code to GitHub

### If Using Git Command Line:

Open PowerShell in the project directory and run:

```powershell
cd "C:\Users\learnwell\Holy-Unblocker\Holy-Unblocker-master"

# Initialize git (if not already)
git init

# Add all files
git add .

# Commit the files
git commit -m "Initial commit - Holy Unblocker with Railway config"

# Add your GitHub repository as remote (replace YOUR_USERNAME and REPO_NAME)
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git

# Push to GitHub
git branch -M main
git push -u origin main
```

**Replace:**
- `YOUR_USERNAME` with your GitHub username
- `REPO_NAME` with your repository name

### If Using GitHub Desktop:

1. Open GitHub Desktop
2. Click **"File"** → **"Add Local Repository"**
3. Browse to: `C:\Users\learnwell\Holy-Unblocker\Holy-Unblocker-master`
4. Click **"Publish repository"**
5. Enter repository name and description
6. Choose Public/Private
7. Click **"Publish Repository"**

## Step 4: Connect Railway to GitHub

1. Go to https://railway.app
2. Sign up or log in (use GitHub to sign in - makes it easier!)
3. Click **"New Project"**
4. Select **"Deploy from GitHub repo"**
5. Authorize Railway to access your GitHub (if prompted)
6. Find and select your **holy-unblocker** repository
7. Railway will automatically:
   - Detect it's a Node.js project
   - Start building and deploying
   - Show you a live URL

## Step 5: Configure Railway (Optional)

### Set Production Branch (Recommended):
1. In Railway project → **Settings** → **Source**
2. Change branch to `v6.3_production` (if you want the production version)
3. Or keep `main`/`master` for the latest version

### Add Custom Domain:
1. In Railway project → **Settings** → **Networking**
2. Click **"Add Domain"**
3. Enter your custom domain
4. Add the CNAME record to your DNS provider

## Step 6: Auto-Deployments Setup

Railway automatically deploys when you push to GitHub! Here's how it works:

### Making Changes and Auto-Deploying:

1. **Make changes** to your code locally
2. **Commit changes:**
   ```powershell
   git add .
   git commit -m "Your commit message"
   git push
   ```
3. **Railway automatically:**
   - Detects the push
   - Builds your app
   - Deploys the new version
   - Your site updates automatically!

### View Deployments:
- Go to Railway dashboard
- Click on your project
- See all deployments in the **"Deployments"** tab
- Click on any deployment to see logs

## Troubleshooting

### Git Not Found Error
- Install Git from https://git-scm.com/download/win
- Or use GitHub Desktop instead

### Authentication Issues
- Use GitHub Desktop (handles auth automatically)
- Or set up SSH keys for Git
- Or use Personal Access Token

### Railway Not Detecting Changes
- Make sure Railway is connected to the correct branch
- Check that you pushed to the right branch
- Verify the repository connection in Railway settings

### Build Fails on Railway
- Check the logs in Railway dashboard
- Make sure `package.json` is in the root
- Verify Node.js version (should be 20.x)

## Quick Reference Commands

```powershell
# Navigate to project
cd "C:\Users\learnwell\Holy-Unblocker\Holy-Unblocker-master"

# Check status
git status

# Add all changes
git add .

# Commit
git commit -m "Your message here"

# Push to GitHub
git push

# Pull latest from GitHub
git pull
```

## That's It!

Once set up:
- ✅ Your code is on GitHub
- ✅ Railway auto-deploys on every push
- ✅ Your site updates automatically
- ✅ No manual deployments needed!

Every time you make changes and push to GitHub, Railway will automatically rebuild and redeploy your site!

