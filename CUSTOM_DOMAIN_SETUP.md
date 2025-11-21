# Custom Domain Setup Guide

## The Challenge: Vercel + Railway Architecture

**Why Vercel + Railway won't work well for Holy Unblocker:**

1. **WebSocket Requirements**: The proxy backends (Scramjet, Ultraviolet, Rammerhead) need **direct WebSocket connections** from the browser
2. **Same-Origin Policy**: The frontend JavaScript expects to connect to proxies on the same domain
3. **Wisp Protocol**: Uses custom transport protocols that require direct server connections
4. **CORS Issues**: Separating frontend/backend would require complex CORS and proxy configurations

**Bottom line**: This app is designed as a **monolithic application** where frontend and backend must be on the same domain.

## Best Solution: Railway with Custom Domain

Railway is your best option because:
- ✅ **No branding** on custom domains (unlike Render's free tier)
- ✅ **No wake-up delays** on paid plans (or minimal on free tier)
- ✅ **Full control** over your domain
- ✅ **Supports WebSockets** natively
- ✅ **Easy custom domain setup**

### Railway Setup Steps:

1. **Deploy to Railway:**
   - Go to https://railway.app
   - Sign up (free tier available)
   - Click "New Project" → "Deploy from GitHub repo"
   - Connect your fork of Holy-Unblocker
   - Railway auto-detects Node.js and deploys

2. **Add Custom Domain:**
   - In your Railway project, go to "Settings" → "Networking"
   - Click "Add Domain"
   - Enter your custom domain (e.g., `proxy.yourdomain.com`)
   - Railway will give you DNS records to add:
     - **Type**: `CNAME`
     - **Name**: `proxy` (or `@` for root domain)
     - **Value**: `your-app.up.railway.app`

3. **Configure DNS:**
   - Go to your domain registrar (Cloudflare, Namecheap, etc.)
   - Add the CNAME record Railway provided
   - Wait for DNS propagation (5-60 minutes)

4. **SSL Certificate:**
   - Railway automatically provisions SSL certificates via Let's Encrypt
   - Your site will be HTTPS automatically

5. **Update Config (Optional):**
   - Edit `config.json` if needed
   - Railway will auto-redeploy on git push

### Railway Pricing:

- **Free Tier**: $5 credit/month (usually enough for low traffic)
- **Hobby Plan**: $5/month (no wake delays, better performance)
- **Pro Plan**: $20/month (for higher traffic)

**Free tier note**: Railway's free tier may have occasional cold starts, but much less than Render.

## Alternative: VPS Solution (Best Performance)

For the **best performance** and **no wake delays ever**, use a VPS:

### Recommended VPS Providers:

1. **Oracle Cloud (FREE Forever):**
   - 2 ARM cores, 12GB RAM free forever
   - Perfect for Holy Unblocker
   - Setup guide in README

2. **DigitalOcean ($6/month):**
   - Reliable, good performance
   - Easy setup

3. **Linode/Akamai ($5/month):**
   - Good alternative

### VPS Setup:

1. **Create VPS instance** (Ubuntu 22.04 recommended)
2. **Install Node.js 20.x:**
   ```bash
   curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
   sudo apt-get install -y nodejs
   ```
3. **Clone and setup:**
   ```bash
   git clone https://github.com/QuiteAFancyEmerald/Holy-Unblocker.git
   cd Holy-Unblocker
   npm run fresh-install
   npm start
   ```
4. **Use PM2 for process management:**
   ```bash
   npm install -g pm2
   pm2 start npm --name "holy-unblocker" -- start
   pm2 save
   pm2 startup
   ```
5. **Point your domain** to VPS IP via A record
6. **Setup Nginx reverse proxy** (optional, for better performance)
7. **Setup SSL** with Let's Encrypt/Certbot

## Why Not Separate Frontend/Backend?

If you really want to try Vercel + Railway, here's what you'd need to do (not recommended):

### Complex Setup Required:

1. **Extract static files** from `views/` to Vercel
2. **Modify all JavaScript** to point API calls to Railway backend
3. **Configure CORS** on Railway to allow Vercel domain
4. **Handle WebSocket connections** - this is the hardest part:
   - WebSockets can't easily proxy through Vercel
   - You'd need to modify the proxy clients to connect directly to Railway
   - This breaks the same-origin security model
5. **Update all asset paths** to use absolute URLs

**Result**: Significant code changes, potential security issues, and likely broken functionality.

## Recommendation

**Use Railway with your custom domain.** It's the simplest solution that:
- Works out of the box
- Has no branding on custom domains
- Minimal wake delays (especially on paid plan)
- Full control
- Native WebSocket support

## Quick Railway Deploy

1. Fork the repo on GitHub
2. Go to https://railway.app/new
3. Select "Deploy from GitHub repo"
4. Choose your fork
5. Add custom domain in settings
6. Done!

Your site will be live at your custom domain with no Railway branding.

