#!/bin/sh
# ep032 vid0~vid3 생성 — 무료 실사 스톡(한국 미역국, Korean seaweed soup / miyeok-guk)에서 1080x1920 30fps로 정리.
# 원본(작업 폴더 clips/)에서 실행:  sh make_clips.sh
#   curl -L -o clips/src_142754.mp4 "https://cdn.pixabay.com/video/2022/12/13/142754-780943398_large.mp4"
#   curl -L -o clips/src_267249.mp4 "https://cdn.pixabay.com/video/2025/03/25/267249_large.mp4"
# (crf 23 — 4K 원본 그레인이 많아 용량 절감; 최종 빌드에서 CRF 20으로 한 번 더 인코딩)
# vid0 = Pixabay Jangmose 3840x2160 가로 원본 → 가운데 9:16 크롭(뚝배기 미역국) + fps 30
# vid1 = Pixabay KIMDAEJEUNG 3840x2160 가로 원본 → 가운데 9:16 크롭(냄비 미역국) + fps 30
# vid2 = vid0과 같은 원본에서 국물 클로즈업 1.45배 줌 크롭(838x1490 x=1425 y=425) + fps 30
# vid3 = vid1과 같은 원본에서 미역 클로즈업 1.40배 줌 크롭(868x1543 x=1591 y=489) + fps 30
set -e
SRC=${SRC:-clips}
ffmpeg -y -loglevel error -i "$SRC/src_267249.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 23 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_142754.mp4" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 23 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i "$SRC/src_267249.mp4" -vf "crop=838:1490:1425:425,scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 23 -pix_fmt yuv420p vid2.mp4
ffmpeg -y -loglevel error -i "$SRC/src_142754.mp4" -vf "crop=868:1543:1591:489,scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 23 -pix_fmt yuv420p vid3.mp4
