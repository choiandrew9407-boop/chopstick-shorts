#!/bin/sh
# ep038 vid0~vid4 생성 — 무료 실사 스톡(Pexels / 바람개비, 족발 세트) 1080x1920 세로 원본에서
# 크롭·줌만 달리해 1080x1920 30fps 5컷을 만든다. 원본(에피소드 폴더)에서 실행: sh make_clips.sh
#   curl -L -o clips/src_34921939.mp4 "https://www.pexels.com/download/video/34921939/"
# vid0 = Pexels 34921939 원본 그대로 — 족발·불족발 한 상 (훅·엔딩 루프)
# vid1 = 1.20배 줌(crop=900:1600:150:320) — 접시 전체를 조금 당겨 담은 컷 (족발)
# vid2 = 1.35배 줌(crop=800:1422:140:439) — 얇게 썬 족발·껍질 클로즈업 (껍질)
# vid3 = 1.42배 줌(crop=760:1351:180:180) — 빨간 양념 불족발·떡 클로즈업 (불족발)
# vid4 = 1.25배 줌(crop=864:1536:108:384) — 족발과 곁들임 반찬이 함께 보이는 컷 (야식)
set -e
SRC=${SRC:-clips}
mkdir -p "$SRC/out"
ffmpeg -y -loglevel error -i "$SRC/src_34921939.mp4" -vf "scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_34921939.mp4" -vf "crop=900:1600:150:320,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i "$SRC/src_34921939.mp4" -vf "crop=800:1422:140:439,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid2.mp4
ffmpeg -y -loglevel error -i "$SRC/src_34921939.mp4" -vf "crop=760:1351:180:180,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid3.mp4
ffmpeg -y -loglevel error -i "$SRC/src_34921939.mp4" -vf "crop=864:1536:108:384,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid4.mp4
