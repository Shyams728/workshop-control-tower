# Workshop Control Tower - Deployment Guide

Complete guide for deploying the Workshop Control Tower application in various environments.

## 📋 Table of Contents

1. [Prerequisites](#prerequisites)
2. [Development Setup](#development-setup)
3. [Production Deployment](#production-deployment)
4. [Docker Deployment](#docker-deployment)
5. [Cloud Deployment](#cloud-deployment)
6. [Monitoring & Maintenance](#monitoring--maintenance)
7. [Troubleshooting](#troubleshooting)

---

## Prerequisites

### System Requirements

**Minimum:**
- 2 CPU cores
- 4GB RAM
- 20GB disk space
- Ubuntu 20.04+ / CentOS 8+ / Windows Server 2019+

**Recommended:**
- 4+ CPU cores
- 8GB+ RAM
- 50GB SSD storage
- Ubuntu 22.04 LTS

### Software Requirements

- Python 3.9 or higher
- MySQL 5.7+ or 8.0+
- Git (for version control)
- Modern web browser

---

## Development Setup

### Quick Start (5 minutes)

```bash
# 1. Clone/extract the application
cd workshop-control-tower

# 2. Run automated deployment script
chmod +x deploy.sh
./deploy.sh

# 3. Configure database
cp .env.example .env
# Edit .env with your settings

# 4. Setup database
mysql -u root -p -e "CREATE DATABASE workshop;"
mysql -u root -p workshop < database_schema.sql
mysql -u root -p workshop < sample_data.sql

# 5. Activate virtual environment
source venv/bin/activate

# 6. Run application
streamlit run app.py
```

### Manual Setup

```bash
# 1. Create virtual environment
python3 -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# 2. Install dependencies
pip install -r requirements.txt

# 3. Configure environment
cp .env.example .env
nano .env  # Edit with your settings

# 4. Run application
streamlit run app.py
```

### Database Setup

```bash
# Connect to MySQL
mysql -u root -p

# Create database and user
CREATE DATABASE workshop CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'workshop_user'@'localhost' IDENTIFIED BY 'secure_password';
GRANT ALL PRIVILEGES ON workshop.* TO 'workshop_user'@'localhost';
FLUSH PRIVILEGES;

# Import schema
USE workshop;
SOURCE database_schema.sql;

# Import sample data (optional)
SOURCE sample_data.sql;

# Verify
SHOW TABLES;
SELECT COUNT(*) FROM job;
```

---

## Production Deployment

### Option 1: Systemd Service (Linux)

**Step 1: Prepare Application**

```bash
# Create application directory
sudo mkdir -p /opt/workshop-control-tower
sudo chown $USER:$USER /opt/workshop-control-tower

# Copy application files
cp -r * /opt/workshop-control-tower/

# Setup virtual environment
cd /opt/workshop-control-tower
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

**Step 2: Configure Service**

```bash
# Copy service file
sudo cp workshop-app.service /etc/systemd/system/

# Edit service file if needed
sudo nano /etc/systemd/system/workshop-app.service

# Update paths and user in service file
```

**Step 3: Start Service**

```bash
# Reload systemd
sudo systemctl daemon-reload

# Enable service
sudo systemctl enable workshop-app

# Start service
sudo systemctl start workshop-app

# Check status
sudo systemctl status workshop-app

# View logs
sudo journalctl -u workshop-app -f
```

### Option 2: Nginx Reverse Proxy

**Step 1: Install Nginx**

```bash
sudo apt update
sudo apt install nginx
```

**Step 2: Configure Nginx**

```bash
# Copy configuration
sudo cp nginx.conf /etc/nginx/sites-available/workshop

# Create symbolic link
sudo ln -s /etc/nginx/sites-available/workshop /etc/nginx/sites-enabled/

# Test configuration
sudo nginx -t

# Restart Nginx
sudo systemctl restart nginx
```

**Step 3: SSL Setup (Let's Encrypt)**

```bash
# Install Certbot
sudo apt install certbot python3-certbot-nginx

# Obtain certificate
sudo certbot --nginx -d workshop.yourcompany.com

# Auto-renewal (already configured by certbot)
sudo certbot renew --dry-run
```

### Option 3: Apache Reverse Proxy

```bash
# Enable required modules
sudo a2enmod proxy
sudo a2enmod proxy_http
sudo a2enmod proxy_wstunnel
sudo a2enmod ssl

# Create configuration
sudo nano /etc/apache2/sites-available/workshop.conf
```

Add:
```apache
<VirtualHost *:80>
    ServerName workshop.yourcompany.com
    
    ProxyPreserveHost On
    ProxyPass / http://127.0.0.1:8501/
    ProxyPassReverse / http://127.0.0.1:8501/
    
    RewriteEngine on
    RewriteCond %{HTTP:Upgrade} websocket [NC]
    RewriteCond %{HTTP:Connection} upgrade [NC]
    RewriteRule ^/?(.*) "ws://127.0.0.1:8501/$1" [P,L]
</VirtualHost>
```

Enable and restart:
```bash
sudo a2ensite workshop
sudo systemctl restart apache2
```

---

## Docker Deployment

### Quick Start with Docker Compose

```bash
# 1. Ensure Docker and Docker Compose are installed
docker --version
docker-compose --version

# 2. Configure environment
cp .env.example .env
nano .env  # Update settings

# 3. Build and start services
docker-compose up -d

# 4. Check status
docker-compose ps

# 5. View logs
docker-compose logs -f streamlit

# 6. Access application
# Open browser: http://localhost:8501
```

### Individual Docker Commands

```bash
# Build image
docker build -t workshop-control-tower:latest .

# Run MySQL container
docker run -d \
  --name workshop_mysql \
  -e MYSQL_ROOT_PASSWORD=workshop123 \
  -e MYSQL_DATABASE=workshop \
  -p 3306:3306 \
  -v mysql_data:/var/lib/mysql \
  mysql:8.0

# Run Streamlit container
docker run -d \
  --name workshop_streamlit \
  --link workshop_mysql:mysql \
  -e DB_HOST=mysql \
  -e DB_USER=root \
  -e DB_PASSWORD=workshop123 \
  -e DB_NAME=workshop \
  -p 8501:8501 \
  workshop-control-tower:latest

# View logs
docker logs -f workshop_streamlit

# Stop containers
docker stop workshop_streamlit workshop_mysql

# Remove containers
docker rm workshop_streamlit workshop_mysql
```

### Docker Compose Management

```bash
# Start services
docker-compose up -d

# Stop services
docker-compose down

# Restart services
docker-compose restart

# View logs
docker-compose logs -f

# Scale Streamlit instances (load balancing)
docker-compose up -d --scale streamlit=3

# Update and rebuild
docker-compose down
docker-compose build
docker-compose up -d

# Database backup
docker exec workshop_mysql mysqldump -u root -p workshop > backup.sql

# Database restore
docker exec -i workshop_mysql mysql -u root -p workshop < backup.sql
```

---

## Cloud Deployment

### AWS EC2

**Step 1: Launch EC2 Instance**

- AMI: Ubuntu 22.04 LTS
- Instance Type: t3.medium (2 vCPU, 4GB RAM)
- Storage: 30GB gp3
- Security Group: Allow ports 22, 80, 443, 8501

**Step 2: Install Dependencies**

```bash
# SSH into instance
ssh -i your-key.pem ubuntu@your-ec2-ip

# Update system
sudo apt update && sudo apt upgrade -y

# Install Python
sudo apt install python3 python3-pip python3-venv -y

# Install MySQL
sudo apt install mysql-server -y

# Install Nginx
sudo apt install nginx -y
```

**Step 3: Deploy Application**

```bash
# Clone/upload application
git clone your-repo-url workshop-control-tower
# OR
scp -r workshop-control-tower ubuntu@your-ec2-ip:/home/ubuntu/

# Follow production deployment steps
cd workshop-control-tower
./deploy.sh
```

### AWS RDS (Managed MySQL)

```bash
# Update .env with RDS endpoint
DB_HOST=your-rds-endpoint.rds.amazonaws.com
DB_PORT=3306
DB_USER=admin
DB_PASSWORD=your-secure-password
DB_NAME=workshop
```

### Google Cloud Platform

```bash
# Create Compute Engine instance
gcloud compute instances create workshop-app \
  --image-family=ubuntu-2204-lts \
  --image-project=ubuntu-os-cloud \
  --machine-type=n1-standard-2 \
  --boot-disk-size=30GB

# SSH and deploy
gcloud compute ssh workshop-app
# Follow deployment steps
```

### Microsoft Azure

```bash
# Create VM
az vm create \
  --resource-group workshop-rg \
  --name workshop-vm \
  --image UbuntuLTS \
  --size Standard_B2s \
  --admin-username azureuser \
  --generate-ssh-keys

# SSH and deploy
az vm list-ip-addresses
ssh azureuser@<public-ip>
```

---

## Monitoring & Maintenance

### Application Monitoring

**Streamlit Health Check:**

```bash
# Check if app is running
curl http://localhost:8501/_stcore/health

# Monitor logs
tail -f logs/workshop_app.log

# System resource usage
htop
# OR
docker stats  # For Docker deployment
```

**Setup Monitoring Tools:**

```bash
# Install Prometheus
# Install Grafana
# Configure dashboards for:
# - Application uptime
# - Response times
# - Error rates
# - Database query performance
# - System resources
```

### Database Maintenance

**Regular Backups:**

```bash
# Daily backup script
#!/bin/bash
BACKUP_DIR="/backups/mysql"
DATE=$(date +%Y%m%d_%H%M%S)
mysqldump -u root -p workshop > $BACKUP_DIR/workshop_$DATE.sql
find $BACKUP_DIR -name "*.sql" -mtime +7 -delete

# Add to crontab
0 2 * * * /path/to/backup_script.sh
```

**Optimize Tables:**

```sql
-- Monthly optimization
USE workshop;
ANALYZE TABLE job, job_state_log, job_cost, failure_event;
OPTIMIZE TABLE job, job_state_log, job_cost;
```

**Monitor Performance:**

```sql
-- Check slow queries
SHOW PROCESSLIST;

-- Enable slow query log
SET GLOBAL slow_query_log = 'ON';
SET GLOBAL long_query_time = 2;

-- View slow queries
SELECT * FROM mysql.slow_log ORDER BY start_time DESC LIMIT 10;
```

### Application Updates

```bash
# Backup before update
sudo systemctl stop workshop-app
cp -r /opt/workshop-control-tower /opt/workshop-control-tower.backup

# Pull updates
cd /opt/workshop-control-tower
git pull

# Update dependencies
source venv/bin/activate
pip install -r requirements.txt --upgrade

# Restart service
sudo systemctl start workshop-app

# Verify
sudo systemctl status workshop-app
```

---

## Troubleshooting

### Common Issues

**Issue: Cannot connect to database**

```bash
# Check MySQL is running
sudo systemctl status mysql

# Test connection
mysql -h localhost -u root -p

# Verify credentials in .env
cat .env | grep DB_

# Check MySQL user permissions
mysql -u root -p
> SHOW GRANTS FOR 'workshop_user'@'localhost';
```

**Issue: Port 8501 already in use**

```bash
# Find process using port
sudo lsof -i :8501

# Kill process
sudo kill -9 <PID>

# OR change port in config
streamlit run app.py --server.port=8502
```

**Issue: Slow page load**

```bash
# Clear Streamlit cache
streamlit cache clear

# Check database query performance
# Add indexes to frequently queried columns

# Increase server resources
# Check with: htop or top
```

**Issue: Docker container exits**

```bash
# View container logs
docker logs workshop_streamlit

# Check environment variables
docker exec workshop_streamlit env

# Restart container
docker restart workshop_streamlit
```

### Performance Tuning

**Streamlit Configuration (.streamlit/config.toml):**

```toml
[server]
port = 8501
headless = true
maxUploadSize = 200
enableCORS = false

[browser]
gatherUsageStats = false

[runner]
fastReruns = true
magicEnabled = true

[client]
showErrorDetails = true
```

**MySQL Tuning (my.cnf):**

```ini
[mysqld]
max_connections = 200
innodb_buffer_pool_size = 2G
innodb_log_file_size = 512M
query_cache_size = 64M
tmp_table_size = 128M
max_heap_table_size = 128M
```

### Log Locations

```bash
# Application logs
/opt/workshop-control-tower/logs/workshop_app.log

# Systemd service logs
sudo journalctl -u workshop-app -f

# Nginx logs
/var/log/nginx/workshop_access.log
/var/log/nginx/workshop_error.log

# MySQL logs
/var/log/mysql/error.log
/var/log/mysql/slow.log

# Docker logs
docker logs workshop_streamlit
```

---

## Security Checklist

- [ ] Change default passwords
- [ ] Enable HTTPS/SSL
- [ ] Configure firewall (ufw/iptables)
- [ ] Regular security updates
- [ ] Database backup strategy
- [ ] Implement rate limiting
- [ ] Enable audit logging
- [ ] Restrict database access
- [ ] Use environment variables for secrets
- [ ] Regular vulnerability scanning

---

For additional support, contact: analytics-support@company.com
