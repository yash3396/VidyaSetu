#!/bin/bash

# VidyaSetu VPS Deployment Script
# Run this on your Ubuntu VPS

echo "================================"
echo "VidyaSetu Deployment Script"
echo "================================"
echo ""

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo -e "${RED}Please run as root (use sudo)${NC}"
    exit 1
fi

echo -e "${GREEN}Step 1: Updating system...${NC}"
apt update && apt upgrade -y

echo -e "${GREEN}Step 2: Installing Node.js 18.x...${NC}"
curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
apt install -y nodejs

echo -e "${GREEN}Step 3: Installing PM2...${NC}"
npm install -g pm2

echo -e "${GREEN}Step 4: Installing Nginx...${NC}"
apt install -y nginx

echo -e "${GREEN}Step 5: Installing Certbot...${NC}"
apt install -y certbot python3-certbot-nginx

echo -e "${GREEN}Step 6: Creating project directory...${NC}"
mkdir -p /var/www/vidyasetu

echo ""
echo -e "${YELLOW}Manual steps required:${NC}"
echo "1. Upload your project files to: /var/www/vidyasetu"
echo "2. Run: cd /var/www/vidyasetu && npm install"
echo "3. Configure .env file"
echo "4. Run: pm2 start app/src/server.js --name vidyasetu"
echo "5. Configure Nginx (see DEPLOYMENT_GUIDE.md)"
echo "6. Run: sudo certbot --nginx -d yourdomain.com"
echo ""

echo -e "${GREEN}Step 7: Configuring firewall...${NC}"
ufw allow 22
ufw allow 80
ufw allow 443
ufw --force enable

echo ""
echo -e "${GREEN}Installation complete!${NC}"
echo ""
echo "Next steps:"
echo "1. Upload your project to /var/www/vidyasetu"
echo "2. cd /var/www/vidyasetu"
echo "3. npm install"
echo "4. cp .env.template .env"
echo "5. nano .env (configure your settings)"
echo "6. pm2 start app/src/server.js --name vidyasetu"
echo "7. pm2 save"
echo "8. pm2 startup"
echo ""
echo "For detailed instructions, see DEPLOYMENT_GUIDE.md"
