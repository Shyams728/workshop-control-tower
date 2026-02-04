# Workshop Control Tower - Streamlit Application

Enterprise-grade workshop management system for mining machinery maintenance built with Streamlit and MySQL.

## 🎯 Features

### 📊 **Five Comprehensive Dashboards**

1. **Executive Dashboard** - Strategic KPIs and high-level metrics
   - Active jobs, MTTR, Fleet availability, YTD costs
   - Cost waterfall analysis
   - TAT trends and failure Pareto
   - Workshop throughput tracking

2. **Workshop Manager Dashboard** - Tactical operations control
   - Real-time state flow visualization (Sankey)
   - State aging heatmap
   - Bay utilization tracking
   - Bottleneck identification and analysis

3. **Bay Engineer Dashboard** - Job-level management
   - Active jobs list with priority filtering
   - Job details and progress tracking
   - SOP compliance monitoring
   - Task assignment and execution

4. **Reliability Dashboard** - Failure analysis and prediction
   - MTBF/MTTR metrics by component
   - Failure trend analysis
   - Reliability scatter plots
   - Predictive maintenance insights

5. **Cost Analysis Dashboard** - Financial performance
   - Cost breakdown by category
   - Variance analysis
   - Rework cost tracking
   - Top cost assets identification

## 🏗️ Architecture

```
workshop-control-tower/
├── app.py                      # Main Streamlit application
├── config/
│   └── settings.py            # Application configuration
├── utils/
│   ├── database.py            # Database connection manager
│   ├── auth.py                # Authentication & authorization
│   └── charts.py              # Plotly chart builders
├── pages/
│   ├── executive_dashboard.py
│   ├── workshop_manager.py
│   ├── bay_engineer.py
│   ├── reliability_dashboard.py
│   └── cost_analysis.py
├── requirements.txt           # Python dependencies
├── .env.example              # Environment variables template
└── README.md                 # This file
```

## 🚀 Quick Start

### Prerequisites

- Python 3.9 or higher
- MySQL 5.7+ or MySQL 8.0+
- 4GB RAM minimum
- Modern web browser (Chrome, Firefox, Edge)

### Installation

1. **Clone or download this repository**

```bash
cd workshop-control-tower
```

2. **Set up Python virtual environment** (recommended)

```bash
# Create virtual environment
python -m venv venv

# Activate virtual environment
# On Windows:
venv\Scripts\activate
# On Linux/Mac:
source venv/bin/activate
```

3. **Install dependencies**

```bash
pip install -r requirements.txt
```

4. **Set up MySQL database**

```bash
# Connect to MySQL
mysql -u root -p

# Create database
CREATE DATABASE workshop;

# Import schema
USE workshop;
SOURCE database_schema.sql;

# Import sample data (optional)
SOURCE sample_data.sql;
```

5. **Configure environment variables**

```bash
# Copy example env file
cp .env.example .env

# Edit .env with your database credentials
# Update DB_HOST, DB_PORT, DB_USER, DB_PASSWORD, DB_NAME
```

6. **Run the application**

```bash
streamlit run app.py
```

7. **Access the application**

Open your browser and navigate to: `http://localhost:8501`

**Demo Login:**
- Username: `DEMO`
- Password: (any value)

Or click "Demo Mode" button for instant access.

## 🔧 Configuration

### Database Connection

Edit `.env` file:

```env
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=your_password
DB_NAME=workshop
```

For remote MySQL server, update `DB_HOST` accordingly.

### Application Settings

In `config/settings.py`, you can customize:

- **Cache TTL**: Data refresh intervals
- **Page sizes**: Pagination limits
- **Color schemes**: Dashboard colors
- **Role permissions**: User access control
- **Refresh intervals**: Auto-refresh timings

## 📊 Dashboard Details

### Executive Dashboard
- **Refresh**: 5 minutes
- **Audience**: C-Suite, Plant Leadership
- **Key Metrics**: Active Jobs, MTTR, Fleet Availability, YTD Cost
- **Visualizations**: Waterfall, Line charts, Pareto, Gauge

### Workshop Manager Dashboard
- **Refresh**: 1 minute (near real-time)
- **Audience**: Workshop Manager, Operations
- **Key Features**: State flow, Bottleneck analysis, Bay utilization
- **Visualizations**: Sankey, Heatmap, Horizontal bars

### Bay Engineer Dashboard
- **Refresh**: 30 seconds
- **Audience**: Bay Engineers, Technicians
- **Key Features**: Active jobs, SOP compliance, Task tracking
- **Interface**: Job list with drill-down details

### Reliability Dashboard
- **Refresh**: 5 minutes
- **Audience**: Reliability Engineers
- **Key Metrics**: MTBF, MTTR, Failure rates
- **Visualizations**: Scatter plots, Trend lines, Tables

### Cost Analysis Dashboard
- **Refresh**: 5 minutes
- **Audience**: Finance, Management
- **Key Metrics**: Cost variance, Rework costs, Asset costs
- **Visualizations**: Pie charts, Bar charts, Tables

## 👥 User Roles & Permissions

