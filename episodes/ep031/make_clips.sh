#!/bin/sh
# ep031 vid0~vid3 생성 — 무료 실사 스톡(한국 계란찜, Korean steamed egg / gyeranjjim)에서 1080x1920 30fps로 정리.
# 원본(작업 폴더 clips/)에서 실행:  sh make_clips.sh
#   curl -L -o clips/src_37391013.mp4 "https://www.pexels.com/download/video/37391013/"
#   curl -L -o clips/src_8051443.mp4  "https://www.pexels.com/download/video/8051443/"
#   curl -L -o clips/src_8051441.mp4  "https://www.pexels.com/download/video/8051441/"
#   curl -L -o clips/src_8051338.mp4  "https://www.pexels.com/download/video/8051338/"
# vid0 = Pexels Mallesh Baithi 1080x1920 세로 원본(30fps) 그대로 + fps 30
# vid1·vid2·vid3 = Pexels Annushka Ahuja 2160x3840 / 1440x2560 세로 원본 → 1080x1920 + fps 30 (크롭 없음)
set -e
SRC=${SRC:-clips}
ffmpeg -y -loglevel error -i "$SRC/src_37391013.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_8051443.mp4"  -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i "$SRC/src_8051441.mp4"  -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid2.mp4
ffmpeg -y -loglevel error -i "$SRC/src_8051338.mp4"  -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid3.mp4
