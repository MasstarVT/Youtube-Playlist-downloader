# YouTube Playlist Downloader

Three different scripts to download YouTube playlists using yt-dlp:

## Prerequisites

Make sure yt-dlp is installed:
```bash
pip install yt-dlp
```

## Usage Options

### 1. PowerShell Script (playlist-downloader.ps1) - RECOMMENDED for Windows

**Basic usage:**
```powershell
.\playlist-downloader.ps1 -PlaylistUrl "https://www.youtube.com/playlist?list=PLxxxx"
```

**Audio only:**
```powershell
.\playlist-downloader.ps1 -PlaylistUrl "https://www.youtube.com/playlist?list=PLxxxx" -AudioOnly
```

**Custom output folder:**
```powershell
.\playlist-downloader.ps1 -PlaylistUrl "https://www.youtube.com/playlist?list=PLxxxx" -OutputFolder "C:\MyMusic"
```

**Show help:**
```powershell
.\playlist-downloader.ps1 -Help
```

### 2. Batch File (download-playlist.bat) - Simple Windows

**Basic usage:**
```cmd
download-playlist.bat "https://www.youtube.com/playlist?list=PLxxxx"
```

**Audio only:**
```cmd
download-playlist.bat "https://www.youtube.com/playlist?list=PLxxxx" audio-only
```

### 3. Python Script (playlist_downloader.py) - Cross-platform

**Basic usage:**
```bash
python playlist_downloader.py "https://www.youtube.com/playlist?list=PLxxxx"
```

**Audio only:**
```bash
python playlist_downloader.py "https://www.youtube.com/playlist?list=PLxxxx" --audio-only
```

**Custom output and quality:**
```bash
python playlist_downloader.py "https://www.youtube.com/playlist?list=PLxxxx" -o "C:\MyVideos" -q "720p"
```

**Show help:**
```bash
python playlist_downloader.py --help
```

## Features

- Downloads entire playlists with proper folder organization
- Saves videos in format: `Playlist Name/01 - Video Title.ext`
- Downloads video thumbnails, descriptions, and metadata
- Supports audio-only downloads (MP3 format)
- Creates output directories automatically
- Error handling and user-friendly messages

## File Organization

Downloads are organized as:
```
Downloads/
└── Playlist Name/
    ├── 01 - First Video.mp4
    ├── 01 - First Video.info.json
    ├── 01 - First Video.description
    ├── 01 - First Video.webp
    ├── 02 - Second Video.mp4
    └── ...
```

## Tips

1. **Get Playlist URL:** Go to YouTube playlist, copy the URL from address bar
2. **Audio Quality:** Audio-only downloads use highest quality available
3. **Video Quality:** Default is "best" quality, can be customized in Python script
4. **Large Playlists:** Downloads may take a while for large playlists
5. **Resume Downloads:** yt-dlp automatically skips already downloaded files
