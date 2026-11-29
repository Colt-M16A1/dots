#!/bin/bash
selected=$(cat /usr/share/dict/words | vicinae dmenu -p "Dictionary:")

if [ ! -z "$selected" ]; then
    echo -n "$selected" | wl-copy
fi
