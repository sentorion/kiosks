#!/bin/bash

CONFIG="$HOME/.config/touchkio/Arguments.json"
URL_FILE="$HOME/touchkio-config/urls.conf"

# Convert the urls.conf into a formatted string: "url1",\n    "url2"
NEW_URLS=$(awk '{printf "    \"%s\",\\n", $0}' "$URL_FILE" | sed '$ s/,\\n$//')

python3 -c "
import os
config_path = os.path.expanduser('$CONFIG')
with open(config_path, 'r') as f:
    data = f.read()

# Define the start and end anchors
start_marker = '\"web_url\": ['
end_marker = '\"web_theme\": \"dark\"'

# Split the file at the markers
parts_start = data.split(start_marker)
parts_end = parts_start[1].split(end_marker)

# Reassemble: [Part before web_url] + [web_url line] + [New URLs] + [Closing bracket] + [Part from web_theme onwar>
new_content = parts_start[0] + start_marker + '\n$NEW_URLS\n  ],\n  ' + end_marker + parts_end[1]

with open(config_path, 'w') as f:
    f.write(new_content)
"

echo "Config updated safely."
