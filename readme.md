# Medical Inventory Forecasting System

A production-ready medical inventory forecasting service with modern web dashboard, built with FastAPI, PostgreSQL/TimescaleDB, and ARIMA time series forecasting.

## 🌟 New: Modern Web Dashboard

This system now includes a comprehensive web dashboard built with Streamlit, providing:

- **📊 Real-time Analytics**: Interactive charts and visualizations
- **📦 Inventory Management**: Easy inventory tracking and management
- **🔮 Forecasting Interface**: Visual forecast generation and analysis
- **📁 Data Import Tools**: Drag-and-drop CSV import with validation
- **⚙️ Admin Panel**: Complete system administration interface
- **📱 Responsive Design**: Works on desktop, tablet, and mobile

### Dashboard Features

| Page | Description |
|------|-------------|
| 📊 **Dashboard** | System overview, key metrics, recent activity |
| 📦 **Inventory** | Current stock levels, add inventory, stock analysis |
| 📈 **Analytics** | Usage trends, patterns, performance metrics |
| 📁 **Data Import** | CSV upload, file management, import history |
| 🔮 **Forecasting** | Generate forecasts, model training, performance |
| ⚙️ **Admin** | System management, user management, maintenance |

## Quick Start

### Prerequisites

- Docker and docker-compose
- Git

### Installation

1. **Clone and initialize**
```bash
git clone <repository-url>
cd medical-inventory-forecasting
make init
```

2. **Access the system**
- **Dashboard**: http://localhost
- **API Documentation**: http://localhost/api/docs

3. **Run demo**
```bash
make demo
```

## System Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│  Web Dashboard  │    │   FastAPI API   │    │  PostgreSQL +   │
│   (Streamlit)   │────│                 │────│   TimescaleDB   │
│                 │    │  • REST API     │    │                 │
│ • Analytics     │    │  • Forecasting  │    │ • Time-series   │
│ • Management    │    │  • Data Import  │    │ • Persistence   │
│ • Admin Panel   │    │  • Model Train  │    │                 │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │                        │                        │
         └────────────────────────┼────────────────────────┘
                                  │
                        ┌─────────────────┐
                        │     Nginx       │
                        │  Reverse Proxy  │
                        │                 │
                        │ • Dashboard: /  │
                        │ • API: /api/    │
                        └─────────────────┘
```

## Dashboard Usage

### 1. Dashboard Overview
The main dashboard provides:
- **System Health**: Real-time status of all services
- **Key Metrics**: Total drugs, inventory levels, usage statistics
- **Recent Activity**: Latest imports, forecasts, and system events
- **Quick Actions**: One-click access to common tasks

### 2. Inventory Management
- **Current Stock**: View all inventory with status indicators
- **Add Inventory**: Simple form to add new stock batches
- **Stock Analysis**: Visual analysis of stock levels and distribution
- **Search & Filter**: Advanced filtering and search capabilities

### 3. Usage Analytics
- **Usage Trends**: Interactive time-series charts
- **Pattern Analysis**: Weekly, daily, and hourly usage patterns
- **Performance Metrics**: Model accuracy and system performance
- **Detailed Reports**: Exportable reports in multiple formats

### 4. Data Import
- **CSV Upload**: Drag-and-drop interface with preview
- **File Validation**: Real-time validation with error reporting
- **Import History**: Track all imports with success/failure status
- **Help & Examples**: Built-in documentation and sample files

### 5. Forecasting
- **Visual Forecasts**: Interactive forecast charts with confidence intervals
- **Model Training**: Easy model training for single or multiple drugs
- **Performance Analysis**: Model accuracy metrics and comparisons
- **Settings**: Configure training parameters and schedules

### 6. Admin Panel
- **System Overview**: Resource usage, health checks, and metrics
- **User Management**: Add, edit, and manage user accounts
- **Database Management**: Backup, restore, and maintenance tools
- **Monitoring**: Real-time system monitoring and alerts

## Dashboard Configuration

### Environment Variables

```env
# Dashboard settings
API_URL=http://api:8000
ADMIN_TOKEN=your_secret_admin_token_here
DASHBOARD_TITLE=Medical Inventory Forecasting

