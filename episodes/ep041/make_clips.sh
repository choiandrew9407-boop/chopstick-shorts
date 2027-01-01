#!/bin/sh
# ep041 vid0~vid4 생성 — 무료 실사 스톡 2편에서 1080x1920 30fps 세로 컷을 만든다.
# 원본(에피소드 폴더)에서 실행: sh make_clips.sh
#   curl -L -o clips/src_4629216.mp4  "https://www.pexels.com/download/video/4629216/"
#   curl -L -o clips/src_37295812.mp4 "https://www.pexels.com/download/video/37295812/"
# 소스 A = Pexels 4629216 (Sapol Churanon, 3840x2160 23.976fps 9.05s) 'A Person Grilling Samgyeopsal' — 숯불 그릴 위 삼겹살·김치, 가위로 고기를 자르는 클로즈업
#   vid0 = A 크롭 1215x2160 x=1900 y=0 (가위 날·삼겹살·김치가 함께 드는 오른쪽 크롭) → 훅·엔딩 루프/2장면
#   vid2 = A 크롭 1215x2160 x=1150 y=0 (가운데 크롭: 삼겹살 긴 줄기 클로즈업) → 2장면
#   vid4 = A 크롭 1215x2160 x=400 y=0 (왼쪽 크롭: 김치·삼겹살) → 4장면
# 소스 B = Pexels 37295812 (Andrew Dy, 1920x1080 30fps 33.37s) 'Korean BBQ Grilling with Friends Indoors' — 식당 테이블 숯불 그릴·주변 반찬 그릇·손이 집게와 가위로 고기를 굽고 자르는 장면
#   vid1 = B 크롭 608x1080 x=656 y=0 (9:16 가운데 크롭, 4.0~16.0초) → 훅·1장면
#   vid3 = B 크롭 432x768 x=760 y=260 (1.4배 줌, 14.0~21.0초: 가위로 고기 자르는 손) → 3장면
set -e
SRC=${SRC:-clips}
mkdir -p "$SRC/out"
# vid0 — 가위로 삼겹살 자르는 클로즈업 (오른쪽 크롭) — 훅·루프·2장면
ffmpeg -y -loglevel error -ss 0 -i "$SRC/src_4629216.mp4" -t 6.0 \
  -vf "crop=1215:2160:1900:0,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid0.mp4
# vid1 — 식당 테이블 숯불 그릴 전체 (9:16 중앙 크롭) — 1장면
ffmpeg -y -loglevel error -ss 4.0 -i "$SRC/src_37295812.mp4" -t 12.0 \
  -vf "crop=608:1080:656:0,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid1.mp4
# vid2 — 삼겹살 긴 줄기 클로즈업 (가운데 크롭) — 2장면
ffmpeg -y -loglevel error -ss 0 -i "$SRC/src_4629216.mp4" -t 5.5 \
  -vf "crop=1215:2160:1150:0,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid2.mp4
# vid3 — 가위로 고기 자르는 손 1.4배 줌 — 3장면
ffmpeg -y -loglevel error -ss 14.0 -i "$SRC/src_37295812.mp4" -t 7.0 \
  -vf "crop=432:768:760:260,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid3.mp4
# vid4 — 김치·삼겹살 (왼쪽 크롭) — 4장면
ffmpeg -y -loglevel error -ss 0 -i "$SRC/src_4629216.mp4" -t 5.5 \
  -vf "crop=1215:2160:400:0,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid4.mp4
