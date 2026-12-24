#!/bin/sh
# ep034 vid0~vid3 생성 — 무료 실사 스톡(한국 갈비 / Korean grilled short ribs)에서 1080x1920 30fps로 정리.
# 원본(작업 폴더 clips/)에서 실행:  sh make_clips.sh
#   curl -L -o clips/src_39044463.mp4 "https://www.pexels.com/download/video/39044463/"
#   curl -L -o clips/src_37122144.mp4 "https://www.pexels.com/download/video/37122144/"
#   curl -L -o clips/src_17598915.mp4 "https://www.pexels.com/download/video/17598915/"
#   curl -L -o clips/src_19810469.mp4 "https://www.pexels.com/download/video/19810469/"
# vid0 = Pexels 39044463 3840x2160 25fps 원본 → 가운데 9:16 크롭(1215x2160 x=1312): 숯불 화로 위 LA 갈비 구이 + 집게 + 연기
# vid1 = Pexels 37122144 3840x2160 30fps 원본 → 가운데 9:16 크롭: 양념 재운 소고기 접시 + 집게 + 돌솥
# vid2 = Pexels 17598915 3840x2160 60fps 원본 → 가운데 9:16 크롭 + fps 30: 숯불 그물망 위 양념 갈비 + 불꽃·연기
# vid3 = Pexels 19810469 2560x1440 24fps 원본 → 왼쪽으로 치우친 9:16 크롭(810x1440 x=450): 상추 바구니·불판·젓가락
set -e
SRC=${SRC:-clips}
ffmpeg -y -loglevel error -i "$SRC/src_39044463.mp4" -vf "crop=1215:2160:1312:0,scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 21 -pix_fmt yuv420p vid0.mp4
ffmpeg -y -loglevel error -i "$SRC/src_37122144.mp4" -vf "crop=1215:2160:1312:0,scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 21 -pix_fmt yuv420p vid1.mp4
ffmpeg -y -loglevel error -i "$SRC/src_17598915.mp4" -vf "crop=1215:2160:1312:0,scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 21 -pix_fmt yuv420p vid2.mp4
ffmpeg -y -loglevel error -i "$SRC/src_19810469.mp4" -vf "eq=brightness=0.05:contrast=1.03:saturation=1.05,crop=810:1440:450:0,scale=1080:1920,fps=30" -an -c:v libx264 -preset veryfast -crf 21 -pix_fmt yuv420p vid3.mp4
