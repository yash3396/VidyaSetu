# VidyaSetu Deployment Checklist

## Pre-Deployment

- [ ] All features tested locally
- [ ] Server/hosting account ready
- [ ] Domain name purchased (optional)
- [ ] SSL certificate plan (Let's Encrypt recommended)
- [ ] Backup of current code

---

## Quick Deployment (Choose One)

### Option A: VPS (Recommended for Production)
- [ ] Ubuntu 20.04+ server ready
- [ ] SSH access configured
- [ ] Run `deploy-vps.sh` script
- [ ] Upload project files
- [ ] Install dependencies: `npm install`
- [ ] Configure `.env` file
- [ ] Start with PM2: `pm2 start app/src/server.js --name vidyasetu`
- [ ] Configure Nginx reverse proxy
- [ ] Install SSL certificate: `sudo certbot --nginx`
- [ ] Test: Visit your domain

### Option B: Heroku (Quick & Easy)
- [ ] Install Heroku CLI
- [ ] Login: `heroku login`
- [ ] Create app: `heroku create vidyasetu-app`
- [ ] Add Procfile: `web: node app/src/server.js`
- [ ] Deploy: `git push heroku main`
- [ ] Test: `heroku open`

### Option C: Railway (Modern & Simple)
- [ ] Go to railway.app
- [ ] Connect GitHub repository
- [ ] Auto-deploy enabled
- [ ] Configure environment variables
- [ ] Test: Visit provided URL

### Option D: Docker
- [ ] Build: `docker build -t vidyasetu .`
- [ ] Run: `docker run -d -p 3000:3000 vidyasetu`
- [ ] Or use: `docker-compose up -d`

---

## Configuration

- [ ] Set `SERVER_HOST=0.0.0.0`
- [ ] Set `SERVER_PORT` (3000 or platform-specific)
- [ ] Set `SERVER_URL` to your domain
- [ ] Configure TURN server (optional but recommended)
- [ ] Set up email notifications (if needed)

---

## Post-Deployment Testing

### Basic Tests
- [ ] Homepage loads
- [ ] Can create a room
- [ ] Join as Teacher works
- [ ] Join as Student works
- [ ] Role selection visible on join page

### Teacher Features
- [ ] Teacher sees "Take Roll Call" button (📋 icon in toolbar)
- [ ] Can click "Take Roll Call"
- [ ] CSV download works
- [ ] TXT download works
- [ ] Attendance file has correct data
- [ ] Mute All button visible
- [ ] Lock Room button visible
- [ ] Eject Everyone button visible

### Student Features
- [ ] Student does NOT see "Take Roll Call" button
- [ ] Student does NOT see Mute All button
- [ ] Student does NOT see Lock Room button
- [ ] Student does NOT see Eject Everyone button

### WebRTC Features
- [ ] Video streaming works
- [ ] Audio streaming works
- [ ] Screen sharing works
- [ ] Chat works
- [ ] File sharing works
- [ ] Multiple participants can join
- [ ] Peer-to-peer connection established

### UI/UX
- [ ] "VidyaSetu" branding correct (no duplicate text)
- [ ] Footer removed (no social icons/sponsor buttons)
- [ ] Spacing looks good
- [ ] Mobile responsive
- [ ] All buttons visible and working

---

## Security

- [ ] Firewall configured (ports 22, 80, 443)
- [ ] SSL certificate installed (HTTPS)
- [ ] Root login disabled
- [ ] Fail2Ban installed (optional)
- [ ] Regular backups configured
- [ ] Environment variables secured

---

## Monitoring

- [ ] PM2 monitoring active: `pm2 monit`
- [ ] Logs accessible: `pm2 logs vidyasetu`
- [ ] Auto-restart on crash: `pm2 startup`
- [ ] Log rotation configured
- [ ] Uptime monitoring (optional: UptimeRobot)

---

## Performance

- [ ] Gzip compression enabled (Nginx)
- [ ] CDN configured (optional: Cloudflare)
- [ ] Caching headers set
- [ ] Static files optimized
- [ ] Database indexed (if using)

---

## Documentation

- [ ] Update README with deployment URL
- [ ] Document any custom configurations
- [ ] Share credentials securely (if team project)
- [ ] Create user guide (optional)

---

## Go Live!

- [ ] Announce to users
- [ ] Share URL
- [ ] Monitor for first 24 hours
- [ ] Collect feedback
- [ ] Fix any issues

---

## Maintenance Schedule

### Daily
- [ ] Check PM2 status: `pm2 status`
- [ ] Review logs: `pm2 logs vidyasetu --lines 50`

### Weekly
- [ ] Check disk space: `df -h`
- [ ] Review error logs
- [ ] Test all features

### Monthly
- [ ] Update system: `sudo apt update && sudo apt upgrade`
- [ ] Update Node packages: `npm update`
- [ ] Renew SSL (auto with Let's Encrypt)
- [ ] Review analytics/usage

---

## Emergency Contacts

- **Hosting Support**: [Your hosting provider]
- **Domain Registrar**: [Your domain provider]
- **Developer**: [Your contact]

---

## Quick Commands

```bash
# Check status
pm2 status

# View logs
pm2 logs vidyasetu

# Restart
pm2 restart vidyasetu

# Stop
pm2 stop vidyasetu

# Check Nginx
sudo systemctl status nginx

# Restart Nginx
sudo systemctl restart nginx

# Check SSL
sudo certbot certificates

# Renew SSL
sudo certbot renew
```

---

## Rollback Plan

If something goes wrong:

1. **Stop current deployment**
   ```bash
   pm2 stop vidyasetu
   ```

2. **Restore backup**
   ```bash
   cd /var/www
   mv vidyasetu vidyasetu-broken
   tar -xzf vidyasetu-backup.tar.gz
   ```

3. **Restart**
   ```bash
   cd vidyasetu
   pm2 start app/src/server.js --name vidyasetu
   ```

---

## Success Criteria

✅ Application accessible via domain  
✅ HTTPS working  
✅ All features functional  
✅ Teacher/Student roles working  
✅ Attendance feature working  
✅ No console errors  
✅ Mobile responsive  
✅ Performance acceptable  
✅ Monitoring active  

---

## Deployment Complete! 🎉

Your VidyaSetu platform is now live!

**Next Steps:**
1. Share the URL with users
2. Monitor usage and performance
3. Collect feedback
4. Plan future updates

**Support:**
- Check DEPLOYMENT_GUIDE.md for detailed instructions
- Review logs regularly
- Keep system updated
