#!/bin/sh
# ep024 vid0~vid3 생성 — Pexels 실사 스톡(한국식 치킨·치맥)에서 세로 1080x1920 30fps 정리.
# 원본(작업 폴더 clips/)에서 실행:
#   curl -L -o clips/src_0.mp4 "$(curl -s -o /dev/null -w '%{url_effective}' -L https://www.pexels.com/download/video/37303070/)"   # 마늘치킨 접시 (1080x1920, 5.94s, RANA POST)
#   curl -L -o clips/src_1.mp4 "$(curl -s -o /dev/null -w '%{url_effective}' -L https://www.pexels.com/download/video/36712863/)"   # 쟁반 치킨·집게 (2160x3840, 11.0s, Max Griss)
#   curl -L -o clips/src_2.mp4 "$(curl -s -o /dev/null -w '%{url_effective}' -L https://www.pexels.com/download/video/13799057/)"   # 생맥주 따르기 (2160x3840, 14.5s, 宇航 钱)
#   curl -L -o clips/src_3.mp4 "$(curl -s -o /dev/null -w '%{url_effective}' -L https://www.pexels.com/download/video/34174960/)"   # 양념 치킨·양파 링 (2160x3840, 5.64s, Evgenij Mikhailov)
# 네 클립 모두 세로 원본(9:16)이라 크롭 없이 1080x1920으로 맞추고 fps만 30으로 고정.
set -e
SRC=${SRC:-clips}
ffmpeg -y -loglevel error -i "$SRC/src_0.mp4" -vf "scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_1.mp4" -vf "scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i "$SRC/src_2.mp4" -vf "scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid2.mp4
ffmpeg -y -loglevel error -i "$SRC/src_3.mp4" -vf "scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid3.mp4
