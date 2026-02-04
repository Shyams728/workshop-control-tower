# 🚀 Workshop Control Tower - Quick Installation Guide

## ⚡ 5-Minute Quick Start

### Prerequisites
- Python 3.9+
- MySQL 5.7+ or 8.0+
- 4GB RAM minimum

### Step-by-Step Installation

#### 1️⃣ Database Setup (2 minutes)

```bash
# Connect to MySQL
mysql -u root -p

# Create database
CREATE DATABASE workshop CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

# Exit MySQL
EXIT;

# Import schema and sample data
mysql -u root -p workshop < database_schema.sql
mysql -u root -p workshop < sample_data.sql
```

#### 2️⃣ Application Setup (2 minutes)

```bash
# Run automated deployment
chmod +x deploy.sh
./deploy.sh

# OR manual setup:
python3 -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
```

#### 3️⃣ Configuration (1 minute)

```bash
# Copy environment template
cp .env.example .env

# Edit database credentials
nano .env
# Update: DB_HOST, DB_PORT, DB_USER, DB_PASSWORD, DB_NAME
```

#### 4️⃣ Launch Application

```bash
# Activate virtual environment (if not already active)
source venv/bin/activate

# Run Streamlit
streamlit run app.py

# Application will open at: http://localhost:8501
```

#### 5️⃣ Login

**Demo Mode (Instant Access):**
- Click "Demo Mode" button
- OR
- Username: `DEMO`
- Password: (anything)

**Real User Login:**
- Use employee code from database
- Password: (for demo, any non-empty value works)

---

## 🐳 Docker Quick Start (Alternative)

```bash
# 1. Configure environment
cp .env.example .env
nano .env

# 2. Start all services
docker-compose up -d

# 3. Access application
# Open: http://localhost:8501

# 4. View logs
docker-compose logs -f streamlit
```

---

## ✅ Verify Installation

1. ✓ Database has tables (should see ~30+ tables)
   ```bash
   mysql -u root -p workshop -e "SHOW TABLES;"
   ```

2. ✓ Sample data loaded (should see jobs)
   ```bash
   mysql -u root -p workshop -e "SELECT COUNT(*) FROM job;"
   ```

3. ✓ Application starts without errors
   ```bash
   streamlit run app.py
   ```

4. ✓ Can access dashboards (login and navigate)

---

## 🎯 What You Get

✅ **5 Production-Ready Dashboards:**
1. 📈 Executive Dashboard
2. 🎯 Workshop Manager Dashboard
3. 🔧 Bay Engineer Dashboard
4. ⚡ Reliability Dashboard
5. 💰 Cost Analysis Dashboard

✅ **Complete Features:**
- Real-time data visualization
- Interactive charts and graphs
- Role-based access control
- Auto-refresh capabilities
- Export functionality
- Mobile-responsive design

✅ **Production Deployment Options:**
- Systemd service
- Docker containers
- Nginx reverse proxy
- Cloud deployment ready

---

## 📚 Next Steps

1. **Customize for your data**
   - Update database with your actual data
   - Modify queries in `utils/database.py`
   - Adjust color schemes in `config/settings.py`

2. **Production deployment**
   - Follow `DEPLOYMENT.md` for detailed instructions
   - Set up SSL certificates
   - Configure backups
   - Enable monitoring

3. **User training**
   - Share access credentials
   - Conduct training sessions
   - Distribute documentation

---

## 🆘 Troubleshooting

**Problem: Can't connect to database**
```bash
# Solution: Check MySQL is running
sudo systemctl status mysql
# Verify credentials in .env file
```

**Problem: Port 8501 in use**
```bash
# Solution: Use different port
streamlit run app.py --server.port=8502
```

**Problem: Import errors**
```bash
# Solution: Ensure virtual environment is activated
source venv/bin/activate
pip install -r requirements.txt
```

---

## 📞 Support

- **Documentation:** See README.md and DEPLOYMENT.md
- **Email:** analytics-support@company.com
- **Issues:** Check PROJECT_SUMMARY.md for common solutions

---

**🎉 You're all set! Enjoy your Workshop Control Tower!**
