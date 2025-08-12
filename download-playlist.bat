@echo off
setlocal enabledelayedexpansion

echo.
echo YouTube Playlist Downloader
echo ==========================
echo.

if "%~1"=="" (
    echo Usage: download-playlist.bat "PLAYLIST_URL" [audio-only]
    echo.
    echo Examples:
    echo   download-playlist.bat "https://www.youtube.com/playlist?list=PLxxxx"
    echo   download-playlist.bat "https://www.youtube.com/playlist?list=PLxxxx" audio-only
    echo.
    pause
    exit /b 1
)

set "PLAYLIST_URL=%~1"
set "DOWNLOAD_TYPE=%~2"

:: Create Downloads folder if it doesn't exist
if not exist "Downloads" mkdir "Downloads"

echo Playlist URL: %PLAYLIST_URL%
echo.

if /i "%DOWNLOAD_TYPE%"=="audio-only" (
    echo Downloading audio only ^(MP3 format^)...
    python -m yt_dlp --extract-audio --audio-format mp3 --audio-quality 0 --output "Downloads\%%(playlist_title)s\%%(playlist_index)s - %%(title)s.%%(ext)s" "%PLAYLIST_URL%"
) else (
    echo Downloading video ^(best quality^)...
    python -m yt_dlp --format best --output "Downloads\%%(playlist_title)s\%%(playlist_index)s - %%(title)s.%%(ext)s" "%PLAYLIST_URL%"
)

if %errorlevel% equ 0 (
    echo.
    echo Download completed successfully!
    echo Files saved to: Downloads\
) else (
    echo.
    echo Download failed! Make sure:
    echo 1. yt-dlp is installed: pip install yt-dlp
    echo 2. The playlist URL is valid
    echo 3. You have internet connection
)

echo.
pause
