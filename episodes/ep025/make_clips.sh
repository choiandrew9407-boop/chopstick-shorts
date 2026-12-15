#!/bin/sh
# ep025 vid0~vid3 생성 — Pexels 실사 스톡(한국 삼겹살 상차림·숯불구이)에서 세로 1080x1920 30fps 정리.
# 원본(작업 폴더 clips/)에서 실행:
#   curl -L -o clips/src_0.mp4 "https://www.pexels.com/download/video/34753874/"   # 삼겹살 상차림 통구이 (1080x1920, 21.2s, 바람개비) — 소주병·가위·쌈장까지 한 화면
#   curl -L -o clips/src_1.mp4 "https://www.pexels.com/download/video/37905785/"   # 두툼한 삼겹살 + 집게 (2160x3840, 7.6s, Messiedo Xadinho)
#   curl -L -o clips/src_2.mp4 "https://www.pexels.com/download/video/39286800/"   # 직원이 불판에서 굽는 삼겹살 (2160x3840, 6.1s, Sherine)
#   curl -L -o clips/src_3.mp4 "https://www.pexels.com/download/video/29267692/"   # 김 오르는 불판 클로즈업 (2160x3840, 10.0s, Sapol Churanon)
# 네 클립 모두 세로 원본(9:16)이라 크롭 없이 1080x1920으로 맞추고 fps만 30으로 고정.
set -e
SRC=${SRC:-clips}
ffmpeg -y -loglevel error -i "$SRC/src_34753874.mp4" -vf "scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_37905785.mp4" -vf "scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i "$SRC/src_39286800.mp4" -vf "scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid2.mp4
ffmpeg -y -loglevel error -i "$SRC/src_29267692.mp4" -vf "scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p vid3.mp4
