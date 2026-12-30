#!/bin/sh
# ep039 vid0~vid4 생성 — 무료 실사 스톡 3편에서 1080x1920 30fps 세로 컷을 만든다.
# 원본(에피소드 폴더)에서 실행: sh make_clips.sh
#   curl -L -o clips/src_pix224220.mp4 "https://cdn.pixabay.com/video/2024/08/01/224220_large.mp4"
#   curl -L -o clips/src_11588425.mp4 "https://www.pexels.com/download/video/11588425/"
#   curl -L -o clips/src_35196990.mp4 "https://www.pexels.com/download/video/35196990/"
# 소스 A = Pixabay 224220 (santorihan, 4K 16:9, 11.83s) 'Chopping Korean kimchi' — 통배추 김치를 도마에서 썬다
#   vid0 = A 7.6~11.83초, 9:16 크롭 x=1300 (썬 김치·식칼 클로즈업)  → 훅·엔딩 루프
#   vid1 = A 0.0~5.0초,  9:16 크롭 x=1000 (통배추 김치 → 장갑 손 → 식칼) → 1장면 김치
# 소스 B = Pexels 11588425 (Dyon Siregar, 1080x1920 세로, 9.83s) 'A Person Stirring Kimchi in a Cooking Pot'
#   vid2 = B 0.0~5.0초 원본 그대로 (검은 가마솥에 빨간 김치를 나무 주걱으로 섞는 장면) → 2장면 양념
#   vid3 = B 4.6~9.8초, 1.2배 줌(crop=900:1600:90:200) → 3장면 발효
# 소스 C = Pexels 35196990 (바람개비, 1080x1920 세로, 13.93s) 'Vibrant Korean Hansik Meal Spread'
#   vid4 = C 1.0~5.8초 원본 그대로 (한식 반찬 30여 접시가 놓인 상) → 4장면 냉장고/반상
set -e
SRC=${SRC:-clips}
mkdir -p "$SRC/out"
# vid0 — 썬 김치·식칼 클로즈업 (훅·엔딩 루프)
ffmpeg -y -loglevel error -ss 7.6 -i "$SRC/src_pix224220.mp4" -t 4.3 \
  -vf "crop=1215:2160:1300:0,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid0.mp4
# vid1 — 통배추 김치 → 장갑 손 → 식칼 (1장면)
ffmpeg -y -loglevel error -ss 0 -i "$SRC/src_pix224220.mp4" -t 5.0 \
  -vf "crop=1215:2160:1000:0,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid1.mp4
# vid2 — 빨간 김치를 가마솥에서 섞기 (2장면)
ffmpeg -y -loglevel error -ss 0 -i "$SRC/src_11588425.mp4" -t 5.0 \
  -vf "scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid2.mp4
# vid3 — 같은 솥 1.2배 줌 (3장면)
ffmpeg -y -loglevel error -ss 4.6 -i "$SRC/src_11588425.mp4" -t 5.2 \
  -vf "crop=900:1600:90:200,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid3.mp4
# vid4 — 한식 반찬 상 (4장면)
ffmpeg -y -loglevel error -ss 1.0 -i "$SRC/src_35196990.mp4" -t 4.8 \
  -vf "scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid4.mp4
