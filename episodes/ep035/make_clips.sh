#!/bin/sh
# ep035 vid0~vid4 생성 — 무료 실사 스톡(한국 국밥 / Korean rice soup)에서 1080x1920 30fps로 정리.
# 원본(작업 폴더 clips/)에서 실행:  sh make_clips.sh
#   curl -L -o clips/src_8051346.mp4 "https://www.pexels.com/download/video/8051346/"
#   curl -L -o clips/src_8051344.mp4 "https://www.pexels.com/download/video/8051344/"
#   curl -L -o clips/src_8051335.mp4 "https://www.pexels.com/download/video/8051335/"
#   curl -L -o clips/src_8051993.mp4 "https://www.pexels.com/download/video/8051993/"
#   curl -L -o clips/src_8051393.mp4 "https://www.pexels.com/download/video/8051393/"
# vid0 = Pexels 8051346 2160x3840 세로 23.976fps 원본: 식탁 위 김 오르는 국밥 그릇 여러 개 (훅·엔딩 루프)
# vid1 = Pexels 8051344 세로 원본: 행주에 감싼 그릇을 두 손으로 들고 내미는 국밥 클로즈업
# vid2 = Pexels 8051335 세로 원본: 가스레인지 위 냄비에서 육수 끓는 김 (Close-up of broth simmering in a pot)
# vid3 = Pexels 8051993 세로 원본: 그릇 위에 대파 썰기 올리기 (close-up of hands garnishing soup with green onion)
# vid4 = Pexels 8051393 세로 원본: 숟가락으로 국밥 떠 먹는 클로즈업 (person enjoying a homemade rice soup meal)
set -e
SRC=${SRC:-clips}
for pair in "0:8051346" "1:8051344" "2:8051335" "3:8051993" "4:8051393"; do
  n=${pair%%:*}; id=${pair#*:}
  ffmpeg -y -loglevel error -i "$SRC/src_$id.mp4" -vf "scale=1080:1920,fps=30" -an \
    -c:v libx264 -preset veryfast -crf 21 -pix_fmt yuv420p "vid$n.mp4"
done