# Optional customization
REFRESH_INTERVAL=30
CHART_REFRESH_INTERVAL=60
```

### Customization

The dashboard supports various customization options:

- **Branding**: Update logo and colors in `dashboard/assets/`
- **Charts**: Modify chart styles in `dashboard/components/charts.py`
- **Layout**: Customize page layouts in respective page files
- **Authentication**: Implement custom auth in `components/utils.py`

## Development

### Dashboard Development

1. **Local development**
```bash
make dashboard-dev
```

2. **Install dependencies**
```bash
pip install -r dashboard/requirements.txt
```

3. **File structure**
```
dashboard/
├── app.py                 # Main application
├── pages/                 # Dashboard pages
│   ├── 01_📊_Dashboard.py
│   ├── 02_📦_Inventory.py
│   ├── 03_📈_Analytics.py
│   ├── 04_📁_Data_Import.py
│   ├── 05_🔮_Forecasting.py
│   └── 06_⚙️_Admin.py
├── components/            # Reusable components
│   ├── api_client.py
│   ├── charts.py
│   ├── utils.py
│   └── metrics.py
└── assets/               # Static assets
    ├── style.css
    └── logo.png
```

### Adding New Features

1. **New Dashboard Page**
```python
# dashboard/pages/07_🆕_NewPage.py
import streamlit as st
from components.api_client import APIClient

st.title("🆕 New Feature")
# Your page content here
```

2. **New Chart Type**
```python
# In dashboard/components/charts.py
def create_new_chart_type(self, data, **kwargs):
    # Your chart implementation
    return fig
```

3. **New API Integration**
```python
# In dashboard/components/api_client.py
def new_api_method(self, params):
    return self._make_request("GET", "/new-endpoint", params=params)
```

## Deployment

### Production Deployment

For production, consider:

1. **Security**
- Use HTTPS with SSL certificates
- Implement proper authentication
- Set up rate limiting
- Configure CORS appropriately

2. **Performance**
- Use a proper reverse proxy (Nginx/Traefik)
- Enable caching for static assets
- Configure database connection pooling
- Set up monitoring and logging

3. **Scalability**
- Load balance multiple dashboard instances
- Use external session storage (Redis)
- Implement database read replicas
- Set up auto-scaling

### Example Production Setup

```yaml
# docker-compose.prod.yml
version: '3.9'
services:
  dashboard:
    image: your-registry/medical-inventory-dashboard:latest
    environment:
      - API_URL=https://api.yourcompany.com
      - ADMIN_TOKEN=${ADMIN_TOKEN}
    deploy:
      replicas: 3
      resources:
        limits:
          cpus: '1'
          memory: 1G
        reservations:
          cpus: '0.5'
          memory: 512M
```

## Troubleshooting

### Common Dashboard Issues

**Dashboard won't start**
```bash
# Check logs
docker-compose logs dashboard

# Verify API connectivity
curl http://localhost:8000/health
```

**Charts not loading**
```bash
# Check browser console for errors
# Verify data format in API responses
# Check chart component implementations
```

**Import failures**
```bash
# Verify CSV format
# Check file permissions
# Review import logs in dashboard
```

**Performance issues**
```bash
# Monitor resource usage
docker stats

# Check database performance
make check-health

# Review slow queries in admin panel
```

### Dashboard Performance Tips

1. **Caching**: Use `@st.cache_data` for expensive operations
2. **Pagination**: Limit large datasets with pagination
3. **Lazy Loading**: Load data only when needed
4. **Compression**: Enable Streamlit's compression features
5. **CDN**: Use CDN for static assets in production

## Support & Contributing

The dashboard is built with modern web technologies and follows best practices for data visualization and user experience. For issues or feature requests:

1. Check existing documentation
2. Review dashboard logs
3. Test with sample data
4. Open an issue with detailed information

## License

[Your license here]
```

## 19. Environment Configuration

**Update .env.example**:
```env
# Database Configuration
POSTGRES_DB=medical_inventory
POSTGRES_USER=postgres  
POSTGRES_PASSWORD=secure_password_here

# API Configuration
SECRET_ADMIN_TOKEN=your_secret_admin_token_here
DATABASE_URL=postgresql://postgres:secure_password_here@db:5432/medical_inventory

# Dashboard Configuration  
API_URL=http://api:8000
ADMIN_TOKEN=your_secret_admin_token_here
DASHBOARD_TITLE=Medical Inventory Forecasting Dashboard

# Optional Dashboard Settings
REFRESH_INTERVAL=30
CHART_REFRESH_INTERVAL=60

# Scheduling
RETRAIN_CRON=0 2 * * *  # Daily at 2 AM

# Development
DEBUG=false
LOG_LEVEL=INFO
```

## 20. Final Setup Script

