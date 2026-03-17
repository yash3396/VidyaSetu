# VidyaSetu Deployment Guide

## Deployment Options

### Option 1: Deploy on VPS (Recommended)
### Option 2: Deploy on Heroku
### Option 3: Deploy on Railway
### Option 4: Deploy on Render
### Option 5: Deploy using Docker

---

## Option 1: VPS Deployment (DigitalOcean, AWS, Linode, etc.)

### Prerequisites
- Ubuntu 20.04+ VPS
- Domain name (optional but recommended)
- SSH access to server

### Step 1: Connect to Your Server
```bash
ssh root@your-server-ip
```

### Step 2: Update System
```bash
sudo apt update
sudo apt upgrade -y
```

### Step 3: Install Node.js
```bash
# Install Node.js 18.x
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs

# Verify installation
node --version
npm --version
```

### Step 4: Install PM2 (Process Manager)
```bash
sudo npm install -g pm2
```

### Step 5: Clone Your Project
```bash
cd /var/www
git clone https://github.com/yourusername/vidyasetu.git
cd vidyasetu
```

Or upload your project files using SCP:
```bash
# From your local machine
scp -r /path/to/mirotalk-master root@your-server-ip:/var/www/vidyasetu
```

### Step 6: Install Dependencies
```bash
npm install
```

### Step 7: Configure Environment
```bash
# Copy template
cp .env.template .env

# Edit configuration
nano .env
```

Set these values:
```env
SERVER_HOST=0.0.0.0
SERVER_PORT=3000
SERVER_URL=https://yourdomain.com
```

### Step 8: Start with PM2
```bash
pm2 start app/src/server.js --name vidyasetu
pm2 save
pm2 startup
```

### Step 9: Install Nginx (Reverse Proxy)
```bash
sudo apt install nginx -y
```

### Step 10: Configure Nginx
```bash
sudo nano /etc/nginx/sites-available/vidyasetu
```

Add this configuration:
```nginx
server {
    listen 80;
    server_name yourdomain.com www.yourdomain.com;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

Enable the site:
```bash
sudo ln -s /etc/nginx/sites-available/vidyasetu /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx
```

### Step 11: Install SSL Certificate (Let's Encrypt)
```bash
sudo apt install certbot python3-certbot-nginx -y
sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com
```

### Step 12: Configure Firewall
```bash
sudo ufw allow 22
sudo ufw allow 80
sudo ufw allow 443
sudo ufw enable
```

### Step 13: Verify Deployment
```bash
pm2 status
pm2 logs vidyasetu
```

Visit: `https://yourdomain.com`

---

## Option 2: Heroku Deployment

### Step 1: Install Heroku CLI
```bash
# Download from: https://devcenter.heroku.com/articles/heroku-cli
```

### Step 2: Login to Heroku
```bash
heroku login
```

### Step 3: Create Heroku App
```bash
cd /path/to/your/project
heroku create vidyasetu-app
```

### Step 4: Add Procfile
Create `Procfile` in project root:
```
web: node app/src/server.js
```

### Step 5: Set Environment Variables
```bash
heroku config:set SERVER_HOST=0.0.0.0
heroku config:set SERVER_PORT=$PORT
```

### Step 6: Deploy
```bash
git add .
git commit -m "Deploy to Heroku"
git push heroku main
```

### Step 7: Open App
```bash
heroku open
```

---

## Option 3: Railway Deployment

### Step 1: Go to Railway.app
Visit: https://railway.app

### Step 2: Create New Project
- Click "New Project"
- Select "Deploy from GitHub repo"
- Connect your repository

### Step 3: Configure
Railway will auto-detect Node.js and deploy automatically.

Set environment variables in Railway dashboard:
- `SERVER_HOST`: 0.0.0.0
- `SERVER_PORT`: $PORT

### Step 4: Get URL
Railway will provide a URL like: `vidyasetu.up.railway.app`

---

## Option 4: Render Deployment

### Step 1: Go to Render.com
Visit: https://render.com

### Step 2: Create Web Service
- Click "New +"
- Select "Web Service"
- Connect GitHub repository

### Step 3: Configure
- **Name**: vidyasetu
- **Environment**: Node
- **Build Command**: `npm install`
- **Start Command**: `node app/src/server.js`

### Step 4: Environment Variables
Add in Render dashboard:
- `SERVER_HOST`: 0.0.0.0
- `SERVER_PORT`: 10000

### Step 5: Deploy
Click "Create Web Service"

---

## Option 5: Docker Deployment

### Step 1: Build Docker Image
```bash
docker build -t vidyasetu:latest .
```

### Step 2: Run Container
```bash
docker run -d \
  --name vidyasetu \
  -p 3000:3000 \
  -e SERVER_HOST=0.0.0.0 \
  -e SERVER_PORT=3000 \
  vidyasetu:latest
```

