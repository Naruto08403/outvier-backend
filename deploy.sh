#!/bin/bash

# Outvier Platform Deployment Script
# This script deploys the Outvier platform to AWS

set -e

echo "🚀 Starting Outvier Platform Deployment..."

# Check if required environment variables are set
if [ -z "$AWS_ACCESS_KEY_ID" ] || [ -z "$AWS_SECRET_ACCESS_KEY" ]; then
    echo "❌ Error: AWS credentials not set"
    echo "Please set AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY environment variables"
    exit 1
fi

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Error: Docker is not running"
    echo "Please start Docker and try again"
    exit 1
fi

# Load environment variables
if [ -f ".env.production" ]; then
    echo "📋 Loading production environment variables..."
    export $(cat .env.production | grep -v '^#' | xargs)
else
    echo "⚠️  Warning: .env.production file not found"
    echo "Please create .env.production file with required environment variables"
    exit 1
fi

# Build and start services
echo "🔨 Building Docker images..."
docker-compose -f docker-compose.production.yml build

echo "🚀 Starting services..."
docker-compose -f docker-compose.production.yml up -d

# Wait for database to be ready
echo "⏳ Waiting for database to be ready..."
sleep 30

# Run database migrations
echo "🗄️  Running database migrations..."
docker-compose -f docker-compose.production.yml exec web python manage.py migrate

# Create superuser if it doesn't exist
echo "👤 Creating superuser..."
docker-compose -f docker-compose.production.yml exec web python manage.py shell -c "
from django.contrib.auth import get_user_model
User = get_user_model()
if not User.objects.filter(username='admin').exists():
    User.objects.create_superuser('admin', 'admin@outvier.com', 'admin123')
    print('Superuser created: admin/admin123')
else:
    print('Superuser already exists')
"

# Collect static files
echo "📁 Collecting static files..."
docker-compose -f docker-compose.production.yml exec web python manage.py collectstatic --noinput

# Create initial data
echo "🌱 Creating initial data..."
docker-compose -f docker-compose.production.yml exec web python manage.py shell -c "
from apps.users.models import Skill
from apps.outvier.models import NotificationPreference

# Create default skills
skills = [
    'Python', 'JavaScript', 'React', 'Django', 'Node.js', 'AWS', 'Docker',
    'Machine Learning', 'Data Science', 'Web Development', 'Mobile Development',
    'UI/UX Design', 'Project Management', 'Leadership', 'Communication'
]

for skill_name in skills:
    skill, created = Skill.objects.get_or_create(name=skill_name, defaults={'category': 'Technical'})
    if created:
        print(f'Created skill: {skill_name}')

print('Initial data created successfully')
"

# Setup Celery periodic tasks
echo "⏰ Setting up Celery periodic tasks..."
docker-compose -f docker-compose.production.yml exec web python manage.py shell -c "
from django_celery_beat.models import PeriodicTask, CrontabSchedule
import json

# Create goal reminder task
schedule, created = CrontabSchedule.objects.get_or_create(
    hour=9,
    minute=0,
    day_of_week='*',
    day_of_month='*',
    month_of_year='*',
)

task, created = PeriodicTask.objects.get_or_create(
    name='Send Goal Reminders',
    defaults={
        'task': 'apps.outvier.tasks.send_goal_reminders',
        'crontab': schedule,
        'enabled': True,
    }
)

# Create event reminder task
schedule_events, created = CrontabSchedule.objects.get_or_create(
    hour=8,
    minute=0,
    day_of_week='*',
    day_of_month='*',
    month_of_year='*',
)

task_events, created = PeriodicTask.objects.get_or_create(
    name='Send Event Reminders',
    defaults={
        'task': 'apps.outvier.tasks.send_event_reminders',
        'crontab': schedule_events,
        'enabled': True,
    }
)

print('Celery periodic tasks created successfully')
"

# Health check
echo "🏥 Performing health check..."
sleep 10

if curl -f http://localhost:8000/health/ > /dev/null 2>&1; then
    echo "✅ Health check passed"
else
    echo "❌ Health check failed"
    echo "Checking logs..."
    docker-compose -f docker-compose.production.yml logs web
    exit 1
fi

# Display deployment information
echo ""
echo "🎉 Deployment completed successfully!"
echo ""
echo "📊 Deployment Information:"
echo "  - Web Application: http://localhost:8000"
echo "  - Admin Panel: http://localhost:8000/admin/"
echo "  - API Documentation: http://localhost:8000/api/docs/"
echo "  - Health Check: http://localhost:8000/health/"
echo ""
echo "🔑 Admin Credentials:"
echo "  - Username: admin"
echo "  - Password: admin123"
echo ""
echo "📱 Mobile App Configuration:"
echo "  - API Base URL: http://localhost:8000/api/"
echo "  - WebSocket URL: ws://localhost:8000/ws/"
echo ""
echo "🚀 Next Steps:"
echo "  1. Update DNS records to point to your server"
echo "  2. Configure SSL certificates"
echo "  3. Set up monitoring and logging"
echo "  4. Deploy mobile apps to app stores"
echo ""
echo "📚 Documentation:"
echo "  - API Documentation: http://localhost:8000/api/docs/"
echo "  - Admin Guide: http://localhost:8000/admin/"
echo ""
echo "🔧 Management Commands:"
echo "  - View logs: docker-compose -f docker-compose.production.yml logs"
echo "  - Restart services: docker-compose -f docker-compose.production.yml restart"
echo "  - Stop services: docker-compose -f docker-compose.production.yml down"
echo ""
echo "Happy coding! 🚀"
