# How to Create and Use cookies.txt

## Cookie File Name
The cookie file should be named: **`cookies.txt`**

## Where to Place It
Put the `cookies.txt` file in the same folder as your playlist-downloader script:
```
Z:\GitHub\Testing\
├── playlist-downloader.ps1
├── cookies.txt  ← Place it here
└── Downloads/
```

## How to Get cookies.txt

### Method 1: Browser Extension (Easiest)
1. Install a browser extension:
   - **Chrome/Edge**: "Get cookies.txt LOCALLY" or "cookies.txt"
   - **Firefox**: "cookies.txt" extension

2. Go to YouTube.com and make sure you're logged in
3. Click the extension icon
4. Export cookies for `youtube.com`
5. Save the file as `cookies.txt` in your script folder

### Method 2: Manual Export from Browser
**For Chrome/Edge:**
1. Press F12 to open Developer Tools
2. Go to Application tab → Storage → Cookies → https://www.youtube.com
3. Copy all cookies (this is tedious for manual entry)

## How to Use It

### Option 1: Automatic Detection
Just place `cookies.txt` in the script folder - it will be used automatically:
```powershell
.\playlist-downloader.ps1 -PlaylistUrl "YOUR_PLAYLIST_URL"
```

### Option 2: Specify Cookie File Path
```powershell
.\playlist-downloader.ps1 -PlaylistUrl "YOUR_PLAYLIST_URL" -CookieFile "path\to\your\cookies.txt"
```

### Option 3: Use with Other Options
```powershell
.\playlist-downloader.ps1 -PlaylistUrl "YOUR_PLAYLIST_URL" -CookieFile "cookies.txt" -AudioOnly
```

## Cookie File Format
The cookies.txt file should be in Netscape format:
```
# Netscape HTTP Cookie File
.youtube.com	TRUE	/	FALSE	1234567890	cookie_name	cookie_value
```

## ⚠️ Security Notes
- Never share your cookies.txt file - it contains your login session
- The file gives access to your YouTube account
- Delete the file when done or regenerate it periodically
- Keep it in a secure location

## ✅ Verification
To test if your cookies work:
```powershell
python -m yt_dlp --cookies cookies.txt --simulate "https://www.youtube.com/watch?v=dQw4w9WgXcQ"
```
If successful, you'll see video info without "Sign in" errors.