### Step 3: Using Docker Compose
```bash
docker-compose up -d
```

---

## Post-Deployment Checklist

### 1. Test All Features
- [ ] Join as Teacher
- [ ] Join as Student
- [ ] Video/Audio working
- [ ] Screen sharing working
- [ ] Chat working
- [ ] Take Roll Call button visible (teacher only)
- [ ] Download attendance (CSV/TXT)

### 2. Configure TURN Server (For Better Connectivity)
Edit `.env`:
```env
TURN_ENABLED=true
TURN_URLS=turn:your-turn-server.com:3478
TURN_USERNAME=username
TURN_PASSWORD=password
```

### 3. Set Up Monitoring
```bash
# PM2 monitoring
pm2 install pm2-logrotate
pm2 set pm2-logrotate:max_size 10M
pm2 set pm2-logrotate:retain 7
```

### 4. Enable Auto-Restart on Reboot
```bash
pm2 startup
pm2 save
```

### 5. Set Up Backups
```bash
# Backup script
#!/bin/bash
tar -czf /backup/vidyasetu-$(date +%Y%m%d).tar.gz /var/www/vidyasetu
```

---

## Troubleshooting

### Issue: Port Already in Use
```bash
# Find process using port 3000
sudo lsof -i :3000
# Kill process
sudo kill -9 <PID>
```

### Issue: PM2 Not Starting
```bash
pm2 delete vidyasetu
pm2 start app/src/server.js --name vidyasetu
pm2 logs vidyasetu
```

### Issue: Nginx Not Working
```bash
sudo nginx -t
sudo systemctl status nginx
sudo systemctl restart nginx
```

### Issue: SSL Certificate Error
```bash
sudo certbot renew --dry-run
sudo certbot certificates
```

---

## Performance Optimization

### 1. Enable Gzip Compression (Nginx)
Add to nginx config:
```nginx
gzip on;
gzip_vary on;
gzip_min_length 1024;
gzip_types text/plain text/css text/xml text/javascript application/javascript application/xml+rss application/json;
```

### 2. Set Up CDN (Optional)
Use Cloudflare for:
- DDoS protection
- CDN caching
- SSL/TLS

### 3. Database Optimization (If using)
- Enable connection pooling
- Add indexes
- Regular backups

---

## Security Best Practices

### 1. Keep System Updated
```bash
sudo apt update && sudo apt upgrade -y
```

### 2. Configure Firewall
```bash
sudo ufw status
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw enable
```

### 3. Disable Root Login
```bash
sudo nano /etc/ssh/sshd_config
# Set: PermitRootLogin no
sudo systemctl restart sshd
```

### 4. Install Fail2Ban
```bash
sudo apt install fail2ban -y
sudo systemctl enable fail2ban
sudo systemctl start fail2ban
```

---

## Monitoring & Logs

### View PM2 Logs
```bash
pm2 logs vidyasetu
pm2 logs vidyasetu --lines 100
```

### View Nginx Logs
```bash
sudo tail -f /var/log/nginx/access.log
sudo tail -f /var/log/nginx/error.log
```

### Monitor System Resources
```bash
pm2 monit
htop
```

---

## Scaling

### Horizontal Scaling (Multiple Instances)
```bash
pm2 start app/src/server.js -i max --name vidyasetu
```

### Load Balancer (Nginx)
```nginx
upstream vidyasetu_backend {
    server localhost:3000;
    server localhost:3001;
    server localhost:3002;
}

server {
    location / {
        proxy_pass http://vidyasetu_backend;
    }
}
```

---

## Quick Commands Reference

```bash
# Start
pm2 start vidyasetu

# Stop
pm2 stop vidyasetu

# Restart
pm2 restart vidyasetu

# Delete
pm2 delete vidyasetu

# View logs
pm2 logs vidyasetu

# Monitor
pm2 monit

# List all processes
pm2 list

# Save current state
pm2 save
```

---

## Support & Resources

- **Documentation**: Check project README.md
- **Issues**: GitHub Issues
- **Community**: Discord/Forum links

---

## Estimated Costs

### VPS Hosting
- **DigitalOcean**: $5-10/month (Basic Droplet)
- **AWS EC2**: $5-15/month (t2.micro/t3.small)
- **Linode**: $5-10/month

### Free Options
- **Heroku**: Free tier (with limitations)
- **Railway**: $5 credit/month free
- **Render**: Free tier available

### Domain
- **Namecheap/GoDaddy**: $10-15/year

---

## Next Steps

1. Choose deployment option
2. Follow step-by-step guide
3. Test all features
4. Configure domain & SSL
5. Set up monitoring
6. Enable backups
7. Go live! 🚀

Good luck with your deployment!
