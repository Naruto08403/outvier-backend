# 📧 Fix Email Configuration - Send Real Emails via Gmail

## 🔍 Current Issue

Your `.env` file has:
```
EMAIL_BACKEND=django.core.mail.backends.console.EmailBackend
```

This makes Django print emails to the console instead of sending them.

## ✅ Solution

### Option 1: Edit the .env File Manually

Open `backend/.env` and change:

**FROM:**
```
EMAIL_BACKEND=django.core.mail.backends.console.EmailBackend
```

**TO:**
```
EMAIL_BACKEND=django.core.mail.backends.smtp.EmailBackend
```

### Option 2: Use PowerShell Script

```powershell
cd backend
powershell -ExecutionPolicy Bypass -File fix-email-config.ps1
```

### Option 3: Use Command Line (Linux/Mac)

```bash
cd backend
sed -i 's/EMAIL_BACKEND=django.core.mail.backends.console.EmailBackend/EMAIL_BACKEND=django.core.mail.backends.smtp.EmailBackend/g' .env
```

## 🔄 After Making the Change

### Restart Django Server

**Windows:**
```powershell
# Stop current server (Ctrl+C)
# Then restart
cd backend
..\env\Scripts\activate
python manage.py runserver
```

**Linux/Mac:**
```bash
# Stop current server (Ctrl+C)
# Then restart
cd backend
source ../env/bin/activate
python manage.py runserver
```

## ✅ Verify Email Settings

Your .env should now have:
```env
EMAIL_BACKEND=django.core.mail.backends.smtp.EmailBackend
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USE_TLS=True
EMAIL_HOST_USER=arguellesruel51@gmail.com
EMAIL_HOST_PASSWORD="gvvh udbl kiru kamf"
DEFAULT_FROM_EMAIL=arguellesruel51@gmail.com
```

## 🧪 Test Email Sending

### Option 1: Test via Django Shell

```python
python manage.py shell
```

Then run:
```python
from django.core.mail import send_mail
from dnc.settings import EMAIL_HOST_USER

send_mail(
    subject='Test Email from Outvier',
    message='This is a test email!',
    from_email=EMAIL_HOST_USER,
    recipient_list=['ruelawayan24@gmail.com'],
    fail_silently=False,
)

print("✅ Email sent successfully!")
```

### Option 2: Create a Test View

Add this to a test URL and visit it:
```python
from django.http import HttpResponse
from django.core.mail import send_mail
from dnc.settings import EMAIL_HOST_USER

def test_email(request):
    try:
        send_mail(
            subject='Test Email from Outvier',
            message='This is a test email!',
            from_email=EMAIL_HOST_USER,
            recipient_list=['ruelawayan24@gmail.com'],
            fail_silently=False,
        )
        return HttpResponse("✅ Email sent successfully!")
    except Exception as e:
        return HttpResponse(f"❌ Error: {str(e)}")
```

## 🔍 Common Issues

### Issue 1: Authentication Error

**Error:** `SMTPAuthenticationError: (535, '5.7.8 Username and Password not accepted')`

**Solution:**
- Verify you're using an App Password (16 characters with spaces)
- Make sure 2-Step Verification is enabled
- Regenerate the App Password from Google Account

### Issue 2: TLS Connection Error

**Error:** `SSLError`

**Solution:**
- Set `EMAIL_USE_TLS=True`
- Set `EMAIL_USE_SSL=False`
- Check port 587 is not blocked

### Issue 3: Email Still Not Sending

**Solution:**
1. Check Gmail "Less secure app access" settings
2. Verify email credentials in .env file
3. Check Django logs for specific error messages
4. Test with a simple send_mail() call

## 📝 Next Steps

After fixing the configuration:

1. ✅ Update .env file
2. ✅ Restart Django server
3. ✅ Test email sending
4. ✅ Try creating a new goal
5. ✅ Check email inbox

## 🎯 Your Email Will Work When:

- `EMAIL_BACKEND` is set to `smtp.EmailBackend`
- Gmail credentials are correct
- Django server has been restarted
- You see "Email sent successfully!" in logs without errors

---

**After making this change, restart your Django server and try creating a goal again!**

