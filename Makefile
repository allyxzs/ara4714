CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4714-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4714 demo
grafico:
	./bin/ara4714 grafico assets/grafico.svg
serve:
	./bin/ara4714 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4714 demo
	./bin/ara4714 grafico /tmp/ara4714-grafico.svg
	diff assets/grafico.svg /tmp/ara4714-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4714-bin
clean:
	rm -f bin/ara4714-bin
