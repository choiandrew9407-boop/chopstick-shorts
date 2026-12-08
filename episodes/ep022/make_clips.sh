#!/bin/sh
# ep022 vid0~vid2 생성 — Pexels 실사 스톡(돌솥비빔밥)에서 1080x1920 30fps 크롭.
# 원본(작업 폴더 clips/)에서 실행:
#   curl -L -o clips/src_0.mp4 https://videos.pexels.com/video-files/5337027/5337027-uhd_2732_1440_30fps.mp4   # 소스 붓고 비비기 (2732x1440, 52.79s)
#   curl -L -o clips/src_1.mp4 https://videos.pexels.com/video-files/5337025/5337025-uhd_2732_1440_30fps.mp4   # 가스불 위 돌솥 (2732x1440, 17.02s)
#   curl -L -o clips/src_2.mp4 https://videos.pexels.com/video-files/5337024/5337024-uhd_2732_1440_30fps.mp4   # 계란 얹은 비빔밥 (2732x1440, 10.18s)
# 세 클립 모두 같은 작가(ROMAN ODINTSOV)·같은 돌솥 촬영분. 얼굴·글자 없음.
set -e
SRC=${SRC:-clips}
# vid0: 돌솥 중앙 세로 크롭. 25초 이상 확보(장면 5개 구간 재사용).
ffmpeg -y -loglevel error -i "$SRC/src_0.mp4" -vf "crop=810:1440:1336:0,scale=1080:1920:flags=lanczos,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid0.mp4
# vid1: 가스불 위 돌솥. 17초 전체 사용.
ffmpeg -y -loglevel error -i "$SRC/src_1.mp4" -vf "crop=810:1440:1217:0,scale=1080:1920:flags=lanczos,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid1.mp4
# vid2: 밥 위 계란. 10.13초 전체 사용.
ffmpeg -y -loglevel error -i "$SRC/src_2.mp4" -vf "crop=810:1440:1075:0,scale=1080:1920:flags=lanczos,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid2.mp4
