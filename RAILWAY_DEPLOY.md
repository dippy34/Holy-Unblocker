# Railway Deployment Guide - Complete Setup

## Why Railway Only is Perfect

✅ **Single platform** - Frontend and backend together (no separation needed)  
✅ **No branding** on custom domains  
✅ **Minimal wake delays** (especially on paid plan)  
✅ **Native WebSocket support** - Required for proxy backends  
✅ **Automatic SSL** - HTTPS out of the box  
✅ **Easy custom domain** setup  
✅ **Auto-deploys** from GitHub  

## Step-by-Step Railway Deployment

### 1. Fork the Repository

1. Go to https://github.com/QuiteAFancyEmerald/Holy-Unblocker
2. Click "Fork" (top right)
3. This creates your own copy to deploy

### 2. Deploy to Railway

1. Go to https://railway.app
2. Sign up (free account available)
3. Click **"New Project"**
4. Select **"Deploy from GitHub repo"**
5. Authorize Railway to access your GitHub
6. Select your forked **Holy-Unblocker** repository
7. Railway will automatically:
   - Detect it's a Node.js project
   - Install dependencies (`npm run fresh-install`)
   - Start the server (`npm start`)

### 3. Configure Environment (Optional)

Railway will auto-detect the PORT, but you can set custom environment variables:

1. Go to your project → **"Variables"** tab
2. Add if needed:
   - `NODE_ENV=production` (for production mode)
   - `PORT` (Railway sets this automatically)

### 4. Add Custom Domain

1. In your Railway project, go to **"Settings"** tab
2. Scroll to **"Networking"** section
3. Click **"Add Domain"**
4. Enter your custom domain (e.g., `proxy.yourdomain.com`)
5. Railway will show you DNS records:
   - **Type**: `CNAME`
   - **Name**: `proxy` (or `@` for root)
   - **Value**: `your-app.up.railway.app`

### 5. Configure DNS

1. Go to your domain registrar (Cloudflare, Namecheap, GoDaddy, etc.)
2. Add the CNAME record Railway provided:
   - **Type**: CNAME
   - **Name**: `proxy` (or leave blank for root domain)
   - **Value**: `your-app.up.railway.app`
   - **TTL**: 3600 (or auto)
3. Wait 5-60 minutes for DNS propagation

### 6. SSL Certificate

- Railway **automatically provisions** SSL certificates via Let's Encrypt
- Your site will be HTTPS automatically once DNS propagates
- No manual SSL setup needed!

### 7. Access Your Site

- **Railway URL**: `https://your-app.up.railway.app` (immediate)
- **Custom Domain**: `https://proxy.yourdomain.com` (after DNS propagates)

## Railway Pricing

### Free Tier ($5 credit/month)
- Usually enough for low-medium traffic
- May have occasional cold starts (wake delays)
- **No branding on custom domains** ✅

### Hobby Plan ($5/month)
- No wake delays
- Better performance
- Priority support
- **Recommended for production use**

### Pro Plan ($20/month)
- For high traffic sites
- Best performance
- Advanced features

## Configuration Tips

### Update config.json (Optional)

You can customize the app by editing `config.json`:

```json
{
  "title": "Your Site Name",
  "host": "0.0.0.0",
  "pathname": "/",
  "production": true,
  "usingSEO": true
}
```

After editing, commit and push - Railway auto-deploys!

### Production Branch (Recommended)

For better filter evasion, use the production branch:

1. In Railway project → **Settings** → **Source**
2. Change branch from `master` to `v6.3_production` (or latest production branch)
3. Railway will redeploy automatically

## Monitoring & Logs

- **Logs**: View real-time logs in Railway dashboard
- **Metrics**: See CPU, memory, network usage
- **Deployments**: Track all deployments and rollback if needed

## Troubleshooting

### Site shows "Application Error"
- Check logs in Railway dashboard
- Verify `npm run fresh-install` completed successfully
- Ensure PORT environment variable is set (Railway does this automatically)

### Custom domain not working
- Wait for DNS propagation (can take up to 48 hours, usually 5-60 min)
- Verify CNAME record is correct
- Check Railway shows domain as "Active"

### Wake delays on free tier
- Upgrade to Hobby plan ($5/month) for no delays
- Or use a VPS for zero delays (Oracle Cloud free tier)

## That's It!

Railway handles everything:
- ✅ Building your app
- ✅ Running the server
- ✅ SSL certificates
- ✅ Custom domains
- ✅ Auto-deployments from GitHub

Your Holy Unblocker site will be live with your custom domain, no branding, and minimal wake delays!

