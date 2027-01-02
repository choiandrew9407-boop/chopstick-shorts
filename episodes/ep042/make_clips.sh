#!/bin/sh
# ep042 vid0~vid4 생성 — 무료 실사 스톡 4편에서 1080x1920 30fps 세로 컷을 만든다.
# 원본(에피소드 폴더)에서 실행: sh make_clips.sh
#   curl -L -o clips/src_39028998.mp4 "https://www.pexels.com/download/video/39028998/"
#   curl -L -o clips/src_7424473.mp4  "https://www.pexels.com/download/video/7424473/"
#   curl -L -o clips/src_7299350.mp4  "https://www.pexels.com/download/video/7299350/"
#   curl -L -o clips/src_7361646.mp4  "https://www.pexels.com/download/video/7361646/"
# 소스 A = Pexels 39028998 (Max Griss, 3840x2160 25fps 10.16s) 'Cooking Delicious Pan-Fried Dumplings' — 검은 프라이팬에 만두 10개를 꽃잎처럼 둥글게 배열, 손이 하나를 들어 바삭한 노릇한 밑면을 보여줬다 놓는 장면
#   vid0 = A 크롭 1215x2160 x=1312 y=0 (팬 가운데 정면 크롭: 둥글게 배열된 만두) → 훅·엔딩 루프
#   vid4 = A 크롭 900x1600 x=1600 y=500 (1.35배 줌: 노릇한 밑면 클로즈업) → 4장면
# 소스 B = Pexels 7424473 (Gustavo Fring, 3840x2160 29.97fps 21.65s) 'Couple Preparing Dumplings' — 손으로 만두피에 소를 넣고 빚는 장면
#   vid1 = B 크롭 850x1511 x=1555 y=649 (1.43배 줌, 손·만두가 화면 위쪽에 오도록 위로 시프트) → 1장면
# 소스 C = Pexels 7299350 (Anna Tarazevich, 1920x1080 25fps 8.16s) 'Pouring Sauce On Top Of Dumplings' — 접시에 노릇하게 군 만두(꽃 모양)와 쪽파·깨, 소스를 붓는 장면
#   vid2 = C 크롭 608x1080 x=546 y=0 (9:16 세로 크롭) → 2장면
# 소스 D = Pexels 7361646 (Angela Roma, 2160x3840 25fps 8.4s, 세로 9:16) 'A Person Making Dumplings' — 빨간 옷 입은 사람이 젓가락으로 고기소를 만두피에 올리는 장면
#   vid3 = D 크롭 1215x2160 x=400 y=1000 (세로 원본에서 아래로 시프트·1.78배 줌) → 3장면
set -e
SRC=${SRC:-clips}
mkdir -p "$SRC/out"
# vid0 — 프라이팬에 둥글게 배열된 만두 (가운데 크롭) — 훅·엔딩 루프
ffmpeg -y -loglevel error -i "$SRC/src_39028998.mp4" -t 10.0 \
  -vf "crop=1215:2160:1312:0,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid0.mp4
# vid1 — 손으로 만두 빚기 (1.43배 줌·위로 시프트) — 1장면
ffmpeg -y -loglevel error -i "$SRC/src_7424473.mp4" -t 12.0 \
  -vf "crop=850:1511:1555:649,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid1.mp4
# vid2 — 노릇하게 구운 만두 접시 (9:16 크롭) — 2장면
ffmpeg -y -loglevel error -i "$SRC/src_7299350.mp4" -t 8.0 \
  -vf "crop=608:1080:546:0,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid2.mp4
# vid3 — 고기소를 만두피에 올리기 (세로 원본 크롭·시프트) — 3장면
ffmpeg -y -loglevel error -i "$SRC/src_7361646.mp4" -t 8.0 \
  -vf "crop=1215:2160:400:1000,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid3.mp4
# vid4 — 노릇한 만두 밑면 클로즈업 (1.35배 줌) — 4장면
ffmpeg -y -loglevel error -i "$SRC/src_39028998.mp4" -t 10.0 \
  -vf "crop=900:1600:1600:500,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid4.mp4
