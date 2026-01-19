# rt_upgrader

`rt_upgrader` is a lightweight Flutter package for checking app updates using a backend API.
It works similarly to the `upgrader` package but is fully API-controlled and does not rely on
Firebase or app store metadata.

The package allows you to wrap any screen and automatically checks for updates whenever
that screen is opened.

---

## ✨ Features

- API-driven app version check
- Force update (non-dismissible dialog)
- Optional update with cancel option
- Works on every navigation
- Retry-safe API calls
- Lightweight and pub.dev friendly
- No Firebase dependency

---

## 📦 API Response Format

Your backend API should return a response like this:

```json
{
  "min_version": "1.0.0",
  "latest_version": "1.0.1",
  "force_update": 1,
  "store_url": "https://play.google.com/store/apps/details?id=com.example.app"
}
