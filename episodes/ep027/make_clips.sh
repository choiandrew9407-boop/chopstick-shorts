#!/bin/sh
# ep027 vid0~vid3 생성 — Pexels 실사 스톡(한국 불고기/고기구이)에서 1080x1920 30fps로 정리.
# 원본(작업 폴더 clips/)에서 실행:  sh make_clips.sh
#   curl -L -o clips/src_41127518.mp4 "https://www.pexels.com/download/video/41127518/"
#   curl -L -o clips/src_37296888.mp4 "https://www.pexels.com/download/video/37296888/"
#   curl -L -o clips/src_5899679.mp4  "https://www.pexels.com/download/video/5899679/"
#   curl -L -o clips/src_41127519.mp4 "https://www.pexels.com/download/video/41127519/"
# 41127518·5899679·41127519는 4K 세로 원본, 37296888은 1080x1920 세로 원본 → 9:16 그대로 두고 fps만 30 고정.
set -e
SRC=${SRC:-clips}
ffmpeg -y -loglevel error -i "$SRC/src_41127518.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_37296888.mp4" -vf "scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i "$SRC/src_5899679.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid2.mp4
ffmpeg -y -loglevel error -i "$SRC/src_41127519.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid3.mp4
