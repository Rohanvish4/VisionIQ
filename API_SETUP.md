# API Key Setup for VisionIQ

This document explains how to securely configure your API keys for the VisionIQ application.

## 🔐 Security First

**IMPORTANT**: Never commit API keys to version control. This project uses a secure configuration system to protect your API keys.

## 🚀 Quick Setup

### Step 1: Get Your Gemini API Key

1. Visit [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Sign in with your Google account
3. Click "Create API Key"
4. Copy the generated API key

### Step 2: Configure Your API Key

1. Navigate to `lib/config/` directory
2. Copy `api_keys.dart.template` to `api_keys.dart`
   ```bash
   cp lib/config/api_keys.dart.template lib/config/api_keys.dart
   ```
3. Open `lib/config/api_keys.dart`
4. Replace `'YOUR_GEMINI_API_KEY_HERE'` with your actual API key:
   ```dart
   static const String geminiApiKey = 'AIzaSyBxxxxxxxxxxxxxxxxxxxxxxxxxxxxx';
   
   static const List<String> geminiApiKeys = [
     'AIzaSyBxxxxxxxxxxxxxxxxxxxxxxxxxxxxx', // Your API key here
   ];
   ```

### Step 3: Verify Setup

Run the app and check the console logs. You should see:
- ✅ `Using API key 1 of 1` - Success!
- ❌ `No valid API keys found` - Check your configuration

## 🔄 Multiple API Keys (Optional)

For better performance and rate limiting, you can add multiple API keys:

```dart
static const List<String> geminiApiKeys = [
  'AIzaSyBxxxxxxxxxxxxxxxxxxxxxxxxxxxxx', // Key 1
  'AIzaSyByyyyyyyyyyyyyyyyyyyyyyyyyyyyyy', // Key 2
  'AIzaSyBzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz', // Key 3
];
```

The app will randomly select from available keys for load balancing.

## 📁 File Structure

```
lib/config/
├── api_keys.dart           # Your actual API keys (NEVER commit this)
└── api_keys.dart.template  # Template file (safe to commit)
```

## 🚫 What's Protected

The following files/patterns are automatically ignored by Git:

- `lib/config/api_keys.dart`
- `.env*` files
- `*.key` files
- `*.secret` files
- `secrets/` directory
- `assets/config/` directory

## ⚠️ Important Notes

1. **Never commit** `api_keys.dart` to version control
2. **Never share** your API keys in code, screenshots, or logs
3. **Regenerate** API keys if accidentally exposed
4. **Monitor** your API usage on Google AI Studio dashboard

## 🛠️ Troubleshooting

### Problem: "No valid API keys found"
**Solution**: Check that you've copied the template and added your real API key

### Problem: "API request failed"
**Solution**: 
- Verify your API key is correct
- Check your Google AI Studio quotas
- Ensure internet connectivity

### Problem: App crashes on startup
**Solution**: Make sure `api_keys.dart` file exists with valid keys

## 🔄 Environment Variables (Alternative)

For advanced users, you can also use environment variables:

1. Create `.env` file in project root:
   ```
   GEMINI_API_KEY=your_api_key_here
   ```

2. Install flutter_dotenv package
3. Load environment variables in your app

---

**Remember**: Security is paramount. Keep your API keys safe! 🔐
