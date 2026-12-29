CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5938-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5938 demo
grafico:
	./bin/ara5938 grafico assets/grafico.svg
serve:
	./bin/ara5938 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5938 demo
	./bin/ara5938 grafico /tmp/ara5938-grafico.svg
	diff assets/grafico.svg /tmp/ara5938-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5938-bin
clean:
	rm -f bin/ara5938-bin
