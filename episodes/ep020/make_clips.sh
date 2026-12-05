#!/bin/sh
# ep020 vid0~vid2 생성 — Pexels 실사 스톡(호떡)에서 1080x1920 30fps 크롭.
# 원본(작업 폴더)에서 실행:
#   curl -sL -o src_stack.mp4  https://www.pexels.com/download/video/31801688/   # 완성 호떡 더미 (4K 16:9, 9.4s)
#   curl -sL -o src_grid.mp4   https://www.pexels.com/download/video/40820060/   # 호떡 반죽 눌러 굽는 그리들 (4K 16:9, 18.8s)
#   curl -sL -o src_fry.mp4    https://www.pexels.com/download/video/20672041/   # 기름에 튀기는 호떡 (1440x2560 9:16, 5.5s)
set -e
SRC=${SRC:-.}
ffmpeg -y -loglevel error -i "$SRC/src_stack.mp4" -vf "crop=810:1440:2700:600,scale=1080:1920:flags=lanczos,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_grid.mp4"  -vf "crop=864:1536:1500:560,scale=1080:1920:flags=lanczos,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i "$SRC/src_fry.mp4"   -vf "crop=1181:2100:130:280,scale=1080:1920:flags=lanczos,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid2.mp4
