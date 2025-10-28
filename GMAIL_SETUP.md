# Gmail SMTP Setup Guide

This guide will help you configure Gmail SMTP to send emails from the Outvier platform.

## 📧 Gmail SMTP Configuration

### Step 1: Generate Gmail App Password

Gmail requires an "App Password" for third-party applications. Follow these steps:

1. **Enable 2-Step Verification** (if not already enabled):
   - Go to [Google Account Security](https://myaccount.google.com/security)
   - Scroll down to "2-Step Verification"
   - Click "Get started" and follow the prompts

2. **Generate App Password**:
   - Go to [App Passwords](https://myaccount.google.com/apppasswords)
   - Select "Mail" as the app
   - Select "Other (Custom name)" as the device
   - Enter "Outvier Platform" as the name
   - Click "Generate"
   - **Copy the 16-character password** (you'll need this for the environment variable)

### Step 2: Configure Environment Variables

Update your `.env` file in the backend directory with the following:

```env
# Gmail SMTP Configuration
EMAIL_BACKEND=django.core.mail.backends.smtp.EmailBackend
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USE_TLS=True
EMAIL_USE_SSL=False
EMAIL_HOST_USER=your-email@gmail.com
EMAIL_HOST_PASSWORD=your-16-character-app-password
DEFAULT_FROM_EMAIL=your-email@gmail.com
```

**Important Notes:**
- Replace `your-email@gmail.com` with your actual Gmail address
- Replace `your-16-character-app-password` with the app password you generated
- Make sure to keep your `.env` file secure and never commit it to version control

### Step 3: Test Email Configuration

Create a test script to verify email configuration:

```python
# test_email.py
from django.core.mail import send_mail
from dnc.settings import EMAIL_HOST_USER

send_mail(
    subject='Test Email from Outvier',
    message='This is a test email from the Outvier platform.',
    from_email=EMAIL_HOST_USER,
    recipient_list=['recipient@example.com'],
    fail_silently=False,
)
print("Email sent successfully!")
```

Run the test:
```bash
python manage.py shell < test_email.py
```

### Step 4: Configure Email Templates

The email service will automatically use the Gmail SMTP configuration from your environment variables. The email templates are located in:
- `backend/templates/emails/goal_created.html`
- `backend/templates/emails/goal_completed.html`
- `backend/templates/emails/goal_reminder.html`
- `backend/templates/emails/event_created.html`

### Step 5: Production Deployment

For production, update the `.env.production` file:

```env
# Production Gmail Configuration
EMAIL_BACKEND=django.core.mail.backends.smtp.EmailBackend
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USE_TLS=True
EMAIL_HOST_USER=production-email@gmail.com
EMAIL_HOST_PASSWORD=production-app-password
DEFAULT_FROM_EMAIL=production-email@gmail.com
```

## 🔒 Security Best Practices

1. **Never commit passwords to version control**
   - Keep `.env` files in `.gitignore`
   - Use environment variables for sensitive data

2. **Use separate email accounts**
   - Development: Use a test Gmail account
   - Production: Use a dedicated Gmail account for the platform

3. **Monitor email usage**
   - Check Gmail sent folder regularly
   - Monitor for failed deliveries
   - Use Django email logging

## 📊 Email Features

The Outvier platform uses Gmail SMTP for the following email notifications:

1. **Goal Notifications**
   - Goal creation confirmations
   - Goal completion congratulations
   - Goal deadline reminders

2. **Event Notifications**
   - New event announcements
   - Event reminders (24 hours, 1 hour)
   - Event registration confirmations

3. **Match Notifications**
   - New match found
   - Match acceptance/rejection

4. **System Notifications**
   - Weekly progress digests
   - Important updates

## 🐛 Troubleshooting

### Issue: Authentication Failed

**Error:** `smtplib.SMTPAuthenticationError: (535, '5.7.8 Username and Password not accepted')`

**Solution:**
- Make sure you're using an App Password, not your regular Gmail password
- Verify 2-Step Verification is enabled
- Regenerate the App Password if necessary

### Issue: TLS Connection Error

**Error:** `ssl.SSLError: [SSL: TLSV1_ALERT_ACCESS_DENIED]`

**Solution:**
- Set `EMAIL_USE_TLS=True` and `EMAIL_USE_SSL=False`
- Verify port 587 is not blocked by firewall
- Check Gmail "Less secure app access" is enabled (deprecated for app passwords)

### Issue: Email Not Sending

**Solution:**
- Check Django logs for specific error messages
- Verify environment variables are loaded correctly
- Test SMTP connection separately
- Check if recipient email is valid

## 📝 Code Examples

### Sending a Simple Email

```python
from django.core.mail import send_mail

send_mail(
    subject='Test Email',
    message='Hello from Outvier!',
    from_email=settings.EMAIL_HOST_USER,
    recipient_list=['user@example.com'],
)
```

### Sending HTML Email

```python
from django.core.mail import EmailMultiAlternatives

html_content = """
<h1>Hello from Outvier!</h1>
<p>This is an HTML email.</p>
"""

msg = EmailMultiAlternatives(
    subject='HTML Email',
    body='This is an HTML email.',
    from_email=settings.EMAIL_HOST_USER,
    to=['user@example.com'],
)
msg.attach_alternative(html_content, "text/html")
msg.send()
```

## 📞 Support

For additional help with Gmail SMTP configuration:
- [Gmail App Passwords Documentation](https://support.google.com/accounts/answer/185833)
- [Django Email Documentation](https://docs.djangoproject.com/en/4.2/topics/email/)
- [Gmail SMTP Settings](https://support.google.com/a/answer/176600?hl=en)

---

**✅ Your Gmail SMTP is now configured and ready to send emails from the Outvier platform!**

