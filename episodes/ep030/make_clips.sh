#!/bin/sh
# ep030 vid0~vid3 생성 — 무료 실사 스톡(한국 김치볶음밥, Korean kimchi fried rice)에서 1080x1920 30fps로 정리.
# 원본(작업 폴더 clips/)에서 실행:  sh make_clips.sh
#   curl -L -o clips/src_34894500.mp4 "https://www.pexels.com/download/video/34894500/"
#   curl -L -o clips/src_224220.mp4   "https://cdn.pixabay.com/video/2024/08/01/224220_large.mp4"
#   curl -L -o clips/src_29868249.mp4 "https://www.pexels.com/download/video/29868249/"
#   curl -L -o clips/src_41412160.mp4 "https://www.pexels.com/download/video/41412160/"
# vid0·vid2 = Pexels IslandHopper X 3840x2160 가로 원본 → 9:16 중앙 크롭 + fps 30
# vid3 = Pexels IslandHopper X 3840x2160 가로 원본 → 계란 두 개가 가운데 오도록 왼쪽으로 192px 치우친 9:16 크롭(1215x2160 x=1120) + fps 30
# vid1 = Pixabay santorihan 3840x2160 가로 원본 → 9:16 중앙 크롭 + fps 30
set -e
SRC=${SRC:-clips}
ffmpeg -y -loglevel error -i "$SRC/src_34894500.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_224220.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i "$SRC/src_29868249.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid2.mp4
ffmpeg -y -loglevel error -i "$SRC/src_41412160.mp4" -vf "crop=1215:2160:1120:0,scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid3.mp4
