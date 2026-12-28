#!/usr/bin/env bash

read -r -p "请输入字幕语言 (lang): " lang
read -r -p "请输入视频链接 (url): " url

yt-dlp --write-subs --sub-langs "$lang" --skip-download --sub-format srt --trim-filenames 30 "$url"
