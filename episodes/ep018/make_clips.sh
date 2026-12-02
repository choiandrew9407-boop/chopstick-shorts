#!/bin/sh
# ep018 vid0~vid3 재생성 — Pixabay 163382 (tteokbokki, 2558x1440)에서 9:16 크롭 4종.
# 원본을 받은 뒤 이 스크립트를 episodes/ep018 안에서 실행한다.
#   curl -L -o src.mp4 https://cdn.pixabay.com/video/2023/05/17/163382-827845479_large.mp4
set -e
ffmpeg -y -loglevel error -i src.mp4 -vf "crop=810:1440:874:0,scale=1080:1920:flags=lanczos,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i src.mp4 -vf "crop=810:1440:380:0,scale=1080:1920:flags=lanczos,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i src.mp4 -vf "crop=700:1244:930:98,scale=1080:1920:flags=lanczos,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid2.mp4
ffmpeg -y -loglevel error -i src.mp4 -vf "crop=810:1440:1340:0,scale=1080:1920:flags=lanczos,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid3.mp4
