.PHONY: all
all:
	futhark c futmusic.fut
	rm -f output.wav
	echo "1.0f32" | ./futmusic -b | tail -c+18 | head -c-1 | ffmpeg -f s8 -i - output.wav
	mpv output.wav
