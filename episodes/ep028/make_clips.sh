#!/bin/sh
# ep028 vid0~vid3 생성 — Pexels 실사 스톡(한국 순두부찌개)에서 1080x1920 30fps로 정리.
# 원본(작업 폴더 clips/)에서 실행:  sh make_clips.sh
#   curl -L -o clips/src_5337020.mp4 "https://www.pexels.com/download/video/5337020/"
#   curl -L -o clips/src_5337028.mp4 "https://www.pexels.com/download/video/5337028/"
#   curl -L -o clips/src_5337023.mp4 "https://www.pexels.com/download/video/5337023/"
#   curl -L -o clips/src_5337013.mp4 "https://www.pexels.com/download/video/5337013/"
# 네 편 모두 4096x2160 가로 원본(ROMAN ODINTSOV, 한국 순두부찌개 촬영분) → 9:16 중앙 크롭 + fps 30 고정.
set -e
SRC=${SRC:-clips}
ffmpeg -y -loglevel error -i "$SRC/src_5337020.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_5337028.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i "$SRC/src_5337023.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid2.mp4
ffmpeg -y -loglevel error -i "$SRC/src_5337013.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid3.mp4
