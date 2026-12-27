CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5052-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5052 demo
grafico:
	./bin/ara5052 grafico assets/grafico.svg
serve:
	./bin/ara5052 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5052 demo
	./bin/ara5052 grafico /tmp/ara5052-grafico.svg
	diff assets/grafico.svg /tmp/ara5052-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5052-bin
clean:
	rm -f bin/ara5052-bin
