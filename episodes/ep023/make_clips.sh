#!/bin/sh
# ep023 vid0~vid1 생성 — Pexels 실사 스톡(해물파전)에서 세로 1080x1920 30fps 정리.
# 원본(작업 폴더 clips/)에서 실행:
#   curl -L -o clips/src_0.mp4 https://videos.pexels.com/video-files/8366803/8366803-hd_1080_1920_30fps.mp4   # 해물파전 부치는 팬 클로즈업 (1080x1920, 10.88s, AMANDA LIM)
#   curl -L -o clips/src_1.mp4 https://videos.pexels.com/video-files/8366800/8366800-hd_1080_1920_30fps.mp4   # 접시에 담긴 해물파전 (1080x1920, 6.81s, AMANDA LIM)
# 두 클립 모두 같은 작가·같은 촬영분. 세로 원본이라 크롭 없이 fps만 30으로 고정.
set -e
SRC=${SRC:-clips}
ffmpeg -y -loglevel error -i "$SRC/src_0.mp4" -vf "fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_1.mp4" -vf "fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid1.mp4
