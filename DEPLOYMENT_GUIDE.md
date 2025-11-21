# Deployment Guide for Holy Unblocker

## Why Not Vercel?

Vercel is designed for:
- Static sites (React, Next.js static exports)
- Serverless functions (short-lived, stateless)

Holy Unblocker needs:
- Long-running server process
- WebSocket connections
- Persistent connections for proxy functionality

**Vercel won't work well for this application.**

## Best Options to Preview Your Site

### Option 1: Render (Recommended - FREE)

1. Go to https://render.com and sign up (free account)
2. Click "New +" → "Web Service"
3. Connect your GitHub account (or use the repo URL)
4. Use these settings:
   - **Repository**: `https://github.com/QuiteAFancyEmerald/Holy-Unblocker` (or your fork)
   - **Branch**: `master` or `v6.3_production` (production branch recommended)
   - **Root Directory**: (leave empty)
   - **Environment**: `Node`
   - **Build Command**: `npm run fresh-install`
   - **Start Command**: `npm start`
   - **Plan**: Free

5. Click "Create Web Service"
6. Render will build and deploy your site
7. You'll get a URL like: `https://your-app-name.onrender.com`

### Option 2: Railway (Also FREE tier)

1. Go to https://railway.app and sign up
2. Click "New Project" → "Deploy from GitHub repo"
3. Select or fork the Holy-Unblocker repository
4. Railway will auto-detect it's a Node.js app
5. It will automatically deploy and give you a URL

### Option 3: Local Preview (Requires Node.js)

If you want to preview locally:

1. **Install Node.js** from https://nodejs.org/ (version 20.x recommended)
2. Open terminal in the project directory:
   ```powershell
   cd "C:\Users\learnwell\Holy-Unblocker\Holy-Unblocker-master"
   npm run fresh-install
   npm start
   ```
3. The server will start on `http://localhost:8080` (or the port in config.json)
4. Open that URL in your browser

### Option 4: GitHub Codespaces (FREE for students/personal use)

1. Fork the repository on GitHub
2. Go to https://github.com/codespaces
3. Create a new Codespace from your fork
4. Run `npm run fresh-install && npm start`
5. Make the port public and access via the ports tab

## Quick Deploy Buttons

The repository already has deploy buttons in the README. You can use:

- **Render**: https://render.com/deploy?repo=https://github.com/QuiteAFancyEmerald/Holy-Unblocker
- **Koyeb**: Free tier available
- **Fly.io**: Free tier available

## What Your Site Will Look Like

Based on the README, your site will have:
- A modern web proxy interface
- Support for browsing blocked websites
- Game library
- Settings menu with customization options
- Support for Tor/Onion sites
- Multiple proxy backends (Scramjet, Ultraviolet, Rammerhead)

Preview images are available in the GitHub repository.

## Next Steps

1. Choose one of the deployment options above
2. Deploy your site
3. Share the URL to preview it
4. Customize the `config.json` file if needed

