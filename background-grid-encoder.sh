#!/usr/bin/env bash

# 1. Check if an argument was provided
if [ -z "$1" ]; then
    echo "Error: No file provided."
    echo "Usage: $0 /path/to/video.webm"
    exit 1
fi

# 2. Check if the file actually exists and is a regular file
if [ ! -f "$1" ]; then
    echo "Error: File '$1' not found."
    exit 1
fi

# 3. Extract directory and filename logic
# Get the directory path (default to . if no slashes)
target_dir=$(dirname "$1")
# Get filename without path
base_name=$(basename "$1")
# Strip the extension from the base name
filename_no_ext="${base_name%.*}"

# 4. Define the final output path
output_path="${target_dir}/${filename_no_ext}.mkv"

# 5. Execute FFmpeg
echo "Converting: $1 -> $output_path"
ffmpeg -i "$1" -c copy "$output_path" -y

if [ $? -eq 0 ]; then
    echo "Success! Output saved to: $output_path"
else
    echo "Error: FFmpeg conversion failed."
    exit 1
fi

