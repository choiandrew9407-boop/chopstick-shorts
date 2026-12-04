#!/bin/sh
# ep019 vid0~vid2 생성 — Pexels 실사 스톡(김밥)에서 1080x1920 30fps 크롭.
# 원본(다운로드 폴더)에서 실행:
#   curl -sL -o src_plate.mp4    https://www.pexels.com/download/video/35196951/   # 완성 김밥 한 접시(1080x1920, 30fps)
#   curl -sL -o src_roll.mp4     https://www.pexels.com/download/video/11587910/   # 김밥 마는 과정(1080x1920, 24fps)
set -e
SRC=${SRC:-.}
ffmpeg -y -loglevel error -i "$SRC/src_plate.mp4" -vf "fps=30,scale=1080:1920:flags=lanczos" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_roll.mp4"  -vf "fps=30,scale=1080:1920:flags=lanczos" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i "$SRC/src_plate.mp4" -vf "crop=860:1528:110:170,scale=1080:1920:flags=lanczos,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid2.mp4