**setup.sh**
```bash
#!/bin/bash

# Medical Inventory Forecasting System Setup Script

set -e

echo "🏥 Medical Inventory Forecasting System Setup"
echo "=============================================="

# Check prerequisites
echo "📋 Checking prerequisites..."

if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

echo "✅ Prerequisites check passed"

# Setup environment
echo "🔧 Setting up environment..."
if [ ! -f .env ]; then
    cp .env.example .env
    echo "✅ Environment file created"
else
    echo "⚠️  Environment file already exists"
fi

# Build images
echo "🏗️  Building Docker images..."
docker-compose build --parallel

# Start services
echo "🚀 Starting services..."
docker-compose up -d

# Wait for services
echo "⏳ Waiting for services to be ready..."
sleep 20

# Health check
echo "🏥 Checking system health..."
max_attempts=30
attempt=0

while [ $attempt -lt $max_attempts ]; do
    if curl -f -s http://localhost:8000/health > /dev/null 2>&1; then
        echo "✅ API service is healthy"
        break
    fi
    
    attempt=$((attempt + 1))
    echo "⏳ Waiting for API service... ($attempt/$max_attempts)"
    sleep 2
done

if [ $attempt -eq $max_attempts ]; then
    echo "❌ API service failed to start"
    docker-compose logs api
    exit 1
fi

# Check dashboard
dashboard_attempt=0
while [ $dashboard_attempt -lt $max_attempts ]; do
    if curl -f -s http://localhost:8501/_stcore/health > /dev/null 2>&1; then
        echo "✅ Dashboard service is healthy"
        break
    fi
    
    dashboard_attempt=$((dashboard_attempt + 1))
    echo "⏳ Waiting for dashboard service... ($dashboard_attempt/$max_attempts)"
    sleep 2
done

if [ $dashboard_attempt -eq $max_attempts ]; then
    echo "❌ Dashboard service failed to start"
    docker-compose logs dashboard
    exit 1
fi

# Import sample data
echo "📁 Importing sample data..."
if [ -f "data/example_usage.csv" ]; then
    curl -X POST "http://localhost:8000/admin/import-csv" \
        -H "X-ADMIN-TOKEN: changeme" \
        -F "file=@data/example_usage.csv" \
        -s > /dev/null && echo "✅ Sample usage data imported"
fi

if [ -f "data/example_drugs.csv" ]; then
    curl -X POST "http://localhost:8000/admin/import-csv" \
        -H "X-ADMIN-TOKEN: changeme" \
        -F "file=@data/example_drugs.csv" \
        -s > /dev/null && echo "✅ Sample drugs data imported"
fi

# Train initial models
echo "🤖 Training initial models..."
curl -X POST "http://localhost:8000/admin/train" \
    -H "X-ADMIN-TOKEN: changeme" \
    -s > /dev/null && echo "✅ Model training initiated"

echo ""
echo "🎉 Setup completed successfully!"
echo ""
echo "📊 Dashboard: http://localhost"
echo "📚 API Documentation: http://localhost:8000/docs"
echo "🔍 Health Check: http://localhost:8000/health"
echo ""
echo "🔐 Default admin token: changeme"
echo "⚠️  Remember to change the admin token in production!"
echo ""
echo "📖 Next steps:"
echo "   1. Visit the dashboard at http://localhost"
echo "   2. Explore the different sections"
echo "   3. Import your own data via the Data Import page"
echo "   4. Train models for your drugs"
echo "   5. Generate forecasts"
echo ""
echo "🆘 Troubleshooting:"
echo "   - Check logs: docker-compose logs"
echo "   - Restart services: docker-compose restart"
echo "   - View API docs: http://localhost:8000/docs"
echo ""
echo "Happy forecasting! 🔮"
```

Make the setup script executable:
```bash
chmod +x setup.sh
```

## Summary

The complete Medical Inventory Forecasting System now includes:

🏥 **Modern Web Dashboard**:
- **Interactive Analytics**: Real-time charts and visualizations
- **Inventory Management**: Easy stock tracking and management  
- **Forecasting Interface**: Visual forecast generation and analysis
- **Data Import Tools**: Drag-and-drop CSV import with validation
- **Admin Panel**: Complete system administration
- **Responsive Design**: Works on all devices

🔧 **Production Ready**:
- **Docker-first Architecture**: Complete system with one command
- **Reverse Proxy**: Nginx for unified access  
- **Health Checks**: Monitoring and alerting
- **Security**: Token-based authentication
- **Performance**: Optimized for production use

📊 **Key Features**:
- **TimescaleDB Integration**: Efficient time-series storage
- **ARIMA Forecasting**: Automated model training and predictions
- **CSV Import**: Multiple import methods with validation
- **Model Management**: Training, versioning, and performance tracking
- **RESTful API**: Complete FastAPI with OpenAPI documentation

The system is now ready for production deployment and provides a complete solution for medical inventory forecasting with a modern, intuitive interface for users of all technical levels.