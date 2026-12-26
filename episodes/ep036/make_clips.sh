#!/bin/sh
# ep036 vid0~vid4 생성 — 무료 실사 스톡(Pexels / Anh Nguyen, 한국 카페 빙수 세트) 1920x1080 가로 원본을
# 9:16 세로 크롭 + 줌으로 1080x1920 30fps에 맞춘다. 원본(에피소드 폴더)에서 실행: sh make_clips.sh
#   curl -L -o clips/src_38192804.mp4 "https://www.pexels.com/download/video/38192804/"
#   curl -L -o clips/src_38192805.mp4 "https://www.pexels.com/download/video/38192805/"
#   curl -L -o clips/src_38192797.mp4 "https://www.pexels.com/download/video/38192797/"
# vid0 = Pexels 38192804 눈높이 빙수 한 그릇 — 훅·엔딩 루프
# vid1 = Pexels 38192797 위에서 내려다본 빙수 한 그릇
# vid2 = Pexels 38192797 1.17배 줌 — 팥·떡 클로즈업
# vid3 = Pexels 38192804 1.17배 줌 — 떡·크림 클로즈업
# vid4 = Pexels 38192805 위에서 시럽이 내려지는 장면
set -e
SRC=${SRC:-clips}
mkdir -p "$SRC/out"
ffmpeg -y -loglevel error -i "$SRC/src_38192804.mp4" -vf "crop=608:1080:656:0,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_38192797.mp4" -vf "crop=608:1080:676:0,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i "$SRC/src_38192797.mp4" -vf "crop=520:924:560:60,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid2.mp4
ffmpeg -y -loglevel error -i "$SRC/src_38192804.mp4" -vf "crop=520:924:830:88,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid3.mp4
ffmpeg -y -loglevel error -i "$SRC/src_38192805.mp4" -vf "crop=608:1080:686:0,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid4.mp4
