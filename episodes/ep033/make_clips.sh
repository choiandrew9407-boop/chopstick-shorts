#!/bin/sh
# ep033 vid0~vid3 생성 — 무료 실사 스톡(한국 닭갈비, Korean spicy dakgalbi)에서 1080x1920 30fps로 정리.
# 원본(작업 폴더 clips/)에서 실행:  sh make_clips.sh
#   curl -L -o clips/src_133987.mp4 "https://cdn.pixabay.com/video/2022/10/08/133987-758543857_large.mp4"
#   curl -L -o clips/src_29117384.mp4 "https://www.pexels.com/download/video/29117384/"
# vid0 = Pixabay 133987 3840x2160 30fps 원본 → 가운데 9:16 크롭(검은 철판 닭갈비: 양배추·떡·고구마·깻잎)
# vid1 = Pexels 29117384 3840x2160 60fps 원본 → 가운데 9:16 크롭 + fps 30(나무 주걱으로 볶는 닭갈비 클로즈업)
# vid2 = Pexels 29117384 원본에서 1.2배 줌 크롭(1012x1800 x=1414 y=180) → 양념에 버무려지는 고기 클로즈업
# vid3 = Pixabay 133987 원본에서 1.35배 줌 크롭(900x1600 x=1469 y=325) → 떡·닭고기·깻잎 클로즈업
set -e
SRC=${SRC:-clips}
ffmpeg -y -loglevel error -i "$SRC/src_133987.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 22 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_29117384.mp4" -vf "eq=brightness=0.08:contrast=1.04:saturation=1.12,scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 23 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i "$SRC/src_29117384.mp4" -vf "eq=brightness=0.08:contrast=1.04:saturation=1.12,crop=1012:1800:1414:180,scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 23 -pix_fmt yuv420p vid2.mp4
ffmpeg -y -loglevel error -i "$SRC/src_133987.mp4" -vf "crop=900:1600:1469:325,scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 22 -pix_fmt yuv420p vid3.mp4
