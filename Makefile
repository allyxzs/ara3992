CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3992-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3992 demo
grafico:
	./bin/ara3992 grafico assets/grafico.svg
serve:
	./bin/ara3992 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3992 demo
	./bin/ara3992 grafico /tmp/ara3992-grafico.svg
	diff assets/grafico.svg /tmp/ara3992-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3992-bin
clean:
	rm -f bin/ara3992-bin
