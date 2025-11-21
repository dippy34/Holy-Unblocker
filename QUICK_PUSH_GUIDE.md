# Quick Guide: Push to GitHub (2 Methods)

## Method 1: Using GitHub Desktop (EASIEST - No Git Installation Needed!)

1. **Download GitHub Desktop:**
   - Go to: https://desktop.github.com/
   - Install and sign in with your GitHub account

2. **Create Repository on GitHub:**
   - Go to https://github.com/new
   - Name: `holy-unblocker` (or any name)
   - **Don't** check "Initialize with README"
   - Click "Create repository"

3. **Push with GitHub Desktop:**
   - Open GitHub Desktop
   - Click "File" → "Add Local Repository"
   - Browse to: `C:\Users\learnwell\Holy-Unblocker\Holy-Unblocker-master`
   - Click "Publish repository"
   - Choose your repository name
   - Click "Publish Repository"
   - Done! ✅

## Method 2: Using Git Command Line

### Step 1: Install Git
- Download: https://git-scm.com/download/win
- Install with default options
- Restart PowerShell

### Step 2: Create GitHub Repository
- Go to https://github.com/new
- Name: `holy-unblocker`
- **Don't** initialize with README
- Click "Create repository"

### Step 3: Run the Push Script

Open PowerShell in the project folder and run:

```powershell
cd "C:\Users\learnwell\Holy-Unblocker\Holy-Unblocker-master"
.\push-to-github.ps1 -GitHubUsername "YOUR_USERNAME" -RepositoryName "holy-unblocker"
```

**Replace:**
- `YOUR_USERNAME` with your actual GitHub username
- `holy-unblocker` with your repository name

### Or Manual Git Commands:

```powershell
cd "C:\Users\learnwell\Holy-Unblocker\Holy-Unblocker-master"

# Initialize git
git init
git branch -M main

# Add files
git add .

# Commit
git commit -m "Initial commit - Holy Unblocker with Railway config"

# Add remote (replace YOUR_USERNAME and REPO_NAME)
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git

# Push
git push -u origin main
```

## Method 3: Upload via GitHub Web Interface (If Git Not Available)

1. Go to https://github.com/new
2. Create repository (don't initialize)
3. Click "uploading an existing file"
4. Drag and drop all files from `C:\Users\learnwell\Holy-Unblocker\Holy-Unblocker-master`
5. Commit changes

**Note:** This method doesn't preserve git history, but works if you can't install Git.

## After Pushing to GitHub

1. Go to https://railway.app
2. Sign up/login
3. Click "New Project" → "Deploy from GitHub repo"
4. Select your repository
5. Railway will auto-deploy!

## Need Help?

- **GitHub Desktop** is the easiest option - no command line needed!
- The `push-to-github.ps1` script automates everything once Git is installed
- Check `GITHUB_RAILWAY_SETUP.md` for detailed instructions

