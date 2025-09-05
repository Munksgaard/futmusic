.PHONY: play
play: futmusic.wav
	mpv $<

futmusic.wav: futmusic
	rm -f $@
	echo "" | ./futmusic -b | tail -c+16 | head -c-1 | ffmpeg -f f32le -i - -f wav $@

futmusic: futmusic.fut
	futhark c futmusic.fut

.PHONY: clean
clean:
	rm -f futmusic futmusic.wav
