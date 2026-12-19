#!/bin/sh
# ep029 vid0~vid3 생성 — Pexels 실사 스톡(한국 전골, Korean hot pot)에서 1080x1920 30fps로 정리.
# 원본(작업 폴더 clips/)에서 실행:  sh make_clips.sh
#   curl -L -o clips/src_35636019.mp4 "https://www.pexels.com/download/video/35636019/"
#   curl -L -o clips/src_35636021.mp4 "https://www.pexels.com/download/video/35636021/"
#   curl -L -o clips/src_35636020.mp4 "https://www.pexels.com/download/video/35636020/"
#   curl -L -o clips/src_34657864.mp4 "https://www.pexels.com/download/video/34657864/"
# vid0·vid1·vid2 = IslandHopper X 3840x2160 가로 원본(24fps) → 9:16 중앙 크롭 + fps 30
# vid3 = 바람개비 바람개비 1080x1920 세로 원본(30fps) → 그대로 1080x1920
set -e
SRC=${SRC:-clips}
ffmpeg -y -loglevel error -i "$SRC/src_35636019.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_35636021.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i "$SRC/src_35636020.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid2.mp4
ffmpeg -y -loglevel error -i "$SRC/src_34657864.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid3.mp4
