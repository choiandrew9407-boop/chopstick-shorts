#!/bin/sh
# ep037 vid0~vid4 생성 — 무료 실사 스톡(Pexels / 宇航 钱, 부대찌개 세트) 2160x3840 세로 4K 원본을
# 1080x1920 30fps로 맞춘다. 원본(에피소드 폴더)에서 실행: sh make_clips.sh
#   curl -L -o clips/src_9984065.mp4 "https://www.pexels.com/download/video/9984065/"
#   curl -L -o clips/src_9984067.mp4 "https://www.pexels.com/download/video/9984067/"
#   curl -L -o clips/src_9984062.mp4 "https://www.pexels.com/download/video/9984062/"
#   curl -L -o clips/src_9984059.mp4 "https://www.pexels.com/download/video/9984059/"
# vid0 = Pexels 9984065 원본 그대로 — 젓가락이 스팸을 국물 위에 올리는 장면 (훅·엔딩 루프)
# vid1 = Pexels 9984067 원본 그대로 — 끓는 부대찌개 냄비에 쪽파를 뿌리는 장면 (부대찌개)
# vid2 = Pexels 9984065 1.66배 줌(crop=1300:2311:80:400) — 스팸 조각 클로즈업 (스팸)
# vid3 = Pexels 9984062 원본 그대로 — 젓가락으로 라면 사리를 들어 올리는 장면 (라면)
# vid4 = Pexels 9984067 1.44배 줌(crop=1500:2667:450:667) — 녹은 치즈·쪽파 클로즈업 (치즈)
set -e
SRC=${SRC:-clips}
mkdir -p "$SRC/out"
ffmpeg -y -loglevel error -i "$SRC/src_9984065.mp4" -vf "scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_9984067.mp4" -vf "scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i "$SRC/src_9984065.mp4" -vf "crop=1300:2311:80:400,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid2.mp4
ffmpeg -y -loglevel error -i "$SRC/src_9984062.mp4" -vf "scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid3.mp4
ffmpeg -y -loglevel error -i "$SRC/src_9984067.mp4" -vf "crop=1500:2667:450:667,scale=1080:1920:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 19 -pix_fmt yuv420p vid4.mp4
