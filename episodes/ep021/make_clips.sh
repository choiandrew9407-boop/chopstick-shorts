#!/bin/sh
# ep021 vid0~vid1 생성 — Pexels 실사 스톡(어묵)에서 1080x1920 30fps 크롭.
# 원본(작업 폴더)에서 실행:
#   curl -sL -o src_pot.mp4   https://www.pexels.com/download/video/11556562/   # 어묵 꼬치가 국물에 잠긴 냄비 클로즈업 (1080x1920 9:16, 12초)
#   curl -sL -o src_cart.mp4  https://www.pexels.com/download/video/41315628/   # 명동 노점 어묵 꼬치 트레이·김 (1440x2560 9:16, 6.2초)
set -e
SRC=${SRC:-.}
# vid0: 세로 원본 그대로(스케일만). 어묵 꼬치·국물만, 얼굴·문자 없음.
ffmpeg -y -loglevel error -i "$SRC/src_pot.mp4" -vf "scale=1080:1920:flags=lanczos,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid0.mp4
# vid1: 상단 판매자 얼굴·간판을 잘라내고 어묵 트레이·김이 남는 구간만 크롭.
ffmpeg -y -loglevel error -i "$SRC/src_cart.mp4" -vf "crop=810:1440:315:1120,scale=1080:1920:flags=lanczos,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid1.mp4
