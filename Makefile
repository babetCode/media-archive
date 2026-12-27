.DEFAULT_GOAL := help
.PHONY: help sync update versions check-pixi

help:
	@echo "make sync      update tools, then download new videos (Ctrl+C to stop, rerun to resume)"
	@echo "make update    update to the latest yt-dlp nightly and deno"
	@echo "make versions  show the versions of the project's tools"

sync: update
	pixi run ./terry1080/sync.sh --verbose

update: check-pixi
	pixi update yt-dlp deno

versions: check-pixi
	@pixi run yt-dlp --version
	@pixi run deno --version
	@pixi run ffmpeg -version

check-pixi:
	@command -v pixi >/dev/null || { echo "pixi not found, install it: https://pixi.sh"; exit 1; }