The system supports role-based access control:

| Role | Dashboards | Permissions |
|------|-----------|------------|
| **Demo User** | All | Full access |
| **Workshop Manager** | All | Approve, Close jobs, Modify costs |
| **Bay Manager** | Workshop, Bay, Reliability | Approve, Close jobs |
| **Bay Engineer** | Bay, Reliability | Approve estimates |
| **Reliability Engineer** | Reliability, Executive | View all data |
| **QA Inspector** | Bay | View only |
| **Technician** | Bay | Own jobs only |

## 🎨 Customization

### Adding Custom Dashboards

1. Create new file in `pages/` directory
2. Implement `show()` function
3. Add to navigation in `app.py`
4. Update `pages/__init__.py`

Example:

```python
# pages/custom_dashboard.py
def show():
    st.markdown("### Custom Dashboard")
    # Your dashboard code here
```

### Customizing Charts

Modify `utils/charts.py` to:
- Change color schemes
- Adjust chart layouts
- Add new chart types
- Customize tooltips

### Database Queries

Add custom queries in `utils/database.py`:

```python
def get_custom_data(self) -> pd.DataFrame:
    query = """
    SELECT ...
    FROM ...
    WHERE ...
    """
    return self.get_dataframe(query)
```

## 🔒 Security

### Authentication

Currently implements basic authentication with demo mode. For production:

1. Implement password hashing (bcrypt recommended)
2. Add session management
3. Implement token-based authentication
4. Add multi-factor authentication (optional)

### Database Security

1. Use strong passwords
2. Limit database user privileges
3. Enable SSL for database connections
4. Regular backups

### Application Security

1. Keep dependencies updated
2. Implement HTTPS in production
3. Add rate limiting
4. Enable audit logging

## 📈 Performance Optimization

### Caching Strategy

- **Static data** (master tables): 1 hour cache
- **Real-time data** (active jobs): 1 minute cache
- **Dashboards**: Per-dashboard refresh intervals

### Database Optimization

1. Create indexes on frequently queried columns
2. Use query result caching
3. Implement pagination for large datasets
4. Regular ANALYZE TABLE for query optimizer

### Application Optimization

1. Lazy load heavy components
2. Use Streamlit's @st.cache_data decorator
3. Minimize database round trips
4. Optimize chart rendering

## 🚢 Deployment

### Option 1: Streamlit Cloud (Recommended for testing)

1. Push code to GitHub
2. Connect to Streamlit Cloud
3. Deploy with one click
4. Configure secrets for database

### Option 2: Docker

```dockerfile
FROM python:3.9-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt

COPY . .

EXPOSE 8501

CMD ["streamlit", "run", "app.py"]
```

Build and run:
```bash
docker build -t workshop-control-tower .
docker run -p 8501:8501 workshop-control-tower
```

### Option 3: Traditional Server

```bash
# Install on Ubuntu/Debian
sudo apt update
sudo apt install python3 python3-pip nginx

# Install app
pip3 install -r requirements.txt

# Run with systemd
sudo cp workshop-app.service /etc/systemd/system/
sudo systemctl enable workshop-app
sudo systemctl start workshop-app

# Configure nginx reverse proxy
sudo cp nginx.conf /etc/nginx/sites-available/workshop
sudo ln -s /etc/nginx/sites-available/workshop /etc/nginx/sites-enabled/
sudo systemctl restart nginx
```

## 📝 Troubleshooting

### Database Connection Issues

```bash
# Test MySQL connection
mysql -h localhost -u root -p workshop

# Check MySQL service
sudo systemctl status mysql

# Verify credentials in .env
```

### Streamlit Not Loading

```bash
# Clear cache
streamlit cache clear

# Check port availability
netstat -an | grep 8501

# Run in debug mode
streamlit run app.py --logger.level=debug
```

### Performance Issues

1. Check database query performance
2. Reduce cache TTL if data is stale
3. Increase page size limits
4. Monitor server resources

## 📚 Documentation

- **Database Schema**: See `database_schema.sql`
- **Sample Data**: See `sample_data.sql`
- **Quick Start Guide**: See `Quick_Start_Guide.md`
- **Dashboard Wireframes**: See `Dashboard_Wireframes.md`

## 🤝 Contributing

1. Fork the repository
2. Create feature branch
3. Make changes
4. Test thoroughly
5. Submit pull request

## 📄 License

Proprietary - Workshop Control Tower v2.0
Copyright © 2026 All rights reserved.

## 🆘 Support

For issues, questions, or feature requests:

- **Email**: analytics-support@company.com
- **Teams**: #workshop-analytics
- **Office Hours**: Wednesdays 2-4 PM IST

## 🎉 Acknowledgments

Built with:
- [Streamlit](https://streamlit.io/) - Web framework
- [Plotly](https://plotly.com/) - Interactive charts
- [MySQL](https://www.mysql.com/) - Database
- [Pandas](https://pandas.pydata.org/) - Data processing

---

**Version**: 2.0  
**Last Updated**: February 2026  
**Status**: Production Ready ✅
