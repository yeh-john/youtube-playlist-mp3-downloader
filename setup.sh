
#!/usr/bin/env bash
set -euo pipefail

# Install required dependencies
sudo apt update
sudo apt install -y ffmpeg pipx nodejs

# Install yt-dlp
pipx install 'yt-dlp[default]'
pipx ensurepath

# Create necessary directories
mkdir -p "$HOME/.local/bin" "$HOME/Music/YouTube"

# Create the downloader command
cat > "$HOME/.local/bin/ytmp3" <<'EOF'
#!/usr/bin/env bash

# Update yt-dlp
if [[ "${1:-}" == '--update' ]]; then
    exec pipx upgrade yt-dlp
fi

# Get YouTube URL
URL="${1:-}"

if [[ -z "$URL" ]]; then
    read -rp 'Enter YouTube URL: ' URL
fi

if [[ -z "$URL" ]]; then
    echo 'No URL provided.'
    exit 1
fi

# Download and convert to MP3
"$HOME/.local/bin/yt-dlp" \
    --yes-playlist \
    --extract-audio \
    --audio-format mp3 \
    --audio-quality 320K \
    --embed-thumbnail \
    --embed-metadata \
    --continue \
    --ignore-errors \
    --retries 10 \
    --download-archive "$HOME/Music/YouTube/downloaded.txt" \
    -o "$HOME/Music/YouTube/%(playlist_title,playlist,channel|Singles)s/%(title)s [%(id)s].%(ext)s" \
    -- "$URL"

status=$?

echo "Folder: $HOME/Music/YouTube"
exit "$status"
EOF

# Make the downloader executable
chmod +x "$HOME/.local/bin/ytmp3"

# Installation completed
printf '\nSetup complete! Open a new terminal and type: ytmp3\nTo use immediately: export PATH="$HOME/.local/bin:$PATH"\n'
