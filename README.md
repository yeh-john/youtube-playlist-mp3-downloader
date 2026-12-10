
# YouTube Playlist MP3 Downloader

A simple, lightweight command-line YouTube to MP3 downloader for Ubuntu, powered by yt-dlp and FFmpeg.

## Features

- Download entire YouTube playlists
- Download individual YouTube videos
- 320 kbps MP3 output
- Embedded thumbnails and metadata
- Automatic playlist folder organization
- Skip previously downloaded videos
- Resume interrupted downloads
- Automatic download retries
- Easy installation and updates
- No graphical interface required
- No API key required

## Requirements

- Ubuntu
- Internet connection
- Sudo privileges

All required dependencies are installed automatically.

## Installation

Run the following command:

    bash setup.sh

After installation, reopen your terminal.

## Usage

Start the downloader:

    ytmp3

Paste a YouTube video or playlist URL.

Alternatively, provide the URL directly:

    ytmp3 "YOUR_YOUTUBE_URL"

## Update

    ytmp3 --update

## Download Location

All MP3 files are saved in:

    ~/Music/YouTube/

## Uninstall

    rm -f ~/.local/bin/ytmp3
    pipx uninstall yt-dlp

Downloaded music will not be deleted.

## Disclaimer

This tool is intended for downloading content that you own or have permission to download. Users are responsible for complying with applicable copyright laws and platform terms.
