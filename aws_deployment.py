"""
AWS deployment configuration for Outvier platform
"""
import os
from pathlib import Path

# Build paths inside the project like this: BASE_DIR / 'subdir'.
BASE_DIR = Path(__file__).resolve().parent

# AWS Configuration
AWS_ACCESS_KEY_ID = os.environ.get('AWS_ACCESS_KEY_ID')
AWS_SECRET_ACCESS_KEY = os.environ.get('AWS_SECRET_ACCESS_KEY')
AWS_STORAGE_BUCKET_NAME = os.environ.get('AWS_STORAGE_BUCKET_NAME', 'outvier-platform')
AWS_S3_REGION_NAME = os.environ.get('AWS_S3_REGION_NAME', 'us-east-1')
AWS_S3_CUSTOM_DOMAIN = f'{AWS_STORAGE_BUCKET_NAME}.s3.amazonaws.com'

# Static files (CSS, JavaScript, Images)
STATICFILES_STORAGE = 'storages.backends.s3boto3.S3Boto3Storage'
STATIC_URL = f'https://{AWS_S3_CUSTOM_DOMAIN}/static/'

# Media files
DEFAULT_FILE_STORAGE = 'storages.backends.s3boto3.S3Boto3Storage'
MEDIA_URL = f'https://{AWS_S3_CUSTOM_DOMAIN}/media/'

# Email Configuration for AWS SES
EMAIL_BACKEND = 'django.core.mail.backends.smtp.EmailBackend'
EMAIL_HOST = 'email-smtp.us-east-1.amazonaws.com'
EMAIL_PORT = 587
EMAIL_USE_TLS = True
EMAIL_HOST_USER = os.environ.get('AWS_SES_ACCESS_KEY_ID')
EMAIL_HOST_PASSWORD = os.environ.get('AWS_SES_SECRET_ACCESS_KEY')

# Database Configuration for AWS RDS
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': os.environ.get('DB_NAME', 'outvier_db'),
        'USER': os.environ.get('DB_USER', 'outvier_user'),
        'PASSWORD': os.environ.get('DB_PASSWORD'),
        'HOST': os.environ.get('DB_HOST', 'outvier-db.cluster-xyz.us-east-1.rds.amazonaws.com'),
        'PORT': os.environ.get('DB_PORT', '5432'),
    }
}

# Redis Configuration for AWS ElastiCache
CACHES = {
    'default': {
        'BACKEND': 'django_redis.cache.RedisCache',
        'LOCATION': os.environ.get('REDIS_URL', 'redis://outvier-cache.xyz.cache.amazonaws.com:6379/1'),
        'OPTIONS': {
            'CLIENT_CLASS': 'django_redis.client.DefaultClient',
        }
    }
}

# Celery Configuration for AWS
CELERY_BROKER_URL = os.environ.get('CELERY_BROKER_URL', 'redis://outvier-cache.xyz.cache.amazonaws.com:6379/0')
CELERY_RESULT_BACKEND = os.environ.get('CELERY_RESULT_BACKEND', 'redis://outvier-cache.xyz.cache.amazonaws.com:6379/0')

# Security Settings for Production
SECURE_BROWSER_XSS_FILTER = True
SECURE_CONTENT_TYPE_NOSNIFF = True
X_FRAME_OPTIONS = 'DENY'
SECURE_HSTS_SECONDS = 31536000
SECURE_HSTS_INCLUDE_SUBDOMAINS = True
SECURE_HSTS_PRELOAD = True
SECURE_SSL_REDIRECT = True
SESSION_COOKIE_SECURE = True
CSRF_COOKIE_SECURE = True

# Allowed Hosts for Production
ALLOWED_HOSTS = [
    'outvier-platform.herokuapp.com',
    'outvier.com',
    'www.outvier.com',
    'api.outvier.com',
    'outvier-backend.herokuapp.com',
]

# CORS Settings for Production
CORS_ALLOWED_ORIGINS = [
    "https://outvier.com",
    "https://www.outvier.com",
    "https://api.outvier.com",
    "https://outvier-platform.herokuapp.com",
]

# Logging Configuration for AWS CloudWatch
LOGGING = {
    'version': 1,
    'disable_existing_loggers': False,
    'formatters': {
        'verbose': {
            'format': '{levelname} {asctime} {module} {process:d} {thread:d} {message}',
            'style': '{',
        },
        'simple': {
            'format': '{levelname} {message}',
            'style': '{',
        },
    },
    'handlers': {
        'console': {
            'level': 'INFO',
            'class': 'logging.StreamHandler',
            'formatter': 'verbose',
        },
        'file': {
            'level': 'ERROR',
            'class': 'logging.FileHandler',
            'filename': '/var/log/outvier/django.log',
            'formatter': 'verbose',
        },
    },
    'root': {
        'handlers': ['console', 'file'],
        'level': 'INFO',
    },
    'loggers': {
        'django': {
            'handlers': ['console', 'file'],
            'level': 'INFO',
            'propagate': False,
        },
        'outvier': {
            'handlers': ['console', 'file'],
            'level': 'INFO',
            'propagate': False,
        },
    },
}

# AWS SNS Configuration for Push Notifications
AWS_SNS_ACCESS_KEY_ID = os.environ.get('AWS_SNS_ACCESS_KEY_ID')
AWS_SNS_SECRET_ACCESS_KEY = os.environ.get('AWS_SNS_SECRET_ACCESS_KEY')
AWS_SNS_REGION_NAME = os.environ.get('AWS_SNS_REGION_NAME', 'us-east-1')

# AWS CloudFront Configuration
AWS_CLOUDFRONT_DOMAIN = os.environ.get('AWS_CLOUDFRONT_DOMAIN', 'd1234567890.cloudfront.net')
AWS_S3_CUSTOM_DOMAIN = AWS_CLOUDFRONT_DOMAIN

# Mobile App Configuration
MOBILE_APP_CONFIG = {
    'APP_NAME': 'Outvier',
    'APP_VERSION': '1.0.0',
    'MIN_VERSION': '1.0.0',
    'API_VERSION': 'v1',
    'SUPPORTED_PLATFORMS': ['ios', 'android'],
    'PUSH_NOTIFICATION_ENABLED': True,
    'ANALYTICS_ENABLED': True,
}

# App Store Configuration
APP_STORE_CONFIG = {
    'IOS_APP_ID': os.environ.get('IOS_APP_ID'),
    'ANDROID_PACKAGE_NAME': os.environ.get('ANDROID_PACKAGE_NAME', 'com.outvier.app'),
    'APP_STORE_URL': os.environ.get('APP_STORE_URL'),
    'PLAY_STORE_URL': os.environ.get('PLAY_STORE_URL'),
}

# Deployment Environment
DEPLOYMENT_ENV = os.environ.get('DEPLOYMENT_ENV', 'production')
DEBUG = DEPLOYMENT_ENV != 'production'

