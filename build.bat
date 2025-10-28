@echo off
REM Outvier Platform Build Script for Windows
REM This script builds the Django backend for production

echo.
echo 🔨 Building Outvier Platform...
echo.

REM Check if we're in the right directory
if not exist "manage.py" (
    echo ❌ Error: manage.py not found
    echo Please run this script from the backend directory
    exit /b 1
)

REM Create logs directory
if not exist "logs" (
    echo 📁 Creating logs directory...
    mkdir logs
)

REM Create media directories
if not exist "media" (
    echo 📁 Creating media directories...
    mkdir media\avatars
    mkdir media\achievements
    mkdir media\projects\covers
    mkdir media\events\covers
)

REM Install dependencies
echo 📦 Installing Python dependencies...
pip install -r requirements.txt

REM Make migrations
echo 🔄 Creating database migrations...
python manage.py makemigrations

REM Apply migrations
echo 🗄️  Applying database migrations...
python manage.py migrate

REM Collect static files
echo 📦 Collecting static files...
python manage.py collectstatic --noinput

REM Create superuser (optional)
echo.
echo 👤 Create superuser (optional)?
set /p create_su="Create superuser? (y/n): "
if /i "%create_su%"=="y" (
    python manage.py createsuperuser
)

echo.
echo ✅ Build completed successfully!
echo.
echo 📋 Next steps:
echo   1. Start the development server: python manage.py runserver
echo   2. Start Celery worker: celery -A dnc worker -l info
echo   3. Start Celery beat: celery -A dnc beat -l info
echo.
echo 🚀 Ready to run!
echo.

pause

