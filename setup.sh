#!/bin/bash
set -e

echo "🏥 Medical Inventory Forecasting System Setup"
echo "=============================================="

if ! command -v docker &> /dev/null; then
    echo "❌ Docker not installed"
    exit 1
fi

echo "🔧 Setting up environment..."
if [ ! -f .env ]; then
    cp .env.example .env
fi

echo "🏗️ Building images..."
docker-compose build --parallel

echo "🚀 Starting services..."
docker-compose up -d

echo "⏳ Waiting for services..."
sleep 20

echo "🏥 Checking health..."
curl -f http://localhost:8000/health || exit 1

echo "✅ Setup completed!"
echo "📊 Dashboard: http://localhost"
echo "📚 API: http://localhost:8000/docs"