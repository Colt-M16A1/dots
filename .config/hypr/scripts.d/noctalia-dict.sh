#!/bin/bash
selected=$(cat /usr/share/dict/words | noctalia dmenu -p "Dictionary:")

if [ ! -z "$selected" ]; then
    echo -n "$selected" | wl-copy
fi
