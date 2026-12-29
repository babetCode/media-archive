.DEFAULT_GOAL := help
.PHONY: help sync-terry sync-mozi sync-baila update versions check-pixi

help:
	@echo "make sync-terry  update tools, then download and number new terry1080 videos"
	@echo "make sync-mozi   update tools, then download and number new mozi1080 videos"
	@echo "make sync-baila  update tools, then download new baila-m4a-metadata songs"
	@echo "                 (Ctrl+C to stop, rerun to resume)"
	@echo "make update      update to the latest yt-dlp nightly and deno"
	@echo "make versions    show the versions of the project's tools"

sync-terry: update
	@# The trap lets numbering still run after Ctrl+C; sync's exit code is kept.
	trap : INT; pixi run ./terry1080/sync.sh --verbose; status=$$?; \
		./terry1080/number.sh; exit $$status

sync-mozi: update
	@# The trap lets numbering still run after Ctrl+C; sync's exit code is kept.
	trap : INT; pixi run ./mozi1080/sync.sh --verbose; status=$$?; \
		./mozi1080/number.sh; exit $$status

sync-baila: update
	pixi run ./baila-m4a-metadata/sync.sh --verbose

update: check-pixi
	pixi update yt-dlp deno

versions: check-pixi
	@pixi run yt-dlp --version
	@pixi run deno --version
	@pixi run ffmpeg -version

check-pixi:
	@command -v pixi >/dev/null || { echo "pixi not found, install it: https://pixi.sh"; exit 1; }
