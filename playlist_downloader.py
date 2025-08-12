#!/usr/bin/env python3
"""
YouTube Playlist Downloader
A simple script to download YouTube playlists using yt-dlp
"""

import os
import sys
import subprocess
import argparse
from pathlib import Path

def main():
    parser = argparse.ArgumentParser(description='Download YouTube playlists with yt-dlp')
    parser.add_argument('url', help='YouTube playlist URL')
    parser.add_argument('-o', '--output', default='./Downloads', 
                       help='Output directory (default: ./Downloads)')
    parser.add_argument('-a', '--audio-only', action='store_true',
                       help='Download audio only (MP3 format)')
    parser.add_argument('-v', '--video-only', action='store_true',
                       help='Download only video files and metadata (skip thumbnails/descriptions)')
    parser.add_argument('-q', '--quality', default='best',
                       help='Video quality (default: best)')
    
    args = parser.parse_args()
    
    # Create output directory
    output_path = Path(args.output)
    output_path.mkdir(parents=True, exist_ok=True)
    
    print("YouTube Playlist Downloader")
    print("=" * 30)
    print(f"Playlist URL: {args.url}")
    print(f"Output directory: {output_path.absolute()}")
    
    # Build yt-dlp command
    cmd = [
        'python', '-m', 'yt_dlp',
        '--output', str(output_path / '%(playlist_title)s/%(playlist_index)s - %(title)s.%(ext)s'),
    ]
    
    # Add metadata and extra files based on video_only setting
    if args.video_only:
        print("Download type: Video-only mode (MP4 + metadata)")
        cmd.append('--write-info-json')
    else:
        cmd.extend([
            '--write-info-json',
            '--write-description',
            '--write-thumbnail',
        ])
    
    if args.audio_only:
        print("Download type: Audio only (MP3)")
        cmd.extend([
            '--extract-audio',
            '--audio-format', 'mp3',
            '--audio-quality', '0'  # Best quality
        ])
    else:
        if not args.video_only:
            print(f"Download type: Video ({args.quality} quality) + extras")
        else:
            print(f"Download type: Video ({args.quality} quality) only")
        cmd.extend(['--format', args.quality])
    
    cmd.append(args.url)
    
    print("\nStarting download...")
    print("-" * 50)
    
    try:
        result = subprocess.run(cmd, check=True)
        print("-" * 50)
        print("✅ Download completed successfully!")
        print(f"Files saved to: {output_path.absolute()}")
        
    except subprocess.CalledProcessError as e:
        print("-" * 50)
        print(f"❌ Download failed with exit code: {e.returncode}")
        print("Make sure:")
        print("1. yt-dlp is installed: pip install yt-dlp")
        print("2. The playlist URL is valid")
        print("3. You have internet connection")
        sys.exit(1)
        
    except FileNotFoundError:
        print("❌ yt-dlp not found!")
        print("Please install it with: pip install yt-dlp")
        sys.exit(1)

if __name__ == '__main__':
    main()
