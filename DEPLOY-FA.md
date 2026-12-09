# راهنمای انتشار آنلاین WARZONE ARENA

## وضعیت این بسته
این پروژه برای استقرار آزمایشی روی Render آماده شده است. فایل `render.yaml` سرویس Node را می‌سازد و مسیر سلامت `/healthz` را بررسی می‌کند.

## انتشار
1. این پوشه را در یک مخزن GitHub جدید با نام `warzone-arena` بارگذاری کنید.
2. در Render گزینه New > Blueprint را بزنید و مخزن را متصل کنید.
3. سرویس `warzone-arena` را ایجاد کنید.
4. پس از Deploy، آدرس HTTPS سرویس را باز کنید.

## محدودیت نسخه رایگان
- سرویس رایگان ممکن است پس از بی‌کاری متوقف شود.
- `/tmp/data.db` موقتی است و ممکن است با راه‌اندازی مجدد پاک شود؛ حساب‌ها و آمار پایدار نمی‌مانند.
- برای استفاده دائمی باید دیسک پایدار و پلن دارای دیسک تهیه شود و `DB_FILE` به مسیری مانند `/var/data/data.db` تغییر کند.

## ورود با پیامک
در محیط production اگر سرویس پیامک تنظیم نشده باشد، ارسال OTP عمداً رد می‌شود و کد تأیید در لاگ چاپ نمی‌شود. برای ورود واقعی باید اطلاعات سرویس پیامک را به‌صورت Environment Variables محرمانه در Render تنظیم کنید:
- `TWILIO_SID`
- `TWILIO_TOKEN`
- `TWILIO_FROM`

هرگز این مقادیر یا رمز GitHub را در کد یا چت قرار ندهید. برای کاربران ایران ممکن است لازم باشد تابع `sms()` به ارائه‌دهنده پیامک سازگار با شماره‌های ایران متصل شود.

## ساخت APK پس از انتشار
دامنه HTTPS نهایی را در `capacitor.config.json` در دو قسمت `server.url` و `server.allowNavigation` قرار دهید، سپس روی رایانه دارای Android Studio اجرا کنید:

```bash
npm install
npx cap add android   # فقط بار اول
npx cap sync android
npx cap open android
```

در Android Studio از Build > Build Bundle(s) / APK(s) > Build APK(s) خروجی بگیرید.
