#!/bin/sh
# ep026 vid0~vid3 생성 — Pexels 실사 스톡(한국 김치찌개)에서 1080x1920 30fps로 정리.
# 원본(작업 폴더 clips/)에서 실행:  sh make_clips.sh
#   curl -L -o clips/src_30729530.mp4 "https://www.pexels.com/download/video/30729530/"
#   curl -L -o clips/src_35510473.mp4 "https://www.pexels.com/download/video/35510473/"
#   curl -L -o clips/src_11588425.mp4 "https://www.pexels.com/download/video/11588425/"
#   curl -L -o clips/src_35196990.mp4 "https://www.pexels.com/download/video/35196990/"
# vid0·vid1은 4K 가로 원본(3840x2160)이라 가운데를 9:16으로 잘라 1080x1920으로 줄인다(확대 없음).
# vid2·vid3은 1080x1920 세로 원본이라 그대로 fps만 30으로 고정.
set -e
SRC=${SRC:-clips}
ffmpeg -y -loglevel error -i "$SRC/src_30729530.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_35510473.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i "$SRC/src_11588425.mp4" -vf "scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid2.mp4
ffmpeg -y -loglevel error -i "$SRC/src_35196990.mp4" -vf "scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid3.mp4
