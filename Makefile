.PHONY: all doc test clean

all: doc clean

doc:
	sphinx-build doc/ doc/build/html/
	@echo
	@echo Generated documentation: "file://"$$(readlink -f doc/build/html/index.html)
	@echo

test:
	-find coverage/ -mindepth 1 -delete
	coverage run -m unittest $${TESTS}
	coverage html

clean:
	find . -name '*.py[co]' -delete

dist: test
	python -m build
