#!/usr/bin/env bash

read -r -p "请输入视频 URL: " url

if [ -z "$url" ]; then
    echo "URL 不能为空"
    exit 1
fi

yt-dlp --write-subs --sub-langs "zh-hant" --skip-download --sub-format srt --trim-filenames 30 "$url"
