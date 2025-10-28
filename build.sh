#!/bin/bash

# Outvier Platform Build Script
# This script builds the Django backend for production

set -e

echo "🔨 Building Outvier Platform..."

# Check if we're in the right directory
if [ ! -f "manage.py" ]; then
    echo "❌ Error: manage.py not found"
    echo "Please run this script from the backend directory"
    exit 1
fi

# Create logs directory
if [ ! -d "logs" ]; then
    echo "📁 Creating logs directory..."
    mkdir -p logs
fi

# Create media directories
if [ ! -d "media" ]; then
    echo "📁 Creating media directories..."
    mkdir -p media/avatars
    mkdir -p media/achievements
    mkdir -p media/projects/covers
    mkdir -p media/events/covers
fi

# Install dependencies
echo "📦 Installing Python dependencies..."
pip install -r requirements.txt

# Make migrations
echo "🔄 Creating database migrations..."
python manage.py makemigrations

# Apply migrations
echo "🗄️  Applying database migrations..."
python manage.py migrate

# Collect static files
echo "📦 Collecting static files..."
python manage.py collectstatic --noinput

# Create superuser (optional)
echo "👤 Create superuser (optional)?"
read -p "Create superuser? (y/n): " create_su
if [ "$create_su" = "y" ] || [ "$create_su" = "Y" ]; then
    python manage.py createsuperuser
fi

echo "✅ Build completed successfully!"
echo ""
echo "📋 Next steps:"
echo "  1. Start the development server: python manage.py runserver"
echo "  2. Start Celery worker: celery -A dnc worker -l info"
echo "  3. Start Celery beat: celery -A dnc beat -l info"
echo ""
echo "🚀 Ready to run!"

