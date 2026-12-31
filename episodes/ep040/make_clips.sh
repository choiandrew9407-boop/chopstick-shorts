#!/bin/sh
# ep040 vid0~vid4 생성 — 무료 실사 스톡 2편에서 1080x1920 30fps 세로 컷을 만든다.
# 원본(에피소드 폴더)에서 실행: sh make_clips.sh
#   curl -L -o clips/src_39195448.mp4 "https://www.pexels.com/download/video/39195448/"
#   curl -L -o clips/src_37714300.mp4 "https://www.pexels.com/download/video/37714300/"
# 소스 A = Pexels 39195448 (Hoàng Thanh Hòa, 1080x1920 세로 30fps 6.77s) 'Food Vendor Preparing Delicious Corn Dogs' — 황금빛 튀김옷 핫도그 더미·집게
#   vid0 = A 크롭 648x1152 x=0 y=648 (집게·튀김대·핫도그, KLD 상자·글자 제외) → 1장면 핫도그 (4.7초까지만: 5.0초부터 상자가 화면에 듦)
#   vid1 = A 크롭 810x1440 x=0 y=480 (조금 더 넓게: 집게 든 손·튀김대·핫도그) → 훅·엔딩 루프
#   vid2 = A 크롭 540x960 x=0 y=940 (1.5배 줌: 핫도그 튀김옷 질감 클로즈업) → 2장면 반죽
# 소스 B = Pexels 37714300 (Icha Ghozali, 1080x1920 세로 60fps 9.13s) 'Close-Up of Melty Cheese Stretching' — 빵가루 튀김옷 속 모차렐라가 길게 늘어나는 치즈 풀
#   vid3 = B 원본 그대로 (0.0~) → 3장면 설탕 (바삭한 튀김옷 클로즈업)
#   vid4 = B 크롭 864x1536 x=108 y=192 (1.25배 줌), 4.6~9.13초 (길게 늘어나는 치즈 풀) → 4장면 치즈
set -e
SRC=${SRC:-clips}
mkdir -p "$SRC/out"
# vid0 — 핫도그·집게 (1장면) — 상자(KLD)가 든 5.0초 전까지만 자른다
ffmpeg -y -loglevel error -ss 0 -i "$SRC/src_39195448.mp4" -t 4.7 \
  -vf "crop=648:1152:0:648,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid0.mp4
# vid1 — 훅·엔딩 루프 (조금 넓게)
ffmpeg -y -loglevel error -ss 0 -i "$SRC/src_39195448.mp4" \
  -vf "crop=810:1440:0:480,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid1.mp4
# vid2 — 핫도그 튀김옷 클로즈업 (2장면)
ffmpeg -y -loglevel error -ss 0 -i "$SRC/src_39195448.mp4" -t 5.0 \
  -vf "crop=540:960:0:940,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid2.mp4
# vid3 — 치즈 스틱 튀김옷 클로즈업 (3장면) — 60fps → 30fps
ffmpeg -y -loglevel error -ss 0 -i "$SRC/src_37714300.mp4" \
  -vf "scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid3.mp4
# vid4 — 길게 늘어나는 치즈 풀 1.25배 줌 (4장면)
ffmpeg -y -loglevel error -ss 4.6 -i "$SRC/src_37714300.mp4" -t 4.53 \
  -vf "crop=864:1536:108:192,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid4.mp4
