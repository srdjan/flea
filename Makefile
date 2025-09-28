.PHONY: help check build test run jar fatjar pkg clean

FLIX ?= flix

help:
	@echo "Available targets:"
	@echo "  check   - Type-check the project (fast)"
	@echo "  build   - Compile the project"
	@echo "  test    - Run all Flix tests (@Test)"
	@echo "  run     - Compile and run the main entry point (requires Main.main)"
	@echo "  jar     - Build a JAR (artifact/project.jar)"
	@echo "  fatjar  - Build a standalone fat JAR (bundles deps)"
	@echo "  pkg     - Build a Flix package (artifact/project.fpkg)"
	@echo "  clean   - Remove build artifacts"

check:
	$(FLIX) check

build:
	$(FLIX) build

test:
	$(FLIX) test

run:
	$(FLIX) run

jar:
	$(FLIX) build-jar

fatjar:
	$(FLIX) build-fatjar

pkg:
	$(FLIX) build-pkg

clean:
	rm -rf build artifact
