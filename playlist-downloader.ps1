# YouTube Playlist Downloader Script
# Uses yt-dlp to download entire playlists

param(
    [Parameter(Mandatory=$false)]
    [string]$PlaylistUrl,
    
    [Parameter(Mandatory=$false)]
    [string]$OutputFolder = ".\Downloads",
    
    [Parameter(Mandatory=$false)]
    [switch]$AudioOnly,
    
    [Parameter(Mandatory=$false)]
    [string]$Quality = "best",
    
    [Parameter(Mandatory=$false)]
    [string]$Browser = "",
    
    [Parameter(Mandatory=$false)]
    [string]$CookieFile = "",
    
    [Parameter(Mandatory=$false)]
    [switch]$VideoOnly,
    
    [Parameter(Mandatory=$false)]
    [switch]$Help
)

function Show-Help {
    Write-Host ""
    Write-Host "YouTube Playlist Downloader" -ForegroundColor Green
    Write-Host "============================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Usage:"
    Write-Host "  .\playlist-downloader.ps1 -PlaylistUrl <URL> [OPTIONS]"
    Write-Host ""
    Write-Host "Parameters:"
    Write-Host "  -PlaylistUrl    The YouTube playlist URL (required)"
    Write-Host "  -OutputFolder   Download folder (default: .\Downloads)"
    Write-Host "  -AudioOnly      Download audio only (MP3 format)"
    Write-Host "  -Quality        Video quality (default: best)"
    Write-Host "  -Browser        Browser to extract cookies from (chrome, firefox, edge, safari)"
    Write-Host "  -CookieFile     Path to cookies.txt file (default: .\cookies.txt)"
    Write-Host "  -VideoOnly      Download only video files and metadata (skip thumbnails/descriptions)"
    Write-Host "  -Help           Show this help message"
    Write-Host ""
    Write-Host "Examples:"
    Write-Host "  .\playlist-downloader.ps1 -PlaylistUrl 'https://www.youtube.com/playlist?list=PLxxxx'"
    Write-Host "  .\playlist-downloader.ps1 -PlaylistUrl 'https://www.youtube.com/playlist?list=PLxxxx' -AudioOnly"
    Write-Host "  .\playlist-downloader.ps1 -PlaylistUrl 'https://www.youtube.com/playlist?list=PLxxxx' -VideoOnly"
    Write-Host "  .\playlist-downloader.ps1 -PlaylistUrl 'https://www.youtube.com/playlist?list=PLxxxx' -Browser chrome"
    Write-Host ""
}

if ($Help) {
    Show-Help
    exit 0
}

# Check if PlaylistUrl is provided when not showing help
if (-not $PlaylistUrl) {
    Write-Host "Error: PlaylistUrl is required!" -ForegroundColor Red
    Write-Host "Use -Help to see usage instructions." -ForegroundColor Yellow
    Show-Help
    exit 1
}

# Create output folder if it doesn't exist
if (-not (Test-Path $OutputFolder)) {
    Write-Host "Creating output folder: $OutputFolder" -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $OutputFolder -Force | Out-Null
}

# Build yt-dlp command
$ytdlpArgs = @()
$ytdlpArgs += "--output"
$ytdlpArgs += "$OutputFolder\%(playlist_title)s\%(playlist_index)s - %(title)s.%(ext)s"

# Add browser cookies if specified
if ($Browser) {
    Write-Host "Using cookies from $Browser browser..." -ForegroundColor Cyan
    $ytdlpArgs += "--cookies-from-browser"
    $ytdlpArgs += $Browser
}

# Add cookie file if specified or if default exists
$cookiePath = if ($CookieFile) { $CookieFile } else { ".\cookies.txt" }
if (Test-Path $cookiePath) {
    Write-Host "Using cookie file: $cookiePath" -ForegroundColor Cyan
    $ytdlpArgs += "--cookies"
    $ytdlpArgs += $cookiePath
} elseif ($CookieFile) {
    Write-Host "Warning: Cookie file not found: $CookieFile" -ForegroundColor Yellow
}

# Add metadata and extra files based on VideoOnly setting
if ($VideoOnly) {
    Write-Host "Video-only mode: Downloading MP4 files and metadata only" -ForegroundColor Cyan
    $ytdlpArgs += "--write-info-json"
} else {
    Write-Host "Full mode: Downloading videos, thumbnails, descriptions, and metadata" -ForegroundColor Cyan
    $ytdlpArgs += "--write-info-json"
    $ytdlpArgs += "--write-description"
    $ytdlpArgs += "--write-thumbnail"
}

if ($AudioOnly) {
    Write-Host "Downloading audio only (MP3 format)..." -ForegroundColor Cyan
    $ytdlpArgs += "--extract-audio"
    $ytdlpArgs += "--audio-format"
    $ytdlpArgs += "mp3"
    $ytdlpArgs += "--audio-quality"
    $ytdlpArgs += "0"  # Best audio quality
} else {
    Write-Host "Downloading video with quality: $Quality" -ForegroundColor Cyan
    $ytdlpArgs += "--format"
    $ytdlpArgs += $Quality
}

$ytdlpArgs += $PlaylistUrl

Write-Host ""
Write-Host "Starting download..." -ForegroundColor Green
Write-Host "Playlist URL: $PlaylistUrl" -ForegroundColor White
Write-Host "Output folder: $OutputFolder" -ForegroundColor White
Write-Host ""

try {
    # Run yt-dlp with the constructed arguments using Python module
    $pythonArgs = @("-m", "yt_dlp") + $ytdlpArgs
    & python @pythonArgs
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "Download completed successfully!" -ForegroundColor Green
        Write-Host "Files saved to: $OutputFolder" -ForegroundColor White
    } else {
        Write-Host ""
        Write-Host "Download failed with exit code: $LASTEXITCODE" -ForegroundColor Red
    }
} catch {
    Write-Host ""
    Write-Host "Error occurred: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "Make sure yt-dlp is installed: pip install yt-dlp" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Press any key to continue..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
